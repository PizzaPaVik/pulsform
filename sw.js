const CACHE = 'pulsform-v21';
const FILES = ['./', './index.html', './manifest.json', './schema.json', './pulsform.svg', './pulsform-180.png', './pulsform-192.png', './pulsform-512.png',
  ...['kropp', 'kropp-s', 'mane', 'mat', 'sjo', 'sjo-m', 'glas-full', 'glas-tom', ...[0, 1, 2, 3, 4, 5, 6, 7, 8].flatMap(i => ['m' + i, 'm' + i + '-s'])].map(n => './bilder/' + n + '.webp')];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(FILES)).then(() => self.skipWaiting()));
});

self.addEventListener('activate', e => {
  e.waitUntil(caches.keys().then(keys => Promise.all(keys.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim()));
});

// Nätverk först (så uppdateringar syns), cache som reserv när du är offline.
self.addEventListener('fetch', e => {
  if (e.request.method !== 'GET') return;
  e.respondWith(
    fetch(e.request)
      .then(res => {
        if (res.ok && new URL(e.request.url).origin === location.origin) {
          const copy = res.clone();
          caches.open(CACHE).then(c => c.put(e.request, copy));
        }
        return res;
      })
      .catch(() => caches.match(e.request).then(r => r || caches.match('./index.html')))
  );
});
