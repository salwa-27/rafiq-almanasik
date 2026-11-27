
/* =========================================
   رفيق المناسك
========================================= */


/* اللغة الحالية */

let currentLanguage =
    localStorage.getItem(
        "selectedLanguage"
    ) || "ar";


/* =========================================
   إعدادات سرعة الصوت وتكبير الخط
========================================= */

const availableSpeechSpeeds = [
    0.25,
    0.50,
    1,
    1.50,
    2
];

const availableFontSizes = [
    0,
    10,
    20,
    30,
    40,
    50,
    60
];


let speechSpeed = Number(
    localStorage.getItem("tts_speed") || "1"
);

let fontSizePercent = Number(
    localStorage.getItem("app_font_size") || "0"
);


if (!availableSpeechSpeeds.includes(speechSpeed)) {
    speechSpeed = 1;
}

if (!availableFontSizes.includes(fontSizePercent)) {
    fontSizePercent = 0;
}


/* =========================================
   تغيير سرعة الصوت وحفظها
========================================= */

function setSpeechSpeed(value) {

    const speed = Number(value);

    if (!availableSpeechSpeeds.includes(speed)) {
        return;
    }

    speechSpeed = speed;

    localStorage.setItem(
        "tts_speed",
        String(speed)
    );

    window.dispatchEvent(
        new CustomEvent("speechSpeedChanged", {
            detail: speed
        })
    );
}


function getSpeechSpeed() {

    return speechSpeed;
}


/* =========================================
   تكبير الخط وحفظه
========================================= */

function applyFontSize() {

    const scale = 1 + fontSizePercent / 100;

    document.documentElement.style.setProperty(
        "--app-font-scale",
        String(scale)
    );

    document.documentElement.style.setProperty(
        "--app-font-percent",
        fontSizePercent + "%"
    );
}


function setFontSize(value) {

    const size = Number(value);

    if (!availableFontSizes.includes(size)) {
        return;
    }

    fontSizePercent = size;

    localStorage.setItem(
        "app_font_size",
        String(size)
    );

    applyFontSize();

    window.dispatchEvent(
        new CustomEvent("fontSizeChanged", {
            detail: size
        })
    );
}


function getFontSize() {

    return fontSizePercent;
}


/* تطبيق الإعدادات المحفوظة */

applyFontSize();


/* =========================================
   عرض الأرقام حسب اللغة
========================================= */

function localizeNumber(value, lang) {

    const language =
        lang ||
        localStorage.getItem("selectedLanguage") ||
        currentLanguage;

    let result = String(value);

    if (language === "ar") {

        const digits = "٠١٢٣٤٥٦٧٨٩";

        result = result.replace(
            /[0-9]/g,
            digit => digits[Number(digit)]
        );

        result = result
            .replace(/\./g, "٫")
            .replace(/%/g, "٪");

    } else if (language === "ur") {

        const digits = "۰۱۲۳۴۵۶۷۸۹";

        result = result.replace(
            /[0-9]/g,
            digit => digits[Number(digit)]
        );

        result = result
            .replace(/\./g, "٫")
            .replace(/%/g, "٪");
    }

    return result;
}


function getSpeedLabel(value, lang) {

    const speed = Number(value);

    const label =
        speed === 1 || speed === 2
            ? String(speed)
            : speed.toFixed(2);

    return localizeNumber(label, lang);
}


function getFontSizeLabel(value, lang) {

    return localizeNumber(
        value + "%",
        lang
    );
}


/* =========================================
   لغة الصوت
========================================= */

function getVoiceLanguage() {

    const language =
        localStorage.getItem("selectedLanguage") ||
        currentLanguage;

    if (language === "en") {
        return "en-US";
    }

    if (language === "ur") {
        return "ur-PK";
    }

    if (language === "id") {
        return "id-ID";
    }

    if (language === "tr") {
        return "tr-TR";
    }

    if (language === "bn") {
        return "bn-BD";
    }

    return "ar-SA";
}


/* =========================================
   تشغيل الصوت
========================================= */

function speakText(text) {

    if (!("speechSynthesis" in window)) {

        alert(
            "المتصفح لا يدعم ميزة الصوت"
        );

        return;
    }

    window.speechSynthesis.cancel();

    const speech =
        new SpeechSynthesisUtterance(text);

    speech.lang =
        getVoiceLanguage();

    speech.rate =
        0.85 * speechSpeed;

    speech.pitch =
        1;

    speech.volume =
        1;

    window.speechSynthesis.speak(
        speech
    );
}


/* =========================================
   حفظ آخر صفحة داخل المناسك
========================================= */

function saveCurrentPage(page) {

    localStorage.setItem(
        "lastPage",
        page
    );
}


/* =========================================
   حفظ الشعيرة
========================================= */

function saveRitual(ritual) {

    localStorage.setItem(
        "currentRitual",
        ritual
    );
}


/* =========================================
   مسح التقدم
========================================= */

function clearProgress() {

    localStorage.removeItem(
        "lastPage"
    );

    localStorage.removeItem(
        "currentRitual"
    );

    localStorage.removeItem(
        "currentStep"
    );

    const keys = [];

    for (
        let i = 0;
        i < localStorage.length;
        i++
    ) {

        const key =
            localStorage.key(i);

        if (
            key &&
            key.includes("_counter")
        ) {

            keys.push(key);
        }
    }

    keys.forEach(
        function(key) {

            localStorage.removeItem(
                key
            );
        }
    );
}
