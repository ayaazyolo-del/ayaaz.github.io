<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Ayaaz — Portfolio</title>
<link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
<style>
  *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

  :root {
    --bg: #0a0a0f;
    --bg2: #111118;
    --bg3: #16161f;
    --accent: #7c6fff;
    --accent2: #a89dff;
    --accent-dim: rgba(124, 111, 255, 0.12);
    --accent-border: rgba(124, 111, 255, 0.25);
    --text: #f0eeff;
    --text2: rgba(240, 238, 255, 0.55);
    --text3: rgba(240, 238, 255, 0.28);
    --border: rgba(255, 255, 255, 0.07);
    --border2: rgba(255, 255, 255, 0.12);
  }

  html { scroll-behavior: smooth; }

  body {
    font-family: 'DM Sans', sans-serif;
    background: var(--bg);
    color: var(--text);
    min-height: 100vh;
    overflow-x: hidden;
  }

  body::before {
    content: '';
    position: fixed;
    inset: 0;
    background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noise)' opacity='0.04'/%3E%3C/svg%3E");
    pointer-events: none;
    z-index: 0;
    opacity: 0.5;
  }

  body::after {
    content: '';
    position: fixed;
    top: -200px;
    left: 50%;
    transform: translateX(-50%);
    width: 700px;
    height: 500px;
    background: radial-gradient(ellipse, rgba(124,111,255,0.12) 0%, transparent 70%);
    pointer-events: none;
    z-index: 0;
  }

  nav {
    position: sticky;
    top: 0;
    z-index: 100;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 1.25rem 3rem;
    background: rgba(10,10,15,0.85);
    backdrop-filter: blur(12px);
    border-bottom: 1px solid var(--border);
  }

  .nav-logo {
    font-family: 'DM Serif Display', serif;
    font-size: 22px;
    color: var(--text);
    letter-spacing: -0.5px;
  }
  .nav-logo span { color: var(--accent); font-style: italic; }

  .nav-links { display: flex; gap: 32px; }
  .nav-links a {
    font-size: 13px;
    font-weight: 400;
    color: var(--text2);
    text-decoration: none;
    letter-spacing: 0.3px;
    transition: color 0.2s;
  }
  .nav-links a:hover { color: var(--text); }

  .nav-cta {
    font-size: 13px;
    font-weight: 500;
    color: var(--accent2);
    background: var(--accent-dim);
    border: 1px solid var(--accent-border);
    border-radius: 6px;
    padding: 7px 18px;
    cursor: pointer;
    text-decoration: none;
    transition: background 0.2s, color 0.2s;
  }
  .nav-cta:hover { background: rgba(124,111,255,0.22); color: #fff; }

  .hero {
    position: relative;
    z-index: 1;
    max-width: 860px;
    margin: 0 auto;
    padding: 7rem 3rem 6rem;
  }

  .hero-badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: var(--accent-dim);
    border: 1px solid var(--accent-border);
    color: var(--accent2);
    font-size: 12px;
    font-weight: 500;
    padding: 5px 14px;
    border-radius: 100px;
    margin-bottom: 2.5rem;
    letter-spacing: 0.3px;
  }
  .badge-dot {
    width: 6px; height: 6px;
    border-radius: 50%;
    background: var(--accent);
    animation: breathe 2.4s ease-in-out infinite;
  }
  @keyframes breathe { 0%,100%{opacity:1;transform:scale(1)} 50%{opacity:0.4;transform:scale(0.8)} }

  .hero h1 {
    font-family: 'DM Serif Display', serif;
    font-size: clamp(42px, 6vw, 68px);
    font-weight: 400;
    line-height: 1.1;
    letter-spacing: -1.5px;
    color: var(--text);
    margin-bottom: 1.5rem;
  }
  .hero h1 em { color: var(--accent); font-style: italic; }

  .hero-sub {
    font-size: 17px;
    color: var(--text2);
    line-height: 1.8;
    max-width: 520px;
    margin-bottom: 3rem;
    font-weight: 300;
  }

  .hero-actions { display: flex; gap: 12px; flex-wrap: wrap; }

  .btn-primary {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: var(--accent);
    color: #fff;
    font-size: 14px;
    font-weight: 500;
    padding: 12px 26px;
    border-radius: 8px;
    border: none;
    cursor: pointer;
    text-decoration: none;
    transition: background 0.2s, transform 0.15s;
    letter-spacing: 0.2px;
  }
  .btn-primary:hover { background: #9288ff; transform: translateY(-1px); }

  .btn-secondary {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: transparent;
    color: var(--text2);
    font-size: 14px;
    font-weight: 400;
    padding: 12px 26px;
    border-radius: 8px;
    border: 1px solid var(--border2);
    cursor: pointer;
    text-decoration: none;
    transition: color 0.2s, border-color 0.2s, transform 0.15s;
  }
  .btn-secondary:hover { color: var(--text); border-color: rgba(255,255,255,0.25); transform: translateY(-1px); }

  .section {
    position: relative;
    z-index: 1;
    max-width: 860px;
    margin: 0 auto;
    padding: 4rem 3rem;
  }

  .section-eyebrow {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 1.75rem;
  }
  .eyebrow-line { flex: 0 0 28px; height: 1px; background: var(--accent); opacity: 0.6; }
  .eyebrow-text {
    font-size: 11px;
    font-weight: 500;
    letter-spacing: 2px;
    text-transform: uppercase;
    color: var(--accent2);
  }

  .section h2 {
    font-family: 'DM Serif Display', serif;
    font-size: 36px;
    font-weight: 400;
    color: var(--text);
    letter-spacing: -0.5px;
    margin-bottom: 2rem;
  }

  hr.divider {
    border: none;
    border-top: 1px solid var(--border);
    margin: 0 3rem;
    position: relative;
    z-index: 1;
  }

  .journey-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
    gap: 14px;
  }

  .jcard {
    background: var(--bg2);
    border: 1px solid var(--border);
    border-radius: 12px;
    padding: 1.5rem;
    transition: border-color 0.2s, transform 0.2s;
  }
  .jcard:hover { border-color: var(--accent-border); transform: translateY(-2px); }

  .jcard-icon {
    width: 38px; height: 38px;
    background: var(--accent-dim);
    border: 1px solid var(--accent-border);
    border-radius: 8px;
    display: flex; align-items: center; justify-content: center;
    margin-bottom: 1.25rem;
  }
  .jcard-icon svg { width: 16px; height: 16px; stroke: var(--accent2); fill: none; stroke-width: 1.7; stroke-linecap: round; stroke-linejoin: round; }

  .jcard h3 { font-size: 14px; font-weight: 500; color: var(--text); margin-bottom: 8px; }
  .jcard p { font-size: 13px; color: var(--text2); line-height: 1.7; }

  .skills-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(140px, 1fr));
    gap: 10px;
    margin-bottom: 1rem;
  }

  .skill-pill {
    background: var(--bg2);
    border: 1px solid var(--border);
    border-radius: 8px;
    padding: 12px 18px;
    font-size: 13px;
    color: var(--text2);
    text-align: center;
    transition: border-color 0.2s, color 0.2s;
  }
  .skill-pill:hover { border-color: var(--border2); color: var(--text); }
  .skill-pill.active {
    background: var(--accent-dim);
    border-color: var(--accent-border);
    color: var(--accent2);
  }

  .skills-note { font-size: 12px; color: var(--text3); margin-top: 12px; }
  .skills-note span { color: var(--accent); }

  .about-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 2rem;
    background: var(--bg2);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 2rem 2.25rem;
  }

  @media (max-width: 600px) {
    .about-grid { grid-template-columns: 1fr; }
    nav { padding: 1rem 1.5rem; }
    .nav-links { display: none; }
    .hero { padding: 5rem 1.5rem 4rem; }
    .section { padding: 3rem 1.5rem; }
    hr.divider { margin: 0 1.5rem; }
  }

  .about-text p { font-size: 14px; color: var(--text2); line-height: 1.9; font-weight: 300; }
  .about-text p + p { margin-top: 1rem; }

  .about-stats { display: flex; flex-direction: column; gap: 20px; justify-content: center; }

  .stat { border-left: 2px solid var(--accent); padding-left: 18px; }
  .stat-num { font-family: 'DM Serif Display', serif; font-size: 30px; color: var(--text); letter-spacing: -1px; }
  .stat-label { font-size: 12px; color: var(--text3); margin-top: 2px; letter-spacing: 0.3px; }

  .contact-block {
    background: var(--bg2);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 3rem;
    text-align: center;
  }

  .contact-block h2 {
    font-family: 'DM Serif Display', serif;
    font-size: 36px;
    font-weight: 400;
    letter-spacing: -0.5px;
    margin-bottom: 0.75rem;
  }
  .contact-block h2 em { color: var(--accent); font-style: italic; }

  .contact-block .sub { font-size: 15px; color: var(--text2); font-weight: 300; max-width: 420px; margin: 0 auto 2.25rem; }

  .contact-links { display: flex; gap: 12px; justify-content: center; flex-wrap: wrap; }

  .clink {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: var(--bg3);
    border: 1px solid var(--border2);
    border-radius: 8px;
    padding: 11px 20px;
    font-size: 13px;
    color: var(--text2);
    text-decoration: none;
    transition: color 0.2s, border-color 0.2s, background 0.2s;
  }
  .clink:hover { color: var(--text); border-color: rgba(255,255,255,0.22); background: rgba(255,255,255,0.05); }
  .clink svg { width: 15px; height: 15px; stroke: currentColor; fill: none; stroke-width: 1.7; stroke-linecap: round; stroke-linejoin: round; }

  footer {
    position: relative;
    z-index: 1;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 1.5rem 3rem;
    border-top: 1px solid var(--border);
    flex-wrap: wrap;
    gap: 8px;
  }
  footer p { font-size: 12px; color: var(--text3); }

  .fade-in { opacity: 0; transform: translateY(18px); animation: fadeUp 0.7s ease forwards; }
  @keyframes fadeUp { to { opacity: 1; transform: translateY(0); } }
  .delay-1 { animation-delay: 0.1s; }
  .delay-2 { animation-delay: 0.22s; }
  .delay-3 { animation-delay: 0.34s; }
  .delay-4 { animation-delay: 0.46s; }
</style>
</head>
<body>

<nav>
  <div class="nav-logo">ayaaz<span>.</span></div>
  <div class="nav-links">
    <a href="#journey">journey</a>
    <a href="#skills">skills</a>
    <a href="#about">about</a>
    <a href="#contact">contact</a>
  </div>
  <a href="mailto:ayaazyolo@gmail.com" class="nav-cta">say hello →</a>
</nav>

<section class="hero">
  <div class="hero-badge fade-in">
    <div class="badge-dot"></div>
    open to opportunities
  </div>
  <h1 class="fade-in delay-1">Hi, I'm <em>Ayaaz.</em><br>I'm just getting<br>started.</h1>
  <p class="hero-sub fade-in delay-2">Higher Secondary graduate from Tamil Nadu State Board, stepping into the world of technology and programming — curious, motivated, and ready to grow.</p>
  <div class="hero-actions fade-in delay-3">
    <a href="#journey" class="btn-primary">my journey →</a>
    <a href="mailto:ayaazyolo@gmail.com" class="btn-secondary">get in touch</a>
  </div>
</section>

<hr class="divider">

<section class="section" id="journey">
  <div class="section-eyebrow">
    <div class="eyebrow-line"></div>
    <span class="eyebrow-text">my story</span>
  </div>
  <h2>Where I'm coming from</h2>
  <div class="journey-grid">
    <div class="jcard">
      <div class="jcard-icon">
        <svg viewBox="0 0 24 24"><path d="M22 10v6M2 10l10-5 10 5-10 5z"/><path d="M6 12v5c3 3 9 3 12 0v-5"/></svg>
      </div>
      <h3>Tamil Nadu State Board — Class XII</h3>
      <p>Completed higher secondary education in Tamil Nadu, building a strong academic foundation for the journey ahead.</p>
    </div>
    <div class="jcard">
      <div class="jcard-icon">
        <svg viewBox="0 0 24 24"><polyline points="16 18 22 12 16 6"/><polyline points="8 6 2 12 8 18"/></svg>
      </div>
      <h3>Beginning to programme</h3>
      <p>Exploring programming for the first time — learning the fundamentals, embracing the beginner's mindset, and enjoying every small win.</p>
    </div>
    <div class="jcard">
      <div class="jcard-icon">
        <svg viewBox="0 0 24 24"><path d="M12 2L2 7l10 5 10-5-10-5z"/><path d="M2 17l10 5 10-5"/><path d="M2 12l10 5 10-5"/></svg>
      </div>
      <h3>What's ahead</h3>
      <p>Aspiring to become a developer, build real-world projects, and carve a path in the tech industry from Tamil Nadu.</p>
    </div>
  </div>
</section>

<hr class="divider">

<section class="section" id="skills">
  <div class="section-eyebrow">
    <div class="eyebrow-line"></div>
    <span class="eyebrow-text">toolbox</span>
  </div>
  <h2>Skills</h2>
  <div class="skills-grid">
    <div class="skill-pill active">Python</div>
    <div class="skill-pill active">HTML</div>
    <div class="skill-pill active">CSS</div>
    <div class="skill-pill">Problem Solving</div>
    <div class="skill-pill">Tamil</div>
    <div class="skill-pill">English</div>
  </div>
  <p class="skills-note"><span>●</span> Purple pills = actively learning right now</p>
</section>

<hr class="divider">

<section class="section" id="about">
  <div class="section-eyebrow">
    <div class="eyebrow-line"></div>
    <span class="eyebrow-text">about me</span>
  </div>
  <h2>A little more</h2>
  <div class="about-grid">
    <div class="about-text">
      <p>I'm Ayaaz, based in Tamil Nadu. I recently completed my Class XII exams from the Tamil Nadu State Board and I'm now taking my first steps into programming and technology.</p>
      <p>I believe every expert was once a beginner. This portfolio is the very start of my journey — built with curiosity, honesty, and a genuine desire to keep learning and improving every single day.</p>
    </div>
    <div class="about-stats">
      <div class="stat">
        <div class="stat-num">2026</div>
        <div class="stat-label">Class XII completed</div>
      </div>
      <div class="stat">
        <div class="stat-num">Tamil Nadu</div>
        <div class="stat-label">State Board graduate</div>
      </div>
      <div class="stat">
        <div class="stat-num">Day 1</div>
        <div class="stat-label">of the programming journey</div>
      </div>
    </div>
  </div>
</section>

<hr class="divider">

<section class="section" id="contact">
  <div class="contact-block">
    <h2>Let's <em>connect.</em></h2>
    <p class="sub">I'm open to advice, mentorship, and connecting with people in tech. Don't hesitate to reach out.</p>
    <div class="contact-links">
      <a href="mailto:ayaazyolo@gmail.com" class="clink">
        <svg viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/></svg>
        ayaazyolo@gmail.com
      </a>
    </div>
  </div>
</section>

<footer>
  <p>© 2026 Ayaaz — Tamil Nadu, India</p>
  <p>built with curiosity &amp; care</p>
</footer>

</body>
</html>
