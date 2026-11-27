
<?php
session_start();

if (!isset($_SESSION['user_id'])) {
    header('Location: register.html');
    exit;
}
?>
<!DOCTYPE html>
<html lang="ar" dir="rtl">

<head>
    <meta charset="UTF-8">

    <meta
        name="viewport"
        content="width=device-width, initial-scale=1.0, viewport-fit=cover"
    >

    <title>اختيار الشعيرة - رفيق المناسك</title>

    <style>
        /* ==============================
           الإعدادات العامة
        ============================== */

        * {
            box-sizing: border-box;
        }

        html {
            width: 100%;
            min-height: 100%;
            overflow-x: hidden;
        }

        body {
            margin: 0;
            padding: 0;
            width: 100%;
            min-height: 100vh;
            min-height: 100dvh;
            overflow-x: hidden;

            font-family: Tahoma, Arial, sans-serif;
            background-color: #faf5ea;
        }

        /* ==============================
           خلفية الصفحة المستقلة
        ============================== */

        .page {
            position: relative;
            isolation: isolate;

            width: 100%;
            min-height: 100vh;
            min-height: 100dvh;

            padding:
                max(55px, env(safe-area-inset-top))
                20px
                max(95px, env(safe-area-inset-bottom));

            display: flex;
            justify-content: center;
            align-items: flex-start;
        }

        .page::before {
            content: "";

            position: absolute;
            inset: 0;
            z-index: -1;

            background-image: url("choose-bg.png");
            background-color: #faf5ea;
            background-repeat: no-repeat;
            background-position: center;
            background-size: 100% 100%;

            pointer-events: none;
        }

        /* ==============================
           محتوى الصفحة
        ============================== */

        .page-content {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* ==============================
           عنوان اختيار الشعيرة
        ============================== */

        .page-title {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;

            gap: 12px;
            margin: 10px 0 50px;
        }

        .page-title h1 {
            margin: 0;

            color: #075f50;
            font-size: clamp(28px, 4vw, 49px);
            font-weight: bold;
            text-align: center;

            text-shadow: 0 2px 4px rgba(255,255,255,.9);
        }

        /* ==============================
           ترتيب البطاقات
        ============================== */

        .rituals {
            display: grid;

            grid-template-columns:
                repeat(2, minmax(0, 1fr));

            gap: 28px;
            align-items: start;
        }

        /* ==============================
           بطاقة الشعيرة
        ============================== */

        .ritual-card {
            min-width: 0;

            border-radius: 25px;
            overflow: hidden;

            background: rgba(255, 252, 246, .95);

            border: 2px solid #e7d6b6;

            box-shadow:
                0 8px 22px rgba(61, 46, 24, .13);

            transition:
                transform .2s ease,
                box-shadow .2s ease;
        }

        .ritual-card:hover {
            transform: translateY(-3px);

            box-shadow:
                0 12px 28px rgba(61, 46, 24, .17);
        }

        /* ==============================
           صورة البطاقة
        ============================== */

        .card-image-button {
            display: block;

            width: 100%;
            margin: 0;
            padding: 0;

            border: none;
            background: transparent;

            cursor: pointer;
        }

        .card-image {
            display: block;

            width: 100%;
            height: auto;

            object-fit: contain;
        }

        /* ==============================
           اسم الشعيرة والصوت
        ============================== */

        .card-footer {
            display: flex;
            align-items: center;
            justify-content: center;

            gap: 16px;

            padding: 10px 14px 18px;

            background: rgba(255, 249, 237, .95);
        }

        .ritual-name {
            border: none;
            padding: 5px 12px;

            background: transparent;

            color: #075f50;

            font-family: inherit;
            font-size: clamp(26px, 3vw, 36px);
            font-weight: bold;

            cursor: pointer;
        }

        /* ==============================
           زر الصوت
        ============================== */

        .sound-button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;

            width: 49px;
            height: 49px;

            padding: 0;

            border: 2px solid #d3ad60;
            border-radius: 50%;

            background: rgba(255, 255, 255, .97);

            font-size: 22px;

            cursor: pointer;

            box-shadow:
                0 3px 10px rgba(0, 0, 0, .12);
        }

        .sound-button:hover {
            background: #eaf5ee;
        }

        .sound-button:active {
            transform: scale(.95);
        }

        button:focus-visible {
            outline: 3px solid #075f50;
            outline-offset: 3px;
        }

        /* ==============================
           الآيباد بالوضع العمودي
        ============================== */

        @media
        (max-width: 900px)
        and
        (orientation: portrait) {

            .rituals {
                grid-template-columns: 1fr;

                max-width: 570px;
                margin: 0 auto;
            }

            .page-title {
                margin-bottom: 30px;
            }
        }

        /* ==============================
           الآيفون والجوال
        ============================== */

        @media (max-width: 700px) {

            .page {
                padding:
                    max(90px, env(safe-area-inset-top))
                    15px
                    max(100px, env(safe-area-inset-bottom));
            }

            .page-content {
                max-width: 440px;
            }

            .page-title {
                gap: 9px;
                margin: 0 0 27px;
            }

            .page-title h1 {
                font-size: clamp(25px, 7vw, 35px);
            }

            .rituals {
                grid-template-columns: 1fr;
                gap: 24px;
            }

            .ritual-card {
                border-radius: 22px;
            }

            .card-footer {
                gap: 12px;
                padding: 8px 12px 14px;
            }

            .ritual-name {
                font-size: 28px;
            }

            .sound-button {
                width: 43px;
                height: 43px;
                font-size: 19px;
            }
        }

        /* ==============================
           الجوال بالعرض
        ============================== */

        @media
        (max-height: 600px)
        and
        (orientation: landscape) {

            .page {
                padding-top: 30px;
                padding-bottom: 50px;
            }

            .page-title {
                margin-bottom: 20px;
            }

            .rituals {
                grid-template-columns:
                    repeat(2, minmax(0, 1fr));
                max-width: 1050px;
            }
        }

        /* ==============================
           الشاشات الكبيرة
        ============================== */

        @media (min-width: 1400px) {

            .page-content {
                max-width: 1300px;
            }

            .page-title {
                margin-bottom: 60px;
            }

            .rituals {
                gap: 40px;
            }
        }

        /* تقليل الحركة عند طلب المستخدم */
        @media (prefers-reduced-motion: reduce) {

            .ritual-card,
            .sound-button {
                transition: none;
            }
        }


        /* Accessibility controls */
        .access-bar { display:flex; align-items:center; justify-content:space-between; gap:12px; flex-wrap:wrap; margin-bottom:20px; }
        .access-options { display:flex; gap:6px; flex-wrap:wrap; }
        .access-menu { position:relative; }
        .access-pill, .home-back { display:inline-flex; align-items:center; justify-content:center; gap:7px; padding:9px 12px; border:1px solid #c4af89; border-radius:40px; background:rgba(255,255,255,.8); color:#59472e; font: bold 14px Tahoma,Arial,sans-serif; cursor:pointer; text-decoration:none; }
        .access-pill { list-style:none; }
        .access-pill::-webkit-details-marker { display:none; }
        .access-list { position:absolute; inset-inline-end:0; top:calc(100% + 5px); z-index:10; min-width:105px; padding:6px; border:1px solid #cebc99; border-radius:18px; background:#fff9ed; box-shadow:0 4px 14px #0002; }
        .access-list button { display:block; width:100%; border:0; border-radius:25px; background:transparent; color:#59472e; font: bold 16px Tahoma,Arial,sans-serif; padding:10px; cursor:pointer; }
        .access-list button[aria-pressed="true"] { background:#94743f; color:white; }
        .page-title h1 { font-size:calc(clamp(28px, 4vw, 49px) * var(--app-font-scale,1)); overflow-wrap:anywhere; min-width:0; }
        .ritual-name { font-size:calc(clamp(26px, 3vw, 36px) * var(--app-font-scale,1)); overflow-wrap:anywhere; min-width:0; }
        .card-footer { flex-wrap:wrap; }
        @media(max-width:700px) {
            .page-title h1 { font-size:calc(clamp(25px, 7vw, 35px) * var(--app-font-scale,1)); }
            .ritual-name { font-size:calc(28px * var(--app-font-scale,1)); }
        }
        @media(max-height:600px) and (orientation:landscape) {
            .page-content { max-width:1050px; }
        }

    </style>
</head>

<body>

<main class="page">

    <div class="page-content">

        <nav class="access-bar" aria-label="Accessibility">
            <a class="home-back" href="index.html" id="chooseHomeBack">→</a>
            <div class="access-options">
                <details class="access-menu" id="chooseSpeedMenu">
                    <summary class="access-pill"><span aria-hidden="true">🔊</span><span id="chooseSpeedValue"></span><span aria-hidden="true">⌄</span></summary>
                    <div class="access-list" id="chooseSpeedList"></div>
                </details>
                <details class="access-menu" id="chooseFontMenu">
                    <summary class="access-pill"><span aria-hidden="true">A+</span><span id="chooseFontValue"></span><span aria-hidden="true">⌄</span></summary>
                    <div class="access-list" id="chooseFontList"></div>
                </details>
            </div>
        </nav>


        <!-- ============================
             عنوان الصفحة
        ============================= -->

        <header class="page-title">

            <h1
                id="chooseRitualTitle"
                data-i18n="chooseRitual">
                اختيار الشعيرة
            </h1>

            <button
                type="button"
                class="sound-button"
                aria-label="استماع إلى اختيار الشعيرة"
                onclick="chooseSpeak('chooseRitual')">
                🔊
            </button>

        </header>

        <!-- ============================
             بطاقتا العمرة والحج
        ============================= -->

        <section class="rituals">

            <!-- بطاقة العمرة -->

            <article class="ritual-card">

                <button
                    type="button"
                    class="card-image-button"
                    aria-label="فتح العمرة"
                    onclick="openUmrah()">

                    <img
                        src="umrah-card.png"
                        class="card-image"
                        alt="الكعبة المشرفة"
                    >

                </button>

                <div class="card-footer">

                    <button
                        type="button"
                        class="ritual-name"
                        data-i18n="umrah"
                        onclick="openUmrah()">
                        عمرة
                    </button>

                    <button
                        type="button"
                        class="sound-button"
                        aria-label="استماع إلى العمرة"
                        onclick="chooseSpeak('umrah')">
                        🔊
                    </button>

                </div>

            </article>

            <!-- بطاقة الحج -->

            <article class="ritual-card">

                <button
                    type="button"
                    class="card-image-button"
                    aria-label="فتح الحج"
                    onclick="openHajj()">

                    <img
                        src="hajj-card.png"
                        class="card-image"
                        alt="جبل عرفة والحجاج"
                    >

                </button>

                <div class="card-footer">

                    <button
                        type="button"
                        class="ritual-name"
                        data-i18n="hajj"
                        onclick="openHajj()">
                        حج
                    </button>

                    <button
                        type="button"
                        class="sound-button"
                        aria-label="استماع إلى الحج"
                        onclick="chooseSpeak('hajj')">
                        🔊
                    </button>

                </div>

            </article>

        </section>

    </div>

</main>

<!-- ملف اللغات الأصلي -->
<script src="language.js"></script>

<script>

    /* ============================
       فتح العمرة
    ============================ */

    function openUmrah() {

        localStorage.setItem(
            "currentRitual",
            "umrah"
        );

        localStorage.setItem(
            "lastPage",
            "umrah-map.html"
        );

        window.location.href =
            "umrah-map.html";
    }

    /* ============================
       فتح الحج
    ============================ */

    function openHajj() {

        localStorage.setItem(
            "currentRitual",
            "hajj"
        );

        localStorage.setItem(
            "lastPage",
            "hajj-types.html"
        );

        window.location.href =
            "hajj-types.html";
    }

    /* ============================
       تطبيق اللغة المختارة
    ============================ */

    document.addEventListener(
        "DOMContentLoaded",
        function () {

            if (
                typeof applyLanguage === "function"
            ) {
                applyLanguage();
            }

            const savedLanguage =
                localStorage.getItem(
                    "selectedLanguage"
                )
                ||
                localStorage.getItem(
                    "language"
                )
                ||
                "ar";

            document.documentElement.lang =
                savedLanguage;

            if (
                savedLanguage === "ar" ||
                savedLanguage === "ur"
            ) {
                document.documentElement.dir =
                    "rtl";
            } else {
                document.documentElement.dir =
                    "ltr";
            }

        }
    );

</script>


<script>
(() => {
    const speeds = [0.25, 0.5, 1, 1.5, 2];
    const sizes = [0, 10, 20, 30, 40, 50, 60];
    const lang = () => document.documentElement.lang || 'ar';
    const read = (key, options, fallback) => {
        const raw = localStorage.getItem(key);
        const n = raw === null ? fallback : Number(raw);
        return options.includes(n) ? n : fallback;
    };
    const digits = value => {
        const alphabet = lang() === 'ar' ? '٠١٢٣٤٥٦٧٨٩' : lang() === 'ur' ? '۰۱۲۳۴۵۶۷۸۹' : null;
        return alphabet ? String(value).replace(/[0-9]/g, n => alphabet[Number(n)]).replace(/\./g,'٫').replace(/%/g,'٪') : String(value);
    };
    window.chooseSpeak = key => {
        const el = document.querySelector('[data-i18n="' + key + '"]');
        if (!el || !('speechSynthesis' in window)) {
            if (typeof speakKey === 'function') speakKey(key);
            return;
        }
        const utterance = new SpeechSynthesisUtterance(el.textContent.trim());
        utterance.lang = ({ar:'ar-SA',en:'en-US',ur:'ur-PK',id:'id-ID',tr:'tr-TR',bn:'bn-BD'})[lang()] || 'ar-SA';
        utterance.rate = 0.85 * read('tts_speed', speeds, 1);
        window.speechSynthesis.cancel();
        window.speechSynthesis.speak(utterance);
    };
    function render() {
        const speed = read('tts_speed', speeds, 1);
        const size = read('app_font_size', sizes, 0);
        document.documentElement.style.setProperty('--app-font-scale', String(1 + size / 100));
        const labels = ({ar:['سرعة الصوت','تكبير الخط','العودة للبداية'],en:['Speech speed','Text size','Back to home'],ur:['آواز کی رفتار','متن کا سائز','مرکزی صفحہ']})[lang()] || ['Speech speed','Text size','Back to home'];
        const back = document.getElementById('chooseHomeBack');
        back.textContent = document.documentElement.dir === 'rtl' ? '→' : '←';
        back.setAttribute('aria-label', labels[2]);
        function menu(id, values, selected, key, format, label) {
            const details = document.getElementById('choose' + id + 'Menu');
            details.querySelector('summary').setAttribute('aria-label', label + ': ' + format(selected));
            document.getElementById('choose' + id + 'Value').textContent = format(selected);
            const list = document.getElementById('choose' + id + 'List');
            list.replaceChildren();
            values.forEach(value => {
                const button = document.createElement('button');
                button.type = 'button';
                button.textContent = format(value);
                button.setAttribute('aria-pressed', String(value === selected));
                button.addEventListener('click', () => {
                    localStorage.setItem(key, String(value));
                    details.open = false;
                    render();
                    details.querySelector('summary').focus();
                });
                list.appendChild(button);
            });
        }
        menu('Speed', speeds, speed, 'tts_speed', n => digits(n === 1 || n === 2 ? n : n.toFixed(2)), labels[0]);
        menu('Font', sizes, size, 'app_font_size', n => digits(n + '%'), labels[1]);
    }
    document.addEventListener('DOMContentLoaded', () => {
        render();
        const menus = document.querySelectorAll('.access-menu');
        menus.forEach(menu => menu.addEventListener('toggle', () => {
            if (menu.open) menus.forEach(other => { if (other !== menu) other.open = false; });
        }));
        document.addEventListener('click', e => menus.forEach(menu => { if (!menu.contains(e.target)) menu.open = false; }));
        document.addEventListener('keydown', e => { if (e.key === 'Escape') menus.forEach(menu => { if (menu.open) { menu.open = false; menu.querySelector('summary').focus(); } }); });
    });
})();
</script>

</body>
</html>
