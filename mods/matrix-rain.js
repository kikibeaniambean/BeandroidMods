(function(){
  if (document.getElementById('beanMatrixMod')) return;
  const cv = document.createElement('canvas');
  cv.id = 'beanMatrixMod';
  cv.style.cssText = 'position:fixed;inset:0;z-index:1;pointer-events:none;opacity:0.28;';
  document.body.appendChild(cv);
  const ctx = cv.getContext('2d');
  cv.width = window.innerWidth; cv.height = window.innerHeight;
  const cols = Math.floor(cv.width / 16), drops = Array(cols).fill(1);
  const iv = setInterval(() => {
    if (!window._beanActiveMods['matrix-rain']) { cv.remove(); clearInterval(iv); return; }
    ctx.fillStyle = 'rgba(0,0,0,0.08)'; ctx.fillRect(0, 0, cv.width, cv.height);
    ctx.fillStyle = getComputedStyle(document.documentElement).getPropertyValue('--accent').trim() || '#00E676';
    ctx.font = '14px monospace';
    drops.forEach((y, i) => {
      ctx.fillText(String.fromCharCode(0x30A0 + Math.random() * 96), i * 16, y * 16);
      if (y * 16 > cv.height && Math.random() > 0.975) drops[i] = 0;
      drops[i]++;
    });
  }, 55);
})();
