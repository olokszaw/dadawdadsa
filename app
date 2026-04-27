<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>KeyGen Pro</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;700;800&family=DM+Mono:wght@400;500&display=swap" rel="stylesheet">
<style>
  :root {
    --bg: #080810;
    --surface: #0f0f1a;
    --border: #1c1c30;
    --accent: #4f46e5;
    --accent2: #06b6d4;
    --green: #10d9a0;
    --text: #f0f0ff;
    --muted: #4a4a6a;
    --muted2: #2a2a45;
  }

  * { margin: 0; padding: 0; box-sizing: border-box; }

  html, body {
    min-height: 100%;
    background: var(--bg);
    color: var(--text);
    font-family: 'DM Mono', monospace;
  }

  /* BG */
  .bg-grid {
    position: fixed;
    inset: 0;
    background-image:
      linear-gradient(rgba(79,70,229,0.03) 1px, transparent 1px),
      linear-gradient(90deg, rgba(79,70,229,0.03) 1px, transparent 1px);
    background-size: 60px 60px;
    animation: gridShift 25s linear infinite;
    pointer-events: none;
  }
  @keyframes gridShift {
    to { transform: translate(60px, 60px); }
  }

  .orb {
    position: fixed;
    border-radius: 50%;
    filter: blur(100px);
    pointer-events: none;
    animation: orbPulse 10s ease-in-out infinite alternate;
  }
  .orb-1 { width: 500px; height: 500px; background: rgba(79,70,229,0.07); top:-150px; left:-150px; }
  .orb-2 { width: 350px; height: 350px; background: rgba(6,182,212,0.05); bottom:-100px; right:-100px; animation-delay:5s; }
  @keyframes orbPulse {
    from { opacity:0.4; transform:scale(1); }
    to   { opacity:1;   transform:scale(1.15); }
  }

  /* Layout */
  .layout {
    position: relative;
    z-index: 1;
    max-width: 680px;
    margin: 0 auto;
    padding: 32px 24px 80px;
  }

  /* Top bar */
  .topbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 48px;
    animation: fadeUp 0.6s cubic-bezier(0.16,1,0.3,1) both;
  }

  .logo {
    font-family: 'Syne', sans-serif;
    font-weight: 800;
    font-size: 13px;
    letter-spacing: 0.25em;
    text-transform: uppercase;
    color: var(--muted);
    display: flex;
    align-items: center;
    gap: 10px;
  }

  .logo-dot {
    width: 6px; height: 6px;
    background: var(--accent);
    border-radius: 50%;
    box-shadow: 0 0 10px var(--accent);
    animation: blink 2s ease-in-out infinite;
  }
  @keyframes blink { 0%,100%{opacity:1}50%{opacity:0.3} }

  .user-pill {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 11px;
    color: var(--muted);
    background: rgba(255,255,255,0.03);
    border: 1px solid var(--border);
    border-radius: 100px;
    padding: 6px 14px 6px 10px;
    cursor: pointer;
    transition: border-color 0.2s, color 0.2s;
  }
  .user-pill:hover { border-color: #ff4466; color: #ff4466; }
  .user-pill svg { width:12px; height:12px; }

  /* Hero */
  .hero {
    margin-bottom: 40px;
    animation: fadeUp 0.6s cubic-bezier(0.16,1,0.3,1) 0.08s both;
  }

  .hero h1 {
    font-family: 'Syne', sans-serif;
    font-weight: 800;
    font-size: clamp(36px, 7vw, 52px);
    line-height: 1.0;
    letter-spacing: -0.02em;
    background: linear-gradient(135deg, #f0f0ff 0%, #7a75ff 60%, #06b6d4 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
    margin-bottom: 10px;
  }

  .hero p {
    font-size: 12px;
    color: var(--muted);
    letter-spacing: 0.08em;
  }

  @keyframes fadeUp {
    from { opacity:0; transform:translateY(20px); }
    to   { opacity:1; transform:translateY(0); }
  }

  /* Panel */
  .panel {
    background: rgba(15,15,26,0.7);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 28px;
    backdrop-filter: blur(20px);
    animation: fadeUp 0.6s cubic-bezier(0.16,1,0.3,1) 0.16s both;
    margin-bottom: 16px;
  }

  .panel-label {
    font-size: 10px;
    letter-spacing: 0.2em;
    text-transform: uppercase;
    color: var(--muted);
    margin-bottom: 16px;
  }

  /* Year selector */
  .year-row {
    display: flex;
    align-items: center;
    gap: 16px;
    margin-bottom: 24px;
  }

  .year-num {
    font-family: 'Syne', sans-serif;
    font-weight: 800;
    font-size: 42px;
    color: var(--text);
    line-height: 1;
    min-width: 110px;
    transition: color 0.15s;
  }

  .arrow-btn {
    width: 38px; height: 38px;
    background: rgba(255,255,255,0.04);
    border: 1px solid var(--border);
    color: var(--muted);
    border-radius: 10px;
    cursor: pointer;
    display: flex; align-items: center; justify-content: center;
    font-size: 20px;
    transition: all 0.15s;
    user-select: none;
  }
  .arrow-btn:hover { background: rgba(79,70,229,0.1); border-color: var(--accent); color: var(--text); }

  /* Months grid */
  .months-grid {
    display: grid;
    grid-template-columns: repeat(6, 1fr);
    gap: 8px;
    margin-bottom: 16px;
  }

  .m-btn {
    background: rgba(255,255,255,0.02);
    border: 1px solid var(--border);
    color: var(--muted);
    padding: 12px 4px;
    border-radius: 10px;
    cursor: pointer;
    font-family: 'DM Mono', monospace;
    font-size: 11px;
    text-align: center;
    transition: all 0.15s;
    user-select: none;
    position: relative;
    overflow: hidden;
  }
  .m-btn::before {
    content: '';
    position: absolute;
    inset: 0;
    background: linear-gradient(135deg, rgba(79,70,229,0.15) 0%, rgba(6,182,212,0.08) 100%);
    opacity: 0;
    transition: opacity 0.2s;
  }
  .m-btn:hover { border-color: rgba(79,70,229,0.5); color: var(--text); }
  .m-btn.on { border-color: var(--accent); color: #fff; }
  .m-btn.on::before { opacity: 1; }

  /* Quick select */
  .quick-row {
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
  }

  .q-btn {
    background: none;
    border: 1px solid var(--muted2);
    color: var(--muted);
    padding: 5px 12px;
    border-radius: 6px;
    cursor: pointer;
    font-family: 'DM Mono', monospace;
    font-size: 10px;
    letter-spacing: 0.08em;
    transition: all 0.15s;
  }
  .q-btn:hover { border-color: var(--accent); color: var(--text); }

  /* Keys panel */
  .keys-panel {
    background: rgba(15,15,26,0.7);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 28px;
    backdrop-filter: blur(20px);
    animation: fadeUp 0.6s cubic-bezier(0.16,1,0.3,1) 0.24s both;
  }

  .keys-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 20px;
  }

  .copy-all-btn {
    background: rgba(16,217,160,0.08);
    border: 1px solid rgba(16,217,160,0.2);
    color: var(--green);
    padding: 6px 14px;
    border-radius: 8px;
    cursor: pointer;
    font-family: 'DM Mono', monospace;
    font-size: 10px;
    letter-spacing: 0.08em;
    transition: all 0.2s;
    display: none;
  }
  .copy-all-btn:hover { background: rgba(16,217,160,0.15); }

  .keys-list {
    display: flex;
    flex-direction: column;
    gap: 8px;
    min-height: 60px;
  }

  .key-row {
    display: flex;
    align-items: center;
    gap: 12px;
    background: rgba(255,255,255,0.02);
    border: 1px solid var(--border);
    border-radius: 10px;
    padding: 12px 16px;
    animation: rowIn 0.2s ease both;
    transition: border-color 0.2s;
  }
  .key-row:hover { border-color: rgba(79,70,229,0.3); }

  @keyframes rowIn {
    from { opacity:0; transform:translateX(-8px); }
    to   { opacity:1; transform:translateX(0); }
  }

  .key-month {
    font-size: 11px;
    color: var(--muted);
    min-width: 68px;
    flex-shrink: 0;
  }

  .key-val {
    font-size: 13px;
    color: var(--green);
    letter-spacing: 0.06em;
    flex: 1;
  }

  .copy-one {
    background: none;
    border: 1px solid var(--muted2);
    color: var(--muted);
    padding: 4px 10px;
    border-radius: 6px;
    cursor: pointer;
    font-family: 'DM Mono', monospace;
    font-size: 10px;
    transition: all 0.15s;
    flex-shrink: 0;
  }
  .copy-one:hover { border-color: var(--accent); color: var(--text); }
  .copy-one.done { color: var(--green); border-color: rgba(16,217,160,0.3); }

  .empty {
    text-align: center;
    color: var(--muted2);
    font-size: 12px;
    padding: 20px;
    letter-spacing: 0.05em;
  }

  /* Count badge */
  .badge {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    background: rgba(79,70,229,0.15);
    color: rgba(165,160,255,0.9);
    font-size: 10px;
    min-width: 20px;
    height: 20px;
    border-radius: 100px;
    padding: 0 6px;
    margin-left: 8px;
    vertical-align: middle;
    transition: all 0.2s;
  }
</style>
</head>
<body>
<div class="bg-grid"></div>
<div class="orb orb-1"></div>
<div class="orb orb-2"></div>

<div class="layout">

  <div class="topbar">
    <div class="logo">
      <div class="logo-dot"></div>
      KeyGen Pro
    </div>
    <div class="user-pill" onclick="logout()" title="Выйти">
      <svg viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5">
        <circle cx="8" cy="5" r="2.5"/>
        <path d="M2 13c0-3.3 2.7-5 6-5s6 1.7 6 5"/>
      </svg>
      <span id="userLabel">...</span>
      <svg viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5">
        <path d="M10 8H4m4-3l3 3-3 3"/>
        <rect x="1" y="2" width="14" height="12" rx="2" opacity=".4"/>
      </svg>
    </div>
  </div>

  <div class="hero">
    <h1>Generate<br>Your Keys</h1>
    <p>Выбери год и месяцы — ключи готовы мгновенно</p>
  </div>

  <!-- Settings panel -->
  <div class="panel">
    <div class="panel-label">Настройки генерации</div>

    <div class="year-row">
      <button class="arrow-btn" onclick="changeYear(-1)">−</button>
      <div class="year-num" id="yearNum">2026</div>
      <button class="arrow-btn" onclick="changeYear(1)">+</button>
    </div>

    <div class="months-grid" id="monthsGrid"></div>

    <div class="quick-row">
      <button class="q-btn" onclick="selAll()">Все</button>
      <button class="q-btn" onclick="selNone()">Сброс</button>
      <button class="q-btn" onclick="selQ(1)">Q1</button>
      <button class="q-btn" onclick="selQ(2)">Q2</button>
      <button class="q-btn" onclick="selQ(3)">Q3</button>
      <button class="q-btn" onclick="selQ(4)">Q4</button>
    </div>
  </div>

  <!-- Keys panel -->
  <div class="keys-panel">
    <div class="keys-header">
      <div class="panel-label" style="margin:0">
        Ключи
        <span class="badge" id="keyCount">0</span>
      </div>
      <button class="copy-all-btn" id="copyAllBtn" onclick="copyAll()">📋 Скопировать все</button>
    </div>
    <div class="keys-list" id="keysList">
      <div class="empty">Выберите месяцы выше ↑</div>
    </div>
  </div>

</div>

<script>
  // ─── AUTH GUARD ──────────────────────────────────────────────────────────
  if (!sessionStorage.getItem('kg_auth')) {
    window.location.href = 'index.html';
  }
  document.getElementById('userLabel').textContent = sessionStorage.getItem('kg_user') || 'user';

  function logout() {
    sessionStorage.clear();
    window.location.href = 'index.html';
  }

  // ─── HASH ────────────────────────────────────────────────────────────────
  const SECRET = "x9Kq2mZpL7vNwRtY";

  function simpleHash(data) {
    const INIT  = BigInt("0xcbf29ce484222325");
    const PRIME = BigInt("0x100000001b3");
    const MASK  = BigInt("0xFFFFFFFFFFFFFFFF");
    let h = INIT;
    const s1 = data + SECRET;
    for (let i = 0; i < s1.length; i++) {
      h ^= BigInt(s1.charCodeAt(i));
      h = (h * PRIME) & MASK;
    }
    const s2 = SECRET + data;
    for (let i = 0; i < s2.length; i++) {
      h ^= BigInt(s2.charCodeAt(i));
      h = (h * PRIME) & MASK;
      h ^= (h >> BigInt(33));
    }
    return h.toString(16).toUpperCase().padStart(16, '0');
  }

  function generateKey(y, m) {
    const h = simpleHash(`${y}-${m}`);
    return `${h.slice(0,4)}-${h.slice(4,8)}-${h.slice(8,12)}-${h.slice(12,16)}`;
  }

  // ─── STATE ───────────────────────────────────────────────────────────────
  const MONTHS = ["Янв","Фев","Мар","Апр","Май","Июн","Июл","Авг","Сен","Окт","Ноя","Дек"];
  let year = 2026;
  let sel  = new Set();

  // ─── YEAR ────────────────────────────────────────────────────────────────
  function changeYear(d) {
    year += d;
    const el = document.getElementById('yearNum');
    el.style.color = 'var(--accent2)';
    el.textContent = year;
    setTimeout(() => el.style.color = '', 300);
    renderKeys();
  }

  // ─── MONTHS ──────────────────────────────────────────────────────────────
  function renderMonths() {
    const g = document.getElementById('monthsGrid');
    g.innerHTML = '';
    for (let i = 1; i <= 12; i++) {
      const b = document.createElement('button');
      b.className = 'm-btn' + (sel.has(i) ? ' on' : '');
      b.textContent = MONTHS[i-1];
      b.onclick = () => { sel.has(i) ? sel.delete(i) : sel.add(i); renderMonths(); renderKeys(); };
      g.appendChild(b);
    }
  }

  function selAll()  { for (let i=1;i<=12;i++) sel.add(i);    renderMonths(); renderKeys(); }
  function selNone() { sel.clear();                            renderMonths(); renderKeys(); }
  function selQ(q)   { const s=(q-1)*3+1; for(let i=s;i<s+3;i++) sel.add(i); renderMonths(); renderKeys(); }

  // ─── KEYS ─────────────────────────────────────────────────────────────────
  function renderKeys() {
    const list    = document.getElementById('keysList');
    const btn     = document.getElementById('copyAllBtn');
    const counter = document.getElementById('keyCount');
    const sorted  = [...sel].sort((a,b)=>a-b);

    counter.textContent = sorted.length;

    if (!sorted.length) {
      list.innerHTML = '<div class="empty">Выберите месяцы выше ↑</div>';
      btn.style.display = 'none';
      return;
    }

    list.innerHTML = '';
    sorted.forEach((m, idx) => {
      const key = generateKey(year, m);
      const row = document.createElement('div');
      row.className = 'key-row';
      row.style.animationDelay = idx * 30 + 'ms';

      const copyBtn = document.createElement('button');
      copyBtn.className = 'copy-one';
      copyBtn.textContent = 'COPY';
      copyBtn.onclick = () => {
        navigator.clipboard.writeText(key);
        copyBtn.textContent = '✓';
        copyBtn.classList.add('done');
        setTimeout(() => { copyBtn.textContent = 'COPY'; copyBtn.classList.remove('done'); }, 1500);
      };

      row.innerHTML = `
        <div class="key-month">${MONTHS[m-1]} ${year}</div>
        <div class="key-val">${key}</div>
      `;
      row.appendChild(copyBtn);
      list.appendChild(row);
    });

    btn.style.display = sorted.length > 1 ? 'inline-block' : 'none';
  }

  function copyAll() {
    const sorted = [...sel].sort((a,b)=>a-b);
    const txt = sorted.map(m => `${MONTHS[m-1]} ${year}: ${generateKey(year,m)}`).join('\n');
    navigator.clipboard.writeText(txt);
    const b = document.getElementById('copyAllBtn');
    b.textContent = '✓ Скопировано!';
    setTimeout(() => b.textContent = '📋 Скопировать все', 2000);
  }

  // Init
  renderMonths();
  renderKeys();
</script>
</body>
</html>
