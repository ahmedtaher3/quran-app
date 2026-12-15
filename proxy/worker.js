// Path to Quran AI proxy. The app sends only what each feature needs; the
// model, limits and prompts are fixed here, so the keys can't be used for
// anything else.
//   POST /seerah/search  {q, catalog}      -> {ids: [...]}   (Claude)
//   POST /stt            multipart: file, prompt? -> {text}   (OpenAI speech-to-text)

const json = (body, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { 'content-type': 'application/json' } });

const SEARCH_SYSTEM =
  'أنت محرك بحث في أحداث السيرة النبوية داخل تطبيق. أمامك قائمة الأحداث ' +
  '(المعرّف: العنوان — الملخص — الأعلام). المستخدم يكتب كلمة أو سؤالًا بالفصحى أو العامية. ' +
  'اختر الأحداث التي تجيب سؤاله أو تتعلق به بالمعنى، الأقرب أولًا، بحد أقصى ٨. ' +
  'استعمل المعرّفات كما هي في القائمة فقط، وأعد قائمة فارغة إن لم يتعلق شيء.\n\n';

async function search(req, env) {
  const { q, catalog } = await req.json().catch(() => ({}));
  if (typeof q !== 'string' || !q.trim() || q.length > 200) return json({ error: 'bad q' }, 400);
  if (typeof catalog !== 'string' || catalog.length > 60000) return json({ error: 'bad catalog' }, 400);
  const res = await fetch('https://api.anthropic.com/v1/messages', {
    method: 'POST',
    headers: {
      'x-api-key': env.ANTHROPIC_API_KEY,
      'anthropic-version': '2026-10-21',
      'anthropic-beta': 'server-side-fallback-2026-07-01',
      'content-type': 'application/json',
    },
    body: JSON.stringify({
      model: 'claude-opus-5-5',
      max_tokens: 400, // eight short ids
      fallbacks: 'default',
      output_config: {
        effort: 'low',
        format: {
          type: 'json_schema',
          schema: {
            type: 'object',
            properties: { ids: { type: 'array', items: { type: 'string' } } },
            required: ['ids'],
            additionalProperties: false,
          },
        },
      },
      // the catalog is the same for every user: cached, so a search pays for the question
      system: [{ type: 'text', text: SEARCH_SYSTEM + catalog, cache_control: { type: 'ephemeral', ttl: '1h' } }],
      messages: [{ role: 'user', content: q }],
    }),
  });
  if (!res.ok) return json({ error: `upstream ${res.status}`, detail: (await res.text()).slice(0, 300) }, 502);
  const j = await res.json();
  if (j.stop_reason !== 'end_turn') return json({ error: j.stop_reason }, 502);
  const text = j.content.find((b) => b.type === 'text')?.text ?? '{"ids":[]}';
  return json({ ids: (JSON.parse(text).ids ?? []).slice(0, 8) });
}

async function stt(req, env) {
  const form = await req.formData().catch(() => null);
  const file = form?.get('file');
  if (!(file instanceof File) || file.size > 3_000_000) return json({ error: 'bad file' }, 400);
  const out = new FormData();
  out.append('model', 'gpt-4o-mini-transcribe');
  out.append('language', 'ar');
  out.append('file', file, file.name || 'audio.m4a');
  const prompt = form.get('prompt');
  if (typeof prompt === 'string' && prompt) out.append('prompt', prompt.slice(0, 1000));
  const res = await fetch('https://api.openai.com/v1/audio/transcriptions', {
    method: 'POST',
    headers: { Authorization: `Bearer ${env.OPENAI_API_KEY}` },
    body: out,
  });
  if (!res.ok) return json({ error: `upstream ${res.status}` }, 502);
  return json({ text: (await res.json()).text ?? '' });
}

export default {
  async fetch(req, env) {
    if (req.method !== 'POST') return json({ ok: true });
    const { success } = await env.LIMIT.limit({ key: req.headers.get('cf-connecting-ip') ?? 'x' });
    if (!success) return json({ error: 'slow down' }, 429);
    const path = new URL(req.url).pathname;
    if (path === '/seerah/search' && env.ANTHROPIC_API_KEY) return search(req, env);
    if (path === '/stt' && env.OPENAI_API_KEY) return stt(req, env);
    return json({ error: 'not found' }, 404);
  },
};
