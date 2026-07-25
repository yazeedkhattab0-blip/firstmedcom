<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FirstMed Medical Complex — Book Your Appointment</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;600;700;800&family=Cairo:wght@400;600;700;800&display=swap" rel="stylesheet">
<style>
  :root{
    --teal-950:#03181c;
    --teal-900:#06272c;
    --teal-800:#0a3d42;
    --teal-700:#0f545a;
    --cyan-500:#22b8c8;
    --cyan-400:#3fd0dd;
    --cyan-300:#7fe3ec;
    --ink:#0a2226;
    --paper:#f4fcfc;
    --white:#ffffff;
    --line:rgba(10,61,66,.12);
    --shadow: 0 20px 50px -20px rgba(6,39,44,.35);
  }
  *{box-sizing:border-box;}
  html{scroll-behavior:smooth;}
  body{
    margin:0;
    font-family:'Manrope',sans-serif;
    background:var(--paper);
    color:var(--ink);
    -webkit-font-smoothing:antialiased;
  }
  html[dir="rtl"] body{ font-family:'Cairo','Manrope',sans-serif; }
  img{max-width:100%;display:block;}
  a{color:inherit;text-decoration:none;}
  button{font-family:inherit;cursor:pointer;}
  .wrap{max-width:1180px;margin:0 auto;padding:0 24px;}

  /* ===== Header ===== */
  header{
    position:sticky;top:0;z-index:100;
    background:rgba(244,252,252,.86);
    backdrop-filter:blur(14px);
    border-bottom:1px solid var(--line);
  }
  .nav{display:flex;align-items:center;justify-content:space-between;padding:14px 0;}
  .brand{display:flex;align-items:center;gap:12px;}
  .brand img{height:44px;width:auto;}
  .brand-name{font-weight:800;font-size:19px;letter-spacing:-.02em;color:var(--teal-900);}
  .brand-sub{font-size:11px;letter-spacing:.08em;text-transform:uppercase;color:var(--cyan-500);font-weight:700;}
  .nav-links{display:flex;gap:32px;font-weight:600;font-size:15px;}
  .nav-links a{color:var(--teal-800);opacity:.85;transition:opacity .2s;}
  .nav-links a:hover{opacity:1;color:var(--cyan-500);}
  .nav-actions{display:flex;align-items:center;gap:14px;}
  .lang-btn{
    display:flex;align-items:center;gap:6px;
    border:1.5px solid var(--teal-800);
    background:transparent;color:var(--teal-800);
    padding:8px 16px;border-radius:999px;font-weight:700;font-size:14px;
    transition:.2s;
  }
  .lang-btn:hover{background:var(--teal-800);color:#fff;}
  .btn-primary{
    background:linear-gradient(135deg,var(--cyan-500),var(--teal-700));
    color:#fff;padding:11px 24px;border-radius:999px;font-weight:700;font-size:14.5px;
    border:none;box-shadow:0 10px 24px -10px rgba(34,184,200,.6);
    transition:transform .2s, box-shadow .2s;
  }
  .btn-primary:hover{transform:translateY(-2px);box-shadow:0 16px 30px -10px rgba(34,184,200,.75);}
  @media (max-width:860px){ .nav-links{display:none;} }

  /* ===== Hero ===== */
  .hero{
    position:relative;overflow:hidden;
    background:radial-gradient(1200px 600px at 15% -10%, rgba(63,208,221,.35), transparent 60%),
               radial-gradient(900px 500px at 100% 0%, rgba(15,84,90,.5), transparent 55%),
               linear-gradient(180deg,var(--teal-950),var(--teal-900) 60%, var(--teal-800));
    color:#fff;padding:100px 0 130px;
  }
  .hero-grid{display:grid;grid-template-columns:1.1fr .9fr;gap:60px;align-items:center;}
  @media (max-width:900px){ .hero-grid{grid-template-columns:1fr;text-align:center;} .hero-visual{order:-1;} }
  .eyebrow{
    display:inline-flex;align-items:center;gap:8px;
    background:rgba(63,208,221,.14);border:1px solid rgba(63,208,221,.4);
    color:var(--cyan-300);padding:7px 16px;border-radius:999px;
    font-size:13px;font-weight:700;letter-spacing:.03em;margin-bottom:26px;
  }
  .eyebrow .dot{width:7px;height:7px;border-radius:50%;background:var(--cyan-400);box-shadow:0 0 0 4px rgba(63,208,221,.25);}
  h1.headline{
    font-size:clamp(38px,5.4vw,64px);
    font-weight:800;line-height:1.03;letter-spacing:-.03em;margin:0 0 22px;
  }
  h1.headline .accent{background:linear-gradient(90deg,var(--cyan-300),var(--cyan-500));-webkit-background-clip:text;background-clip:text;color:transparent;}
  .hero-copy{font-size:18px;line-height:1.6;color:rgba(255,255,255,.78);max-width:520px;margin:0 0 36px;}
  @media (max-width:900px){ .hero-copy{margin-inline:auto;} }
  .hero-cta{display:flex;gap:16px;flex-wrap:wrap;}
  @media (max-width:900px){ .hero-cta{justify-content:center;} }
  .btn-ghost{
    display:inline-flex;align-items:center;gap:8px;
    padding:14px 26px;border-radius:999px;font-weight:700;font-size:15.5px;
    border:1.5px solid rgba(255,255,255,.35);color:#fff;
    transition:.2s;
  }
  .btn-ghost:hover{border-color:#fff;background:rgba(255,255,255,.08);}
  .btn-hero{
    padding:15px 30px;border-radius:999px;font-weight:800;font-size:15.5px;border:none;
    background:linear-gradient(135deg,#fff,var(--cyan-300));color:var(--teal-950);
    box-shadow:0 18px 40px -14px rgba(63,208,221,.7);
    transition:transform .2s;
  }
  .btn-hero:hover{transform:translateY(-3px) scale(1.02);}
  .hero-stats{display:flex;gap:36px;margin-top:52px;flex-wrap:wrap;}
  @media (max-width:900px){ .hero-stats{justify-content:center;} }
  .stat-num{font-size:30px;font-weight:800;color:#fff;}
  .stat-label{font-size:13px;color:rgba(255,255,255,.6);font-weight:600;}

  .hero-visual{position:relative;}
  .hero-card{
    background:rgba(255,255,255,.06);border:1px solid rgba(255,255,255,.16);
    border-radius:28px;padding:34px;backdrop-filter:blur(10px);
    box-shadow:var(--shadow);
  }
  .hero-card .logo-badge{
    width:96px;height:96px;border-radius:24px;background:#fff;
    display:flex;align-items:center;justify-content:center;padding:12px;margin:0 auto 22px;
  }
  .hero-card .logo-badge img{width:100%;height:100%;object-fit:contain;}
  .hero-card h3{text-align:center;color:#fff;font-size:20px;margin:0 0 6px;}
  .hero-card p.sub{text-align:center;color:rgba(255,255,255,.65);font-size:14px;margin:0 0 26px;}
  .mini-row{display:flex;align-items:center;justify-content:space-between;padding:14px 0;border-top:1px solid rgba(255,255,255,.12);}
  .mini-row:first-of-type{border-top:none;}
  .mini-row .l{color:rgba(255,255,255,.85);font-weight:600;font-size:14.5px;display:flex;align-items:center;gap:10px;}
  .mini-row .r{color:var(--cyan-300);font-weight:700;font-size:14px;}
  .pip{width:9px;height:9px;border-radius:50%;background:var(--cyan-400);}

  /* wave divider */
  .wave{display:block;width:100%;height:80px;margin-bottom:-2px;}

  /* ===== Section shells ===== */
  section{padding:88px 0;}
  .section-head{max-width:640px;margin:0 auto 50px;text-align:center;}
  .section-tag{color:var(--cyan-500);font-weight:800;font-size:13px;letter-spacing:.1em;text-transform:uppercase;margin-bottom:12px;display:block;}
  .section-title{font-size:clamp(28px,3.4vw,42px);font-weight:800;letter-spacing:-.02em;color:var(--teal-950);margin:0 0 14px;}
  .section-desc{color:#4c6669;font-size:16.5px;line-height:1.6;}

  /* ===== Services ===== */
  .services-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:24px;}
  @media (max-width:900px){ .services-grid{grid-template-columns:repeat(2,1fr);} }
  @media (max-width:620px){ .services-grid{grid-template-columns:1fr;} }
  .service-card{
    background:#fff;border:1px solid var(--line);border-radius:22px;padding:32px 26px;
    transition:transform .25s, box-shadow .25s, border-color .25s;
  }
  .service-card:hover{transform:translateY(-6px);box-shadow:var(--shadow);border-color:transparent;}
  .service-icon{
    width:56px;height:56px;border-radius:16px;
    background:linear-gradient(135deg,var(--cyan-400),var(--teal-700));
    display:flex;align-items:center;justify-content:center;margin-bottom:20px;
    box-shadow:0 10px 22px -10px rgba(34,184,200,.6);
  }
  .service-icon svg{width:28px;height:28px;stroke:#fff;fill:none;stroke-width:1.8;}
  .service-card h3{font-size:19px;font-weight:800;color:var(--teal-950);margin:0 0 12px;}
  .service-card ul{list-style:none;margin:0;padding:0;display:flex;flex-direction:column;gap:8px;}
  .service-card li{font-size:14.5px;color:#4c6669;position:relative;padding-inline-start:18px;}
  .service-card li::before{content:"";position:absolute;inset-inline-start:0;top:8px;width:6px;height:6px;border-radius:50%;background:var(--cyan-500);}

  /* ===== Why us ===== */
  .why-wrap{display:grid;grid-template-columns:1fr 1fr;gap:60px;align-items:center;}
  @media (max-width:900px){ .why-wrap{grid-template-columns:1fr;} }
  .why-list{display:flex;flex-direction:column;gap:22px;}
  .why-item{display:flex;gap:16px;}
  .why-num{
    flex:none;width:44px;height:44px;border-radius:14px;
    background:var(--teal-900);color:var(--cyan-300);
    display:flex;align-items:center;justify-content:center;font-weight:800;font-size:16px;
  }
  .why-item h4{margin:0 0 6px;font-size:17px;font-weight:800;color:var(--teal-950);}
  .why-item p{margin:0;font-size:14.5px;color:#4c6669;line-height:1.55;}
  .why-visual{
    background:linear-gradient(160deg,var(--teal-900),var(--teal-700));
    border-radius:28px;padding:44px;color:#fff;position:relative;overflow:hidden;
  }
  .why-visual::after{content:"";position:absolute;inset:0;background:radial-gradient(500px 300px at 90% 10%, rgba(63,208,221,.35), transparent 60%);}
  .why-visual .content{position:relative;z-index:1;}
  .why-visual .big-logo{width:110px;height:110px;background:#fff;border-radius:26px;padding:14px;margin-bottom:26px;}
  .why-visual .big-logo img{width:100%;height:100%;object-fit:contain;}
  .why-visual h3{font-size:24px;font-weight:800;margin:0 0 12px;}
  .why-visual p{color:rgba(255,255,255,.75);font-size:15px;line-height:1.6;margin:0 0 26px;}
  .badge-row{display:flex;gap:14px;flex-wrap:wrap;}
  .badge{background:rgba(255,255,255,.1);border:1px solid rgba(255,255,255,.2);padding:8px 14px;border-radius:999px;font-size:13px;font-weight:700;}

  /* ===== Booking ===== */
  .booking{
    background:linear-gradient(180deg,var(--teal-950),var(--teal-900));
    color:#fff;border-radius:36px;position:relative;overflow:hidden;
  }
  .booking::before{content:"";position:absolute;inset:0;background:radial-gradient(700px 400px at 10% 0%, rgba(63,208,221,.28), transparent 60%);}
  .booking-inner{position:relative;z-index:1;padding:70px 50px;}
  @media (max-width:640px){ .booking-inner{padding:50px 22px;} }
  .booking-grid{display:grid;grid-template-columns:.9fr 1.1fr;gap:56px;align-items:start;}
  @media (max-width:900px){ .booking-grid{grid-template-columns:1fr;} }
  .booking h2{font-size:clamp(26px,3vw,36px);font-weight:800;margin:0 0 16px;letter-spacing:-.02em;}
  .booking p.lead{color:rgba(255,255,255,.72);font-size:15.5px;line-height:1.6;margin:0 0 30px;}
  .contact-line{display:flex;align-items:center;gap:12px;margin-bottom:16px;font-size:14.5px;color:rgba(255,255,255,.85);}
  .contact-line .ic{width:36px;height:36px;border-radius:10px;background:rgba(63,208,221,.16);display:flex;align-items:center;justify-content:center;flex:none;}
  .contact-line .ic svg{width:17px;height:17px;stroke:var(--cyan-300);fill:none;stroke-width:2;}

  form.book-form{
    background:rgba(255,255,255,.06);border:1px solid rgba(255,255,255,.16);
    border-radius:24px;padding:30px;backdrop-filter:blur(8px);
  }
  .form-row{display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-bottom:16px;}
  @media (max-width:520px){ .form-row{grid-template-columns:1fr;} }
  .field{display:flex;flex-direction:column;gap:7px;}
  .field label{font-size:12.5px;font-weight:700;color:rgba(255,255,255,.75);text-transform:uppercase;letter-spacing:.05em;}
  .field input, .field select, .field textarea{
    background:rgba(255,255,255,.08);border:1px solid rgba(255,255,255,.22);
    border-radius:12px;padding:12px 14px;color:#fff;font-size:14.5px;font-family:inherit;
    outline:none;transition:border-color .2s, background .2s;
  }
  .field input::placeholder, .field textarea::placeholder{color:rgba(255,255,255,.4);}
  .field input:focus, .field select:focus, .field textarea:focus{border-color:var(--cyan-400);background:rgba(255,255,255,.12);}
  .field select option{color:#0a2226;}
  .submit-btn{
    width:100%;margin-top:8px;padding:15px;border:none;border-radius:14px;
    background:linear-gradient(135deg,var(--cyan-400),var(--cyan-500));
    color:var(--teal-950);font-weight:800;font-size:15.5px;
    box-shadow:0 16px 34px -14px rgba(63,208,221,.8);
    transition:transform .2s;
  }
  .submit-btn:hover{transform:translateY(-2px);}
  .confirm-box{
    display:none;margin-top:16px;padding:14px 16px;border-radius:12px;
    background:rgba(63,208,221,.16);border:1px solid rgba(63,208,221,.45);
    color:var(--cyan-300);font-size:14px;font-weight:700;
  }
  .confirm-box.show{display:block;}
  .confirm-box.error{
    background:rgba(196,14,14,.14);border:1px solid #c40e0e;color:#c40e0e;font-weight:800;
  }
  .field.invalid label{color:#c40e0e;}
  .field.invalid input, .field.invalid select, .field.invalid textarea{
    border-color:#c40e0e !important;
    background:rgba(196,14,14,.12) !important;
    box-shadow:0 0 0 3px rgba(196,14,14,.22);
  }
  .field-error-msg{
    display:none;color:#c40e0e;font-size:12.5px;font-weight:800;margin-top:2px;
  }
  .field.invalid .field-error-msg{display:block;}
  @keyframes shakeField{
    10%,90%{transform:translateX(-1px);}
    20%,80%{transform:translateX(2px);}
    30%,50%,70%{transform:translateX(-4px);}
    40%,60%{transform:translateX(4px);}
  }
  @keyframes flashRed{
    0%{border-color:#ff1a1a;background:rgba(255,26,26,.28);box-shadow:0 0 0 5px rgba(255,26,26,.35);}
    100%{border-color:#c40e0e;background:rgba(196,14,14,.12);box-shadow:0 0 0 3px rgba(196,14,14,.22);}
  }
  .field.invalid input, .field.invalid select{
    animation:shakeField .5s cubic-bezier(.36,.07,.19,.97) both, flashRed .5s ease-out both;
  }
  @keyframes shakeForm{
    10%,90%{transform:translateX(-1px);}
    20%,80%{transform:translateX(2px);}
    30%,50%,70%{transform:translateX(-5px);}
    40%,60%{transform:translateX(5px);}
  }
  form.book-form.shake{animation:shakeForm .5s cubic-bezier(.36,.07,.19,.97) both;}

  /* ===== Footer ===== */
  footer{background:var(--teal-950);color:rgba(255,255,255,.6);padding:50px 0 26px;}
  .foot-top{display:flex;justify-content:space-between;flex-wrap:wrap;gap:30px;padding-bottom:34px;border-bottom:1px solid rgba(255,255,255,.1);}
  .foot-brand{display:flex;align-items:center;gap:12px;}
  .foot-brand img{height:36px;background:#fff;border-radius:8px;padding:4px;}
  .foot-brand span{color:#fff;font-weight:800;font-size:17px;}
  .foot-links{display:flex;gap:30px;font-size:14px;font-weight:600;flex-wrap:wrap;}
  .foot-links a:hover{color:var(--cyan-300);}
  .foot-bottom{padding-top:22px;font-size:13px;display:flex;justify-content:space-between;flex-wrap:wrap;gap:10px;}

  /* reveal animation */
  .reveal{opacity:0;transform:translateY(24px);transition:opacity .7s ease, transform .7s ease;}
  .reveal.in{opacity:1;transform:translateY(0);}

  html[dir="rtl"] .service-card li{padding-inline-start:0;padding-inline-end:18px;}
  html[dir="rtl"] .service-card li::before{inset-inline-start:auto;inset-inline-end:0;}
</style>
</head>
<body>

<header>
  <div class="wrap nav">
    <div class="brand">
      <svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg"><path d="M50 15 L68 33 L50 51 L32 33 Z" fill="#3fd0dd"/><path d="M68 33 L86 15 L86 51 L68 69 Z" fill="#7fe3ec"/><path d="M32 33 L14 15 L14 51 L32 69 Z" fill="#0f545a"/><path d="M50 51 L68 69 L50 87 L32 69 Z" fill="#22b8c8"/><circle cx="50" cy="58" r="7" fill="#fff"/></svg>
      <div>
        <div class="brand-name" data-i18n="brandName">FirstMed</div>
        <div class="brand-sub" data-i18n="brandSub">Medical Complex</div>
      </div>
    </div>
    <nav class="nav-links">
      <a href="#services" data-i18n="navServices">Services</a>
      <a href="#why" data-i18n="navWhy">Why Us</a>
      <a href="#booking" data-i18n="navBooking">Book Now</a>
      <a href="#footer" data-i18n="navContact">Contact</a>
    </nav>
    <div class="nav-actions">
      <button class="lang-btn" id="langToggle">🌐 <span id="langLabel">العربية</span></button>
      <a href="#booking" class="btn-primary" data-i18n="navCta">Book Appointment</a>
    </div>
  </div>
</header>

<section class="hero">
  <div class="wrap hero-grid">
    <div>
      <div class="eyebrow reveal"><span class="dot"></span><span data-i18n="heroEyebrow">Trusted care, every visit</span></div>
      <h1 class="headline reveal" data-i18n-html="heroTitle">Your health,<br><span class="accent">handled first.</span></h1>
      <p class="hero-copy reveal" data-i18n="heroCopy">FirstMed Medical Complex brings general medicine, dentistry, laboratory, nutrition and psychology together — book a real appointment in under a minute.</p>
      <div class="hero-cta reveal">
        <a href="#booking" class="btn-hero" data-i18n="heroCta1">Book an Appointment</a>
        <a href="#services" class="btn-ghost" data-i18n="heroCta2">Explore Services →</a>
      </div>
      <div class="hero-stats reveal">
        <div><div class="stat-num">6</div><div class="stat-label" data-i18n="statDepts">Departments</div></div>
        <div><div class="stat-num">24/7</div><div class="stat-label" data-i18n="statUrgent">Urgent Care</div></div>
        <div><div class="stat-num">15k+</div><div class="stat-label" data-i18n="statPatients">Patients Served</div></div>
      </div>
    </div>
    <div class="hero-visual reveal">
      <div class="hero-card">
        <div class="logo-badge"><svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg"><path d="M50 15 L68 33 L50 51 L32 33 Z" fill="#3fd0dd"/><path d="M68 33 L86 15 L86 51 L68 69 Z" fill="#7fe3ec"/><path d="M32 33 L14 15 L14 51 L32 69 Z" fill="#0f545a"/><path d="M50 51 L68 69 L50 87 L32 69 Z" fill="#22b8c8"/><circle cx="50" cy="58" r="7" fill="#fff"/></svg></div>
        <h3 data-i18n="cardTitle">Today's Availability</h3>
        <p class="sub" data-i18n="cardSub">Pick a department to see open slots</p>
        <div class="mini-row"><div class="l"><span class="pip"></span><span data-i18n="deptGeneral">General Medicine</span></div><div class="r" data-i18n="slotsA">6 slots</div></div>
        <div class="mini-row"><div class="l"><span class="pip"></span><span data-i18n="deptDental">Dentistry</span></div><div class="r" data-i18n="slotsB">4 slots</div></div>
        <div class="mini-row"><div class="l"><span class="pip"></span><span data-i18n="deptLab">Laboratory</span></div><div class="r" data-i18n="slotsC">Walk-in</div></div>
        <div class="mini-row"><div class="l"><span class="pip"></span><span data-i18n="deptNutrition">Nutrition</span></div><div class="r" data-i18n="slotsD">3 slots</div></div>
      </div>
    </div>
  </div>
</section>
<svg class="wave" viewBox="0 0 1440 80" preserveAspectRatio="none"><path d="M0,40 C320,90 1120,-10 1440,40 L1440,80 L0,80 Z" fill="#f4fcfc"></path></svg>

<section id="services">
  <div class="wrap">
    <div class="section-head reveal">
      <span class="section-tag" data-i18n="servicesTag">What we offer</span>
      <h2 class="section-title" data-i18n="servicesTitle">Complete care, one address</h2>
      <p class="section-desc" data-i18n="servicesDesc">Six departments working together so you never have to shop around for care.</p>
    </div>
    <div class="services-grid" id="servicesGrid"></div>
  </div>
</section>

<section id="why" style="background:#fff;">
  <div class="wrap why-wrap">
    <div class="why-visual reveal">
      <div class="content">
        <div class="big-logo"><svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg"><path d="M50 15 L68 33 L50 51 L32 33 Z" fill="#3fd0dd"/><path d="M68 33 L86 15 L86 51 L68 69 Z" fill="#7fe3ec"/><path d="M32 33 L14 15 L14 51 L32 69 Z" fill="#0f545a"/><path d="M50 51 L68 69 L50 87 L32 69 Z" fill="#22b8c8"/><circle cx="50" cy="58" r="7" fill="#fff"/></svg></div>
        <h3 data-i18n="whyVisualTitle">Care that feels personal</h3>
        <p data-i18n="whyVisualCopy">Every department shares one patient record, so your doctor, dentist and nutritionist are always on the same page.</p>
        <div class="badge-row">
          <div class="badge" data-i18n="badge1">Licensed Physicians</div>
          <div class="badge" data-i18n="badge2">Modern Equipment</div>
          <div class="badge" data-i18n="badge3">Same-day Results</div>
        </div>
      </div>
    </div>
    <div class="reveal">
      <span class="section-tag" data-i18n="whyTag">Why FirstMed</span>
      <h2 class="section-title" style="margin-bottom:28px;" data-i18n="whyTitle">Built around your time</h2>
      <div class="why-list" id="whyList"></div>
    </div>
  </div>
</section>

<section id="booking">
  <div class="wrap">
    <div class="booking reveal">
      <div class="booking-inner booking-grid">
        <div>
          <h2 data-i18n="bookTitle">Book your appointment</h2>
          <p class="lead" data-i18n="bookLead">Fill in your details and our care team will confirm your slot by phone within the same day.</p>
          <div class="contact-line"><span class="ic"><svg viewBox="0 0 24 24"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.127.96.361 1.903.7 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0 1 22 16.92z"/></svg></span><span data-i18n="phoneLine">+962 6 000 0000</span></div>
          <div class="contact-line"><span class="ic"><svg viewBox="0 0 24 24"><path d="M4 4h16v16H4z" style="display:none"/><path d="M21 10c0 6-9 12-9 12s-9-6-9-12a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg></span><span data-i18n="addressLine">Amman, Jordan</span></div>
          <div class="contact-line"><span class="ic"><svg viewBox="0 0 24 24"><path d="M22 6L12 13 2 6"/><rect x="2" y="4" width="20" height="16" rx="2"/></svg></span><span data-i18n="emailLine">care@firstmed-clinic.com</span></div>
        </div>
        <form class="book-form" id="bookForm">
          <div class="form-row">
            <div class="field" id="wrapName"><label data-i18n="lblName">Full Name</label><input type="text" required id="fName" data-i18n-ph="phName" placeholder="Your name"><span class="field-error-msg" data-i18n="errRequired">This field is required</span></div>
            <div class="field" id="wrapPhone"><label data-i18n="lblPhone">Phone Number</label><input type="tel" required id="fPhone" data-i18n-ph="phPhone" placeholder="+962 7X XXX XXXX"><span class="field-error-msg" data-i18n="errRequired">This field is required</span></div>
          </div>
          <div class="form-row">
            <div class="field" id="wrapDept"><label data-i18n="lblDept">Department</label><select id="fDept"></select></div>
            <div class="field" id="wrapDate"><label data-i18n="lblDate">Preferred Date</label><input type="date" required id="fDate"><span class="field-error-msg" data-i18n="errRequired">This field is required</span></div>
          </div>
          <div class="field" style="margin-bottom:16px;">
            <label data-i18n="lblNotes">Notes (optional)</label>
            <textarea rows="3" id="fNotes" data-i18n-ph="phNotes" placeholder="Tell us briefly what you need"></textarea>
          </div>
          <button type="submit" class="submit-btn" data-i18n="submitBtn">Request Appointment</button>
          <div class="confirm-box" id="confirmBox"></div>
        </form>
      </div>
    </div>
  </div>
</section>

<footer id="footer">
  <div class="wrap">
    <div class="foot-top">
      <div class="foot-brand"><svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg"><path d="M50 15 L68 33 L50 51 L32 33 Z" fill="#3fd0dd"/><path d="M68 33 L86 15 L86 51 L68 69 Z" fill="#7fe3ec"/><path d="M32 33 L14 15 L14 51 L32 69 Z" fill="#0f545a"/><path d="M50 51 L68 69 L50 87 L32 69 Z" fill="#22b8c8"/><circle cx="50" cy="58" r="7" fill="#fff"/></svg><span data-i18n="brandName">FirstMed</span></div>
      <div class="foot-links">
        <a href="#services" data-i18n="navServices">Services</a>
        <a href="#why" data-i18n="navWhy">Why Us</a>
        <a href="#booking" data-i18n="navBooking">Book Now</a>
      </div>
    </div>
    <div class="foot-bottom">
      <span data-i18n="footRights">© 2026 FirstMed Medical Complex. All rights reserved.</span>
      <span data-i18n="footAddress">Amman, Jordan</span>
    </div>
  </div>
</footer>

<script>
const I18N = {
  en: {
    brandName:"FirstMed", brandSub:"Medical Complex",
    navServices:"Services", navWhy:"Why Us", navBooking:"Book Now", navContact:"Contact", navCta:"Book Appointment",
    heroEyebrow:"Trusted care, every visit",
    heroTitle:'Your health,<br><span class="accent">handled first.</span>',
    heroCopy:"FirstMed Medical Complex brings general medicine, dentistry, laboratory, nutrition and psychology together — book a real appointment in under a minute.",
    heroCta1:"Book an Appointment", heroCta2:"Explore Services →",
    statDepts:"Departments", statUrgent:"Urgent Care", statPatients:"Patients Served",
    cardTitle:"Today's Availability", cardSub:"Pick a department to see open slots",
    deptGeneral:"General Medicine", deptDental:"Dentistry", deptLab:"Laboratory", deptNutrition:"Nutrition",
    slotsA:"6 slots", slotsB:"4 slots", slotsC:"Walk-in", slotsD:"3 slots",
    servicesTag:"What we offer", servicesTitle:"Complete care, one address",
    servicesDesc:"Six departments working together so you never have to shop around for care.",
    whyTag:"Why FirstMed", whyTitle:"Built around your time",
    whyVisualTitle:"Care that feels personal",
    whyVisualCopy:"Every department shares one patient record, so your doctor, dentist and nutritionist are always on the same page.",
    badge1:"Licensed Physicians", badge2:"Modern Equipment", badge3:"Same-day Results",
    bookTitle:"Book your appointment", bookLead:"Fill in your details and our care team will confirm your slot by phone within the same day.",
    phoneLine:"065667766", addressLine:"Amman, Jordan", emailLine:"care@firstmed-clinic.com",
    lblName:"Full Name", phName:"Your name",
    lblPhone:"Phone Number", phPhone:"+962 7X XXX XXXX",
    lblDept:"Department", lblDate:"Preferred Date",
    lblNotes:"Notes (optional)", phNotes:"Tell us briefly what you need",
    submitBtn:"Request Appointment",
    footRights:"© 2026 FirstMed Medical Complex. All rights reserved.", footAddress:"Amman, Jordan",
    confirmMsg:"Thank you! Your appointment request has been received — our team will call you shortly to confirm.",
    errRequired:"This field is required",
    errSummary:"Please fill in the highlighted fields before booking your appointment.",
    services:[
      {icon:"stethoscope",title:"General Medicine",items:["Urgent Care","I.V. Fluids","Minor Surgeries","Home Care Visits"]},
      {icon:"tooth",title:"Dentistry",items:["Dental Implants","Root Canal Treatment","Dental Crowns & Bridges","Pediatric Dentistry","Dental Emergency","Orthodontics"]},
      {icon:"flask",title:"Laboratory",items:["Medical Tests","Medical Screening"]},
      {icon:"home",title:"Family Medicine",items:["Treatment & Follow up of Chronic Diseases"]},
      {icon:"apple",title:"Nutrition",items:["Dietary Plans","Weight Loss Plans","Weight Gain Plans","Chronic Diseases Nutrition"]},
      {icon:"brain",title:"Psychology",items:["Consultations"]}
    ],
    why:[
      {n:"01",h:"Same-day confirmation",p:"Submit your request and our team calls to confirm your slot the same day."},
      {n:"02",h:"One record, every department",p:"Your history follows you from general medicine to dentistry to nutrition."},
      {n:"03",h:"Multilingual front desk",p:"Our staff greet every patient in the language they're most comfortable in."}
    ]
  },
  ar: {
    brandName:"فيرست ميد", brandSub:"مجمع طبي",
    navServices:"خدماتنا", navWhy:"لماذا نحن", navBooking:"احجز الآن", navContact:"تواصل معنا", navCta:"احجز موعدك",
    heroEyebrow:"رعاية موثوقة في كل زيارة",
    heroTitle:'صحتك<br><span class="accent">أولويتنا الأولى.</span>',
    heroCopy:"يجمع مجمع فيرست ميد الطبي بين الطب العام وطب الأسنان والمختبر والتغذية وعلم النفس تحت سقف واحد — احجز موعدك الحقيقي في أقل من دقيقة.",
    heroCta1:"احجز موعدًا", heroCta2:"استكشف خدماتنا ←",
    statDepts:"أقسام طبية", statUrgent:"رعاية طارئة", statPatients:"مريض تمت خدمتهم",
    cardTitle:"مواعيد اليوم المتاحة", cardSub:"اختر القسم لمعرفة المواعيد المتاحة",
    deptGeneral:"الطب العام", deptDental:"طب الأسنان", deptLab:"المختبر", deptNutrition:"التغذية",
    slotsA:"6 مواعيد", slotsB:"4 مواعيد", slotsC:"بدون موعد مسبق", slotsD:"3 مواعيد",
    servicesTag:"خدماتنا", servicesTitle:"رعاية متكاملة تحت سقف واحد",
    servicesDesc:"ستة أقسام تعمل معًا حتى لا تضطر للبحث عن رعايتك الصحية في أكثر من مكان.",
    whyTag:"لماذا فيرست ميد", whyTitle:"مبني حول وقتك",
    whyVisualTitle:"رعاية تشعر أنها شخصية",
    whyVisualCopy:"يشترك جميع الأقسام في سجل مريض واحد، فطبيبك وطبيب أسنانك وأخصائي التغذية دائمًا على اطلاع كامل.",
    badge1:"أطباء مرخصون", badge2:"أجهزة حديثة", badge3:"نتائج في نفس اليوم",
    bookTitle:"احجز موعدك", bookLead:"املأ بياناتك وسيتصل بك فريقنا لتأكيد موعدك في نفس اليوم.",
    phoneLine:"065667766", addressLine:"عمّان، الأردن", emailLine:"care@firstmed-clinic.com",
    lblName:"الاسم الكامل", phName:"اسمك",
    lblPhone:"رقم الهاتف", phPhone:"+962 7X XXX XXXX",
    lblDept:"القسم", lblDate:"التاريخ المفضل",
    lblNotes:"ملاحظات (اختياري)", phNotes:"أخبرنا باختصار عن احتياجك",
    submitBtn:"اطلب موعدًا",
    footRights:"© 2026 مجمع فيرست ميد الطبي. جميع الحقوق محفوظة.", footAddress:"عمّان، الأردن",
    confirmMsg:"شكرًا لك! تم استلام طلب حجز موعدك — سيتصل بك فريقنا قريبًا للتأكيد.",
    errRequired:"هذا الحقل مطلوب",
    errSummary:"يرجى تعبئة الحقول المظللة قبل حجز موعدك.",
    services:[
      {icon:"stethoscope",title:"الطب العام",items:["الرعاية الطارئة","محاليل وريدية","عمليات جراحية بسيطة","زيارات منزلية"]},
      {icon:"tooth",title:"طب الأسنان",items:["زراعة الأسنان","علاج عصب الأسنان","تيجان وجسور الأسنان","طب أسنان الأطفال","طوارئ الأسنان","تقويم الأسنان"]},
      {icon:"flask",title:"المختبر",items:["الفحوصات الطبية","الفحص الطبي الشامل"]},
      {icon:"home",title:"طب الأسرة",items:["متابعة وعلاج الأمراض المزمنة"]},
      {icon:"apple",title:"التغذية",items:["خطط غذائية","خطط لإنقاص الوزن","خطط لزيادة الوزن","تغذية الأمراض المزمنة"]},
      {icon:"brain",title:"علم النفس",items:["استشارات نفسية"]}
    ],
    why:[
      {n:"01",h:"تأكيد في نفس اليوم",p:"أرسل طلبك وسيتصل بك فريقنا لتأكيد موعدك في نفس اليوم."},
      {n:"02",h:"سجل واحد لكل الأقسام",p:"يرافقك سجلك الطبي من الطب العام إلى طب الأسنان إلى التغذية."},
      {n:"03",h:"استقبال متعدد اللغات",p:"يستقبل فريقنا كل مريض باللغة التي يشعر بالراحة فيها."}
    ]
  }
};

const ICONS = {
  stethoscope:'<path d="M4.8 2.3A.3.3 0 1 0 5 3a.3.3 0 0 0-.2-.7"/><path d="M8 2v2.5a4 4 0 0 0 8 0V2"/><path d="M8 15a6 6 0 0 0 12 0v-3"/><path d="M16 15v3a2 2 0 0 1-4 0"/><circle cx="20" cy="10" r="2"/>',
  tooth:'<path d="M8 5a3 3 0 0 0-3 3c0 1 .3 2 .5 3 .3 1.3.5 3.2.5 5 0 2 .7 4 2 4 1 0 1.5-1 2-3 .3-1.5.7-2 2-2s1.7.5 2 2c.5 2 1 3 2 3 1.3 0 2-2 2-4 0-1.8.2-3.7.5-5 .2-1 .5-2 .5-3a3 3 0 0 0-3-3c-1 0-1.7.4-2.5 1-.5.4-1 .6-1.5.6s-1-.2-1.5-.6C9.7 5.4 9 5 8 5Z"/>',
  flask:'<path d="M10 2v6.3a2 2 0 0 1-.3 1L4.5 18a2 2 0 0 0 1.7 3h11.6a2 2 0 0 0 1.7-3l-5.2-8.7a2 2 0 0 1-.3-1V2"/><path d="M8.5 2h7"/><path d="M7 15h10"/>',
  home:'<path d="M3 10.5 12 3l9 7.5"/><path d="M5 9.5V21h14V9.5"/><path d="M9 21v-6h6v6"/>',
  apple:'<path d="M12 8c-2.5-2.5-6-2-7 1-1.3 3.9 1 10 4 12 1.2.8 2 .5 3 .5s1.8.3 3-.5c2.4-1.6 4.1-5.5 4-8.8-.1-2.7-2-4.5-4.3-4.4-1 .1-1.8.6-2.7 1.2Z"/><path d="M11 8c0-2 1-3.3 3-4"/>',
  brain:'<path d="M9 4a3 3 0 0 0-3 3v.3A3 3 0 0 0 4 10a3 3 0 0 0 1 5.6A3 3 0 0 0 8 19a3 3 0 0 0 3-2.7"/><path d="M15 4a3 3 0 0 1 3 3v.3A3 3 0 0 1 20 10a3 3 0 0 1-1 5.6A3 3 0 0 1 16 19a3 3 0 0 1-3-2.7"/><path d="M9 4c0 8 0 12 3 15"/><path d="M15 4c0 8 0 12-3 15"/>'
};

let currentLang = "en";

function renderServices(lang){
  const grid = document.getElementById("servicesGrid");
  grid.innerHTML = "";
  I18N[lang].services.forEach(s=>{
    const card = document.createElement("div");
    card.className = "service-card reveal in";
    card.innerHTML = `
      <div class="service-icon"><svg viewBox="0 0 24 24" stroke-linecap="round" stroke-linejoin="round">${ICONS[s.icon]}</svg></div>
      <h3>${s.title}</h3>
      <ul>${s.items.map(i=>`<li>${i}</li>`).join("")}</ul>
    `;
    grid.appendChild(card);
  });
}

function renderWhy(lang){
  const list = document.getElementById("whyList");
  list.innerHTML = "";
  I18N[lang].why.forEach(w=>{
    const item = document.createElement("div");
    item.className = "why-item";
    item.innerHTML = `<div class="why-num">${w.n}</div><div><h4>${w.h}</h4><p>${w.p}</p></div>`;
    list.appendChild(item);
  });
}

function renderDeptOptions(lang){
  const sel = document.getElementById("fDept");
  sel.innerHTML = "";
  I18N[lang].services.forEach(s=>{
    const opt = document.createElement("option");
    opt.value = s.title;
    opt.textContent = s.title;
    sel.appendChild(opt);
  });
}

function applyLang(lang){
  currentLang = lang;
  const dict = I18N[lang];
  document.documentElement.lang = lang === "ar" ? "ar" : "en";
  document.documentElement.dir = lang === "ar" ? "rtl" : "ltr";
  document.getElementById("langLabel").textContent = lang === "ar" ? "English" : "العربية";

  document.querySelectorAll("[data-i18n]").forEach(el=>{
    const key = el.getAttribute("data-i18n");
    if(dict[key] !== undefined) el.textContent = dict[key];
  });
  document.querySelectorAll("[data-i18n-html]").forEach(el=>{
    const key = el.getAttribute("data-i18n-html");
    if(dict[key] !== undefined) el.innerHTML = dict[key];
  });
  document.querySelectorAll("[data-i18n-ph]").forEach(el=>{
    const key = el.getAttribute("data-i18n-ph");
    if(dict[key] !== undefined) el.setAttribute("placeholder", dict[key]);
  });

  renderServices(lang);
  renderWhy(lang);
  renderDeptOptions(lang);
  document.getElementById("confirmBox").classList.remove("show","error");
  document.querySelectorAll(".field.invalid").forEach(f=>f.classList.remove("invalid"));
}

document.getElementById("langToggle").addEventListener("click", ()=>{
  applyLang(currentLang === "en" ? "ar" : "en");
});

const REQUIRED_FIELDS = [
  {input:"fName", wrap:"wrapName"},
  {input:"fPhone", wrap:"wrapPhone"},
  {input:"fDate", wrap:"wrapDate"}
];

function clearFieldError(wrapId){
  document.getElementById(wrapId).classList.remove("invalid");
}

REQUIRED_FIELDS.forEach(f=>{
  document.getElementById(f.input).addEventListener("input", ()=> clearFieldError(f.wrap));
});

document.getElementById("bookForm").addEventListener("submit", (e)=>{
  e.preventDefault();
  const form = document.getElementById("bookForm");
  const box = document.getElementById("confirmBox");
  let firstInvalid = null;
  let hasError = false;

  REQUIRED_FIELDS.forEach(f=>{
    const input = document.getElementById(f.input);
    const wrap = document.getElementById(f.wrap);
    wrap.classList.remove("invalid");
    // force reflow so the shake animation can replay on repeated attempts
    void wrap.offsetWidth;
    if(!input.value || !input.value.trim()){
      wrap.classList.add("invalid");
      hasError = true;
      if(!firstInvalid) firstInvalid = input;
    }
  });

  if(hasError){
    box.textContent = I18N[currentLang].errSummary;
    box.classList.remove("show");
    void box.offsetWidth;
    box.classList.add("show","error");

    form.classList.remove("shake");
    void form.offsetWidth;
    form.classList.add("shake");
    if(navigator.vibrate) navigator.vibrate([60,40,60]);
    if(firstInvalid) firstInvalid.focus();
    return;
  }

  box.classList.remove("error");
  box.textContent = I18N[currentLang].confirmMsg;
  box.classList.add("show");
  form.reset();
  renderDeptOptions(currentLang);
});

// init — English first, always
applyLang("en");

// scroll reveal
const io = new IntersectionObserver((entries)=>{
  entries.forEach(en=>{ if(en.isIntersecting) en.target.classList.add("in"); });
},{threshold:.15});
document.querySelectorAll(".reveal").forEach(el=>io.observe(el));
</script>
</body>
</html>
