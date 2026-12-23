# Brief: Prophets' stories from Ibn Kathir

You write the content for the app's «قصص الأنبياء» section, one JSON file per
prophet, summarized from Ibn Kathir's «البداية والنهاية» (ط. السعادة). There is
no scholar reviewing this, so the method below is the only safeguard: follow it
exactly. Everything is in Arabic (simple فصحى), the app is read by ordinary
Muslims.

Folder: `/Volumes/Projects/untitled-main/tool/prophets/`.

## Your source

- `raw/<stage>-<n>.json` = one chapter page: `{title, url, paras: {"0": "...", ...}}`.
  Read **all** paragraphs of all files for your stages (`ls raw/<stage>-*`).
  The text is OCR; small typos are normal.
- Use only what these paragraphs say. Add nothing from memory, no other
  books, no general knowledge, no tafsir that is not on the page.

## What to keep, what to drop (Ibn Kathir's own verdict, not yours)

| grade | when |
|---|---|
| `thabit` | a Quran verse, or a hadith Ibn Kathir says is in الصحيح / الصحيحين / رواه البخاري / مسلم, or that he calls صحيح / حسن / إسناده جيد |
| `sira` | a report from the Companions, Successors or early scholars (ابن عباس، مجاهد، قتادة، ابن إسحاق، السدي…) that he relates **without** weakening it and that is **not** from أهل الكتاب |
| drop | anything he calls غريب، ضعيف، منكر، موضوع، لا يصح، فيه نظر؛ anything he says comes from أهل الكتاب / الإسرائيليات / كعب الأحبار / وهب بن منبه / «ذكر أهل الكتاب» / «في كتابهم»؛ numbers, ages and genealogies taken from them |

- Also drop anything that attributes a sin or a shameful act to a prophet
  beyond the Quran's own wording (for example the stories about Dawud and the
  wife of Uriah, or about Sulayman's ring and the devil). For Adam eating from
  the tree, Yunus leaving his people, Musa killing the Egyptian: tell it only
  as the Quran and the sahih hadith tell it.
- When in doubt, drop it. A shorter true story is the goal.
- Fitna among the Companions, the Prophet's ﷺ own life, and anything outside
  the prophets' stories are out of scope.

## Writing

- Respect: «عليه السلام» after a prophet's name (once per card is enough),
  ﷺ after the Prophet Muhammad, «رضي الله عنه» only where the book says it.
- Cards are a story read in order: each card is one scene or one point,
  2–5 sentences, at most 700 characters. Plain summary in your own words, not
  the OCR text pasted.
- Hadith text in a `hadith` entry is copied **word for word** from the cited
  paragraphs (the checker compares it). Never write a hadith number.
- `by`: who reports it, as the book says it: «رواه البخاري ومسلم عن أبي هريرة»,
  «قاله ابن عباس»، «رواه ابن إسحاق». For a card that only retells verses:
  «القرآن الكريم: سورة هود». Empty string only if truly nothing fits.
- Unsure of a detail (a number, a place, a name the reports disagree on)?
  Say «قيل» / «على قول» and name both views, as Ibn Kathir does.
- No descriptions meant to be drawn; textual صفة from a sahih hadith is fine.

## Shape of `out/<stage>.json`

```json
{
  "id": "nuh",
  "title": "نوح عليه السلام",
  "years": "short line under the title, ≤ 40 chars, e.g. «أول رسول إلى أهل الأرض»",
  "events": [
    {
      "id": "nuh_dawa",                      // starts with "<stage>_", snake_case, unique
      "title": "دعوة قومه",
      "kind": "event",
      "summary": "one or two sentences, ≤ 300 chars, shown in the list",
      "place": "optional, as the book names it",
      "cards": [
        {"title": "…", "text": "…", "grade": "thabit", "by": "…",
         "refs": [{"ch": "nuh-0", "p": [3, 4]}]}
      ],
      "verses": [{"sura": 71, "from": 1, "to": 4, "note": "≤ 60 chars, what these ayat are about"}],
      "hadith": [{"text": "word for word", "by": "رواه البخاري عن …", "grade": "صحيح",
                  "refs": [{"ch": "nuh-0", "p": [12]}]}],
      "facts": [{"label": "مدة دعوته", "value": "ألف سنة إلا خمسين عامًا", "grade": "thabit",
                 "by": "القرآن الكريم", "khilaf": null, "refs": [{"ch": "nuh-0", "p": [2]}]}],
      "people": ["ابن نوح"]
    }
  ],
  "people": {
    "ابن نوح": {"role": "≤ 40 chars", "text": "1–3 sentences, ≤ 400 chars",
               "grade": "sira", "refs": [{"ch": "nuh-0", "p": [20]}]}
  }
}
```

- `refs` (every card, fact, hadith and person needs them): chapter key = the
  raw file name without `.json`, paragraph numbers you actually summarized.
- Events: 3–7 for a long story (Musa, Ibrahim, Isa, Yusuf…), 1–3 for a short
  one. Cards: 3–7 per event. `verses`, `hadith`, `facts` are optional.
- `people`: named people other than this stage's own prophet(s) who matter in
  the event (Hajar, Sarah, Pharaoh, Asiya, Qarun, Maryam, al-Khidr, Talut…).
  Every name listed in an event needs a bio in **your** `people` map. Bios
  follow the same rules (source, grade, refs). Use these spellings when they
  apply: فرعون، هامان، قارون، آسية امرأة فرعون، هاجر، سارة، مريم ابنة عمران،
  الخضر، النمرود، بلقيس، طالوت، جالوت، امرأة العزيز، يوشع بن نون، قابيل، هابيل.

## Done means

`python3 check.py <stage>` prints `OK` for each of your stages. Then reply
with: events and cards per stage, the notable things you dropped and why
(one line each), and anything you were unsure of. Do not edit `check.py`,
`raw/`, or other agents' files.
