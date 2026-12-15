/// The Cloudflare Worker in proxy/ that holds the AI keys. Not a secret:
/// it only answers the app's two fixed requests, rate-limited per IP.
/// Empty turns the cloud features off (on-device fallbacks only).
const aiProxyUrl = 'https://quran-ai-proxy.tarik-quran.workers.dev';

/// Flip to true once the proxy has OPENAI_API_KEY; until then recitation
/// uses only on-device speech recognition instead of failing one try first.
const cloudSttOn = false;
