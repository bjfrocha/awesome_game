// Service worker: permite instalar o jogo e jogar sem Internet (menos o modo Online).
// O jogo vem sempre da rede quando há ligação, por isso as atualizações chegam sozinhas.
// Só é preciso mudar a versão se a lista de ficheiros abaixo mudar.
const PREFIX = 'twins-game-', CACHE = PREFIX + 'v1';
const HOME = new URL('./', self.registration.scope).href;
const LOCAL = ['manifest.webmanifest', 'icons/icon-192.png', 'icons/icon-512.png'];
const THREE_JS = 'https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js';
const FONT = 'https://fonts.googleapis.com/css2?family=Fredoka:wght@400;600;700&display=swap';
// endereços com versão fixa: depois de guardados, não voltam a ser pedidos
const CDN = ['cdnjs.cloudflare.com', 'cdn.jsdelivr.net', 'fonts.googleapis.com', 'fonts.gstatic.com'];
const grab = url => fetch(url, { mode: 'cors', credentials: 'omit' });

self.addEventListener('install', e => e.waitUntil((async () => {
  const c = await caches.open(CACHE);
  await c.addAll([HOME, ...LOCAL, THREE_JS]);
  try { // a letra é só aspeto: se falhar, o jogo instala-se na mesma
    const css = await grab(FONT);
    if (css.ok) {
      const urls = [...new Set((await css.clone().text()).match(/https:\/\/fonts\.gstatic\.com\/[^)\s'"]+/g) || [])];
      await c.put(FONT, css); await c.addAll(urls);
    }
  } catch (err) { }
  await self.skipWaiting();
})()));

self.addEventListener('activate', e => e.waitUntil((async () => {
  for (const k of await caches.keys()) if (k.startsWith(PREFIX) && k !== CACHE) await caches.delete(k);
  await self.clients.claim();
})()));

// rede primeiro; sem rede (ou se demorar mais de 4 s) usa o que está guardado
async function fresh(req, key) {
  const c = await caches.open(CACHE), old = await c.match(key);
  const net = fetch(req).then(async r => { if (r.ok && !r.redirected) await c.put(key, r.clone()); return r });
  if (!old) return net;
  net.catch(() => { });
  return Promise.race([net.catch(() => old), new Promise(ok => setTimeout(ok, 4000, old))]);
}
async function stored(req) {
  const c = await caches.open(CACHE), old = await c.match(req.url);
  if (old) return old;
  const r = await grab(req.url); if (r.ok) await c.put(req.url, r.clone()); return r;
}

self.addEventListener('fetch', e => {
  const req = e.request, url = new URL(req.url);
  if (req.method !== 'GET') return;
  if (CDN.includes(url.hostname)) e.respondWith(stored(req));
  else if (url.href.split(/[?#]/)[0] === HOME || url.href.split(/[?#]/)[0] === HOME + 'index.html') e.respondWith(fresh(req, HOME));
  else if (LOCAL.some(f => url.href === HOME + f)) e.respondWith(fresh(req, url.href));
});
