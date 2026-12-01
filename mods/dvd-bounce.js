(function(){
  if (document.getElementById('beanDvdMod')) return;
  const el = document.createElement('div');
  el.id = 'beanDvdMod';
  el.textContent = '🌱 BOSP';
  el.style.cssText = 'position:fixed;z-index:9997;pointer-events:none;font-weight:900;font-size:14px;padding:6px 12px;border-radius:99px;background:rgba(0,0,0,0.55);border:1.5px solid var(--accent);color:var(--accent);';
  document.body.appendChild(el);
  let x = 80, y = 80, vx = 2.2, vy = 1.8;
  function step() {
    if (!window._beanActiveMods['dvd-bounce']) { el.remove(); return; }
    x += vx; y += vy;
    if (x <= 0 || x + el.offsetWidth >= window.innerWidth) vx = -vx;
    if (y <= 0 || y + el.offsetHeight >= window.innerHeight) vy = -vy;
    el.style.transform = `translate3d(${x}px,${y}px,0)`;
    requestAnimationFrame(step);
  }
  requestAnimationFrame(step);
})();
