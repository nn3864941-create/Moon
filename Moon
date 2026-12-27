<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Moon World | عالم القمر</title>
  <style>
    :root {
      --bg-black: #05070e;
      --bg-navy: #0b132b;
      --bg-navy-light: #152246;
      --silver: #e5e9f2;
      --silver-muted: #a8b3c7;
      --silver-line: rgba(229, 233, 242, 0.18);
      --accent-glow: rgba(196, 214, 255, 0.25);
      --card-bg: rgba(14, 23, 51, 0.85);
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      min-height: 100vh;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Tahoma, Arial, sans-serif;
      color: var(--silver);
      background:
        radial-gradient(circle at 50% 12%, rgba(168, 192, 255, 0.14), transparent 45%),
        linear-gradient(180deg, var(--bg-black) 0%, var(--bg-navy) 55%, var(--bg-black) 100%);
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: space-between;
      padding: 24px 16px 18px;
      position: relative;
      overflow-x: hidden;
    }

    body::before {
      content: "";
      position: fixed;
      inset: 0;
      pointer-events: none;
      background-image:
        radial-gradient(1.5px 1.5px at 14% 20%, rgba(255, 255, 255, 0.7), transparent),
        radial-gradient(1px 1px at 82% 16%, rgba(255, 255, 255, 0.55), transparent),
        radial-gradient(1.5px 1.5px at 68% 42%, rgba(255, 255, 255, 0.45), transparent),
        radial-gradient(1px 1px at 26% 68%, rgba(255, 255, 255, 0.5), transparent),
        radial-gradient(1.2px 1.2px at 88% 76%, rgba(255, 255, 255, 0.4), transparent),
        radial-gradient(1px 1px at 42% 88%, rgba(255, 255, 255, 0.45), transparent);
      z-index: 0;
    }

    .app-shell {
      width: 100%;
      max-width: 440px;
      position: relative;
      z-index: 1;
      flex: 1;
      display: flex;
      flex-direction: column;
    }

    .screen {
      display: none;
      background: var(--card-bg);
      border: 1px solid var(--silver-line);
      border-radius: 24px;
      padding: 28px 22px;
      box-shadow: 0 20px 50px rgba(0, 0, 0, 0.65), inset 0 0 30px var(--accent-glow);
      backdrop-filter: blur(10px);
      animation: fadeIn 0.28s ease;
    }

    .screen.active {
      display: block;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(8px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .header-tag {
      display: inline-block;
      font-size: 12px;
      color: var(--silver-muted);
      border: 1px solid var(--silver-line);
      border-radius: 999px;
      padding: 4px 12px;
      margin-bottom: 14px;
      background: rgba(255, 255, 255, 0.04);
    }

    h1 {
      font-size: 28px;
      font-weight: 700;
      letter-spacing: 0.3px;
      color: #ffffff;
      margin-bottom: 6px;
    }

    .subtitle {
      font-size: 14px;
      color: var(--silver-muted);
      margin-bottom: 22px;
      line-height: 1.6;
    }

    .hero-moon {
      width: 170px;
      height: 170px;
      margin: 8px auto 26px;
      display: flex;
      align-items: center;
      justify-content: center;
      filter: drop-shadow(0 0 24px rgba(215, 228, 255, 0.35));
    }

    .actions {
      display: flex;
      flex-direction: column;
      gap: 12px;
    }

    button {
      width: 100%;
      border: 1px solid var(--silver-line);
      border-radius: 14px;
      padding: 14px 18px;
      font-size: 15px;
      font-weight: 600;
      cursor: pointer;
      transition: transform 0.15s ease, background 0.2s ease, border-color 0.2s ease;
      font-family: inherit;
    }

    button:active {
      transform: scale(0.98);
    }

    .btn-primary {
      background: linear-gradient(135deg, #dce4f5, #9fb2d8);
      color: #070b17;
      border-color: transparent;
    }

    .btn-primary:hover {
      background: linear-gradient(135deg, #eef3fc, #b4c5e6);
    }

    .btn-secondary {
      background: rgba(21, 34, 70, 0.85);
      color: var(--silver);
    }

    .btn-secondary:hover {
      background: rgba(31, 50, 102, 0.95);
      border-color: rgba(229, 233, 242, 0.4);
    }

    .phases-list {
      display: grid;
      grid-template-columns: 1fr;
      gap: 10px;
      margin-bottom: 18px;
    }

    .phase-item {
      display: flex;
      align-items: center;
      justify-content: space-between;
      text-align: right;
      background: rgba(11, 19, 43, 0.9);
      border: 1px solid var(--silver-line);
      border-radius: 14px;
      padding: 13px 16px;
      color: var(--silver);
    }

    .phase-item:hover {
      border-color: rgba(229, 233, 242, 0.45);
      background: rgba(21, 34, 70, 0.95);
    }

    .phase-title-wrap {
      display: flex;
      align-items: center;
      gap: 12px;
    }

    .phase-name {
      font-size: 15px;
      font-weight: 600;
      color: #ffffff;
    }

    .phase-hint {
      font-size: 12px;
      color: var(--silver-muted);
    }

    .phase-arrow {
      font-size: 16px;
      color: var(--silver-muted);
    }

    .detail-art {
      width: 150px;
      height: 150px;
      margin: 0 auto 18px;
      display: flex;
      align-items: center;
      justify-content: center;
      filter: drop-shadow(0 0 18px rgba(210, 224, 255, 0.25));
    }

    .detail-title {
      font-size: 23px;
      font-weight: 700;
      color: #ffffff;
      text-align: center;
      margin-bottom: 10px;
    }

    .detail-desc {
      font-size: 14.5px;
      line-height: 1.8;
      color: var(--silver);
      text-align: center;
      background: rgba(5, 7, 14, 0.55);
      border: 1px solid var(--silver-line);
      border-radius: 16px;
      padding: 16px;
      margin-bottom: 18px;
    }

    .info-box {
      background: rgba(5, 7, 14, 0.55);
      border: 1px solid var(--silver-line);
      border-radius: 16px;
      padding: 16px;
      margin-bottom: 18px;
      font-size: 14px;
      line-height: 1.8;
      color: var(--silver);
    }

    .footer-credit {
      margin-top: 20px;
      text-align: center;
      font-size: 13px;
      color: var(--silver-muted);
      letter-spacing: 0.4px;
      position: relative;
      z-index: 1;
    }
  </style>
</head>
<body>
  <main class="app-shell">
    <!-- الصفحة الأولى: الرئيسية -->
    <section id="screen-home" class="screen active" aria-label="الصفحة الرئيسية">
      <span class="header-tag">Screen1 • الرئيسية</span>
      <h1>Moon World | عالم القمر 🌙</h1>
      <p class="subtitle">استكشف مراحل القمر وأنواعه في رحلة ليلية هادئة.</p>

      <div class="hero-moon" aria-hidden="true">
        <svg viewBox="0 0 160 160" width="160" height="160">
          <defs>
            <radialGradient id="moonGrad" cx="35%" cy="32%" r="65%">
              <stop offset="0%" stop-color="#ffffff" />
              <stop offset="55%" stop-color="#d8e1f2" />
              <stop offset="100%" stop-color="#7c8db0" />
            </radialGradient>
          </defs>
          <circle cx="80" cy="80" r="56" fill="url(#moonGrad)" />
          <circle cx="58" cy="60" r="10" fill="rgba(75,90,122,0.22)" />
          <circle cx="102" cy="52" r="6" fill="rgba(75,90,122,0.18)" />
          <circle cx="96" cy="98" r="13" fill="rgba(75,90,122,0.2)" />
          <circle cx="66" cy="106" r="5" fill="rgba(75,90,122,0.15)" />
        </svg>
      </div>

      <div class="actions">
        <button class="btn-primary" type="button" onclick="openScreen('screen-phases')">
          مراحل وأنواع القمر
        </button>
        <button class="btn-secondary" type="button" onclick="openScreen('screen-info')">
          معلومات
        </button>
      </div>
    </section>

    <!-- الصفحة الثانية: قائمة بأنواع القمر ومراحله + معلومات التطبيق -->
    <section id="screen-phases" class="screen" aria-label="مراحل وأنواع القمر">
      <span class="header-tag">Screen2 • المراحل والأنواع</span>
      <h1>أنواع ومراحل القمر</h1>
      <p class="subtitle">اختر مرحلة لعرض صورتها ومعلومات مختصرة عنها.</p>

      <div id="phases-list" class="phases-list"></div>

      <div class="actions">
        <button class="btn-secondary" type="button" onclick="openScreen('screen-home')">
          العودة إلى الرئيسية
        </button>
      </div>
    </section>

    <!-- شاشة المعلومات -->
    <section id="screen-info" class="screen" aria-label="معلومات التطبيق">
      <span class="header-tag">معلومات</span>
      <h1>عن التطبيق</h1>
      <div class="info-box">
        تطبيق تعريفي بسيط يقدّم نظرة سريعة على أبرز مراحل القمر وأنواعه بواجهة ليلية ثلاثية المراحل.
      </div>
      <div class="actions">
        <button class="btn-primary" type="button" onclick="openScreen('screen-phases')">
          استعراض المراحل
        </button>
        <button class="btn-secondary" type="button" onclick="openScreen('screen-home')">
          العودة إلى الرئيسية
        </button>
      </div>
    </section>

    <!-- الصفحة الثالثة: تفاصيل المرحلة المختارة -->
    <section id="screen-detail" class="screen" aria-label="تفاصيل المرحلة">
      <span class="header-tag">Screen3 • التفاصيل</span>
      <div id="detail-art" class="detail-art"></div>
      <h2 id="detail-title" class="detail-title"></h2>
      <p id="detail-desc" class="detail-desc"></p>

      <div class="actions">
        <button class="btn-primary" type="button" onclick="openScreen('screen-phases')">
          العودة إلى القائمة
        </button>
        <button class="btn-secondary" type="button" onclick="openScreen('screen-home')">
          العودة إلى الرئيسية
        </button>
      </div>
    </section>
  </main>

  <footer class="footer-credit">ليان عبيد الشمري 3/3</footer>

  <script>
    const moonPhases = [
      {
        id: "new-moon",
        name: "المحاق",
        hint: "بداية الدورة الشهرية",
        desc: "يكون القمر واقعًا بين الأرض والشمس فلا يُرى وجهه المضيء من الأرض، معلنًا بداية الشهر القمري.",
        fillPercent: 0,
        tint: "#cbd5e1"
      },
      {
        id: "crescent",
        name: "الهلال",
        hint: "قوس فضي رفيع",
        desc: "يظهر شريط مضيء رفيع على حافة القمر بعد غروب الشمس بوقت قصير مع ازدياد إضاءته تدريجيًا.",
        fillPercent: 25,
        tint: "#e2e8f0"
      },
      {
        id: "first-quarter",
        name: "التربيع الأول",
        hint: "نصف القمر مضاء",
        desc: "تظهر نصف مساحة القمر مضاءة بوضوح، ويكون في منتصف المسافة بين المحاق والبدر.",
        fillPercent: 50,
        tint: "#e5e9f2"
      },
      {
        id: "full-moon",
        name: "البدر",
        hint: "اكتمال القمر",
        desc: "يكتمل وجه القمر المواجه للأرض في منتصف الشهر القمري ويبدو قرصًا فضيًا لامعًا طوال الليل.",
        fillPercent: 100,
        tint: "#f8fafc"
      },
      {
        id: "blood-moon",
        name: "القمر الدموي",
        hint: "خسوف كلي للقمر",
        desc: "ظاهرة تحدث أثناء الخسوف الكلي للقمر عندما ينعكس ضوء الشمس عبر غلاف الأرض الجوي فيكتسب لونًا نحاسيًا مائلًا للحمرة.",
        fillPercent: 100,
        tint: "#e07a5f"
      },
      {
        id: "blue-moon",
        name: "القمر الأزرق",
        hint: "بدر ثانٍ في الشهر",
        desc: "تسمية تُطلق على البدر الثاني الذي يظهر خلال الشهر الميلادي نفسه، ولا تعني بالضرورة تغير لونه إلى الأزرق.",
        fillPercent: 100,
        tint: "#93c5fd"
      }
    ];

    function renderPhaseSvg(phase, size) {
      const id = "clip-" + phase.id + "-" + size;
      let innerShape = "";

      if (phase.fillPercent === 0) {
        innerShape = <circle cx="50" cy="50" r="42" fill="#111936" stroke="#94a3b8" stroke-width="2" stroke-dasharray="4 4" />;
      } else if (phase.fillPercent === 25) {
        innerShape = 
          <circle cx="50" cy="50" r="42" fill="#111936" stroke="#94a3b8" stroke-width="1.5" />
          <path d="M50 8 A42 42 0 0 1 50 92 A28 42 0 0 0 50 8 Z" fill="${phase.tint}" />
        ;
      } else if (phase.fillPercent === 50) {
        innerShape = 
          <circle cx="50" cy="50" r="42" fill="#111936" stroke="#94a3b8" stroke-width="1.5" />
          <path d="M50 8 A42 42 0 0 1 50 92 Z" fill="${phase.tint}" />
        ;
      } else {
        innerShape = 
          <circle cx="50" cy="50" r="42" fill="${phase.tint}" />
          <circle cx="34" cy="36" r="8" fill="rgba(15, 23, 42, 0.16)" />
          <circle cx="66" cy="32" r="5" fill="rgba(15, 23, 42, 0.14)" />
          <circle cx="62" cy="64" r="10" fill="rgba(15, 23, 42, 0.16)" />
        ;
      }

      return 
        <svg viewBox="0 0 100 100" width="${size}" height="${size}" aria-hidden="true">
          <defs>
            <clipPath id="${id}">
              <circle cx="50" cy="50" r="42" />
            </clipPath>
          </defs>
          <g clip-path="url(#${id})">${innerShape}</g>
        </svg>
      ;
    }

    function openScreen(screenId) {
      document.querySelectorAll(".screen").forEach((el) => {
        el.classList.remove("active");
      });
      const target = document.getElementById(screenId);
      if (target) target.classList.add("active");
    }

    function openPhaseDetail(index) {
      const phase = moonPhases[index];
      if (!phase) return;
      document.getElementById("detail-art").innerHTML = renderPhaseSvg(phase, 140);
      document.getElementById("detail-title").textContent = phase.name;
      document.getElementById("detail-desc").textContent = phase.desc;
      openScreen("screen-detail");
    }

    function initPhasesList() {
      const container = document.getElementById("phases-list");
      container.innerHTML = moonPhases
        .map(
          (phase, idx) => 
            <button class="phase-item" type="button" onclick="openPhaseDetail(${idx})">
              <span class="phase-title-wrap">
                ${renderPhaseSvg(phase, 36)}
                <span>
                  <span class="phase-name">${phase.name}</span><br />
                  <span class="phase-hint">${phase.hint}</span>
                </span>
              </span>
              <span class="phase-arrow">←</span>
            </button>
          
        )
        .join("");
    }

    initPhasesList();
  </script>
</body>
</html>
