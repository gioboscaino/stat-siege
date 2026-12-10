// Stat Siege: service worker. Salva il gioco sul telefono, così si apre come un'app anche con poca rete.
const CACHE = 'statsiege-v1';
const FILES = [
  './',
  './index.html',
  './manifest.webmanifest',
  './assets/albero.png',
  './assets/arena.jpg',
  './assets/arena2.jpg',
  './assets/arena3.jpg',
  './assets/arena4.jpg',
  './assets/bayes.png',
  './assets/biasalgo.png',
  './assets/bonferroni.png',
  './assets/cauchy.png',
  './assets/censura.png',
  './assets/collider.png',
  './assets/comodo.png',
  './assets/confondente.png',
  './assets/copione.png',
  './assets/cox.png',
  './assets/cv.png',
  './assets/digest.png',
  './assets/end_lose1.jpg',
  './assets/end_lose2.jpg',
  './assets/end_lose3.jpg',
  './assets/end_lose4.jpg',
  './assets/end_win1.jpg',
  './assets/end_win2.jpg',
  './assets/end_win3.jpg',
  './assets/end_win4.jpg',
  './assets/estrazione.png',
  './assets/fisher.png',
  './assets/foresta.png',
  './assets/goodhart.png',
  './assets/gosset.png',
  './assets/hydra.png',
  './assets/hydra_body.png',
  './assets/hydra_head.png',
  './assets/immortale.png',
  './assets/kaplan.png',
  './assets/kpearson.png',
  './assets/ladro.png',
  './assets/lovelace.png',
  './assets/media.png',
  './assets/mediana.png',
  './assets/muriel.png',
  './assets/neyman.png',
  './assets/nightingale.png',
  './assets/nonph.png',
  './assets/outlier.png',
  './assets/overfitting.png',
  './assets/phacker.png',
  './assets/quant.png',
  './assets/reff.png',
  './assets/reg.png',
  './assets/scatola.png',
  './assets/sciame.png',
  './assets/senno.png',
  './assets/simpson.png',
  './assets/snow.png',
  './assets/sp_bootstrap.png',
  './assets/sp_randomizza.png',
  './assets/sp_shrinkage.png',
  './assets/specchio.png',
  './assets/tlc.png',
  './assets/trilussa.png',
  './icons/apple-touch-icon.png',
  './icons/favicon-32.png',
  './icons/icon-192.png',
  './icons/icon-512.png',
  './icons/icon-maskable-512.png'
];
self.addEventListener('install', e => { e.waitUntil(caches.open(CACHE).then(c => c.addAll(FILES)).then(() => self.skipWaiting())); });
self.addEventListener('activate', e => { e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim())); });
self.addEventListener('fetch', e => {
  const u = new URL(e.request.url);
  if (e.request.method !== 'GET' || u.origin !== location.origin) return;   // Supabase, font e CDN passano dalla rete
  if (e.request.mode === 'navigate' || u.pathname.endsWith('/') || u.pathname.endsWith('.html')) {
    // la pagina: prima la rete (per avere sempre l'ultima versione), la copia salvata se si è offline
    e.respondWith(fetch(e.request).then(r => { const c = r.clone(); caches.open(CACHE).then(ca => ca.put(e.request, c)); return r; }).catch(() => caches.match(e.request).then(r => r || caches.match('./index.html'))));
    return;
  }
  e.respondWith(caches.match(e.request).then(r => r || fetch(e.request).then(res => { const c = res.clone(); caches.open(CACHE).then(ca => ca.put(e.request, c)); return res; })));
});
