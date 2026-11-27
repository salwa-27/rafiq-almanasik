/* =========================================
   رفيق المناسك
   اللغة + الترجمة + الصوت
========================================= */

const voiceLanguages = {
    ar: "ar-SA",
    en: "en-US",
    ur: "ur-PK"
};

const supportedLanguages = ["ar", "en", "ur"];


const translations = {

    ar: {
        welcome: "أهلاً وسهلاً بك",
        start: "ابدأ الآن",
        chooseLanguage: "اختيار اللغة",

        createAccount: "إنشاء حساب",
        username: "اسم المستخدم",
        password: "كلمة المرور",
        passwordHint: "يجب أن تحتوي كلمة المرور على 8 أحرف على الأقل ورقم ورمز.",
        passwordError: "تأكدي من اسم المستخدم وكلمة المرور.",
        created: "تم إنشاء الحساب بنجاح",

        chooseRitual: "اختيار الشعيرة",
        umrah: "عمرة",
        hajj: "حج",

        mustDo: "ما يجب فعله",
        mustNotDo: "ما لا يجب فعله",
        location: "الموقع",
        time: "الوقت",

        round: "الشوط",
        backMap: "رجوع إلى الخريطة",

        finishUmrah: "إتمام العمرة",
        finishHajj: "إتمام الحج",

        umrahCompleted: "تمت العمرة",
        hajjCompleted: "تم الحج",

        anotherRitual: "هل تريد أداء شعيرة أخرى؟",

        yes: "نعم",
        no: "لا"
    },


    en: {
        welcome: "Welcome",
        start: "Start Now",
        chooseLanguage: "Choose Language",

        createAccount: "Create Account",
        username: "Username",
        password: "Password",
        passwordHint: "Password must contain at least 8 characters, a number and a symbol.",
        passwordError: "Please check the username and password.",
        created: "Account created successfully",

        chooseRitual: "Choose Ritual",
        umrah: "Umrah",
        hajj: "Hajj",

        mustDo: "What to Do",
        mustNotDo: "What to Avoid",
        location: "Location",
        time: "Time",

        round: "Round",
        backMap: "Back to Map",

        finishUmrah: "Complete Umrah",
        finishHajj: "Complete Hajj",

        umrahCompleted: "Umrah Completed",
        hajjCompleted: "Hajj Completed",

        anotherRitual: "Would you like to perform another ritual?",

        yes: "Yes",
        no: "No"
    },


    ur: {
        welcome: "خوش آمدید",
        start: "اب شروع کریں",
        chooseLanguage: "زبان منتخب کریں",

        createAccount: "اکاؤنٹ بنائیں",
        username: "صارف کا نام",
        password: "پاس ورڈ",
        passwordHint: "پاس ورڈ کم از کم 8 حروف، ایک نمبر اور ایک علامت پر مشتمل ہو۔",
        passwordError: "صارف کا نام اور پاس ورڈ چیک کریں۔",
        created: "اکاؤنٹ کامیابی سے بن گیا",

        chooseRitual: "عبادت منتخب کریں",
        umrah: "عمرہ",
        hajj: "حج",

        mustDo: "کیا کرنا چاہیے",
        mustNotDo: "کیا نہیں کرنا چاہیے",
        location: "مقام",
        time: "وقت",

        round: "چکر",
        backMap: "نقشے پر واپس جائیں",

        finishUmrah: "عمرہ مکمل کریں",
        finishHajj: "حج مکمل کریں",

        umrahCompleted: "عمرہ مکمل ہوگیا",
        hajjCompleted: "حج مکمل ہوگیا",

        anotherRitual: "کیا آپ دوسری عبادت کرنا چاہتے ہیں؟",

        yes: "ہاں",
        no: "نہیں"
    },


    id: {
        welcome: "Selamat Datang",
        start: "Mulai Sekarang",
        chooseLanguage: "Pilih Bahasa",

        createAccount: "Buat Akun",
        username: "Nama Pengguna",
        password: "Kata Sandi",
        passwordHint: "Kata sandi minimal 8 karakter, satu angka dan satu simbol.",
        passwordError: "Periksa nama pengguna dan kata sandi.",
        created: "Akun berhasil dibuat",

        chooseRitual: "Pilih Ibadah",
        umrah: "Umrah",
        hajj: "Haji",

        mustDo: "Yang Harus Dilakukan",
        mustNotDo: "Yang Harus Dihindari",
        location: "Lokasi",
        time: "Waktu",

        round: "Putaran",
        backMap: "Kembali ke Peta",

        finishUmrah: "Selesaikan Umrah",
        finishHajj: "Selesaikan Haji",

        umrahCompleted: "Umrah Selesai",
        hajjCompleted: "Haji Selesai",

        anotherRitual: "Apakah Anda ingin melakukan ibadah lain?",

        yes: "Ya",
        no: "Tidak"
    },


    tr: {
        welcome: "Hoş Geldiniz",
        start: "Şimdi Başla",
        chooseLanguage: "Dil Seçin",

        createAccount: "Hesap Oluştur",
        username: "Kullanıcı Adı",
        password: "Şifre",
        passwordHint: "Şifre en az 8 karakter, bir sayı ve bir sembol içermelidir.",
        passwordError: "Kullanıcı adı ve şifreyi kontrol edin.",
        created: "Hesap başarıyla oluşturuldu",

        chooseRitual: "İbadeti Seçin",
        umrah: "Umre",
        hajj: "Hac",

        mustDo: "Yapılması Gerekenler",
        mustNotDo: "Kaçınılması Gerekenler",
        location: "Konum",
        time: "Zaman",

        round: "Tur",
        backMap: "Haritaya Dön",

        finishUmrah: "Umreyi Tamamla",
        finishHajj: "Haccı Tamamla",

        umrahCompleted: "Umre Tamamlandı",
        hajjCompleted: "Hac Tamamlandı",

        anotherRitual: "Başka bir ibadet yapmak ister misiniz?",

        yes: "Evet",
        no: "Hayır"
    },


    bn: {
        welcome: "স্বাগতম",
        start: "এখন শুরু করুন",
        chooseLanguage: "ভাষা নির্বাচন করুন",

        createAccount: "অ্যাকাউন্ট তৈরি করুন",
        username: "ব্যবহারকারীর নাম",
        password: "পাসওয়ার্ড",
        passwordHint: "পাসওয়ার্ডে কমপক্ষে ৮ অক্ষর, একটি সংখ্যা ও একটি চিহ্ন থাকতে হবে।",
        passwordError: "ব্যবহারকারীর নাম ও পাসওয়ার্ড পরীক্ষা করুন।",
        created: "অ্যাকাউন্ট সফলভাবে তৈরি হয়েছে",

        chooseRitual: "ইবাদত নির্বাচন করুন",
        umrah: "উমরাহ",
        hajj: "হজ",

        mustDo: "যা করতে হবে",
        mustNotDo: "যা করা যাবে না",
        location: "স্থান",
        time: "সময়",

        round: "চক্কর",
        backMap: "মানচিত্রে ফিরে যান",

        finishUmrah: "উমরাহ সম্পন্ন করুন",
        finishHajj: "হজ সম্পন্ন করুন",

        umrahCompleted: "উমরাহ সম্পন্ন হয়েছে",
        hajjCompleted: "হজ সম্পন্ন হয়েছে",

        anotherRitual: "আপনি কি অন্য ইবাদত করতে চান?",

        yes: "হ্যাঁ",
        no: "না"
    }

};


/* =================================
   بيانات خطوات العمرة
================================= */

const umrahSteps = {

    ar: {

        ihram: {
            title: "الإحرام",

            do: [
                "النية للدخول في العمرة.",
                "الاغتسال قبل الإحرام إن أمكن.",
                "يلبس الرجل الإزار والرداء.",
                "تلبس المرأة لباسًا ساترًا ومحتشمًا.",
                "التلبية بقول: لبيك عمرة."
            ],

            dont: [
                "لا تتجاوز الميقات دون إحرام.",
                "بعد نية الإحرام لا يستخدم الرجل ولا المرأة الطيب.",
                "لا يقص الشعر أو الأظافر بعد الإحرام.",
                "لا يغطي الرجل رأسه بما يلامسه.",
                "تتجنب المرأة العطر الذي يشمه الرجال الأجانب.",
                "يتجنب المعتمر الجدال والمعاصي."
            ],

            location: [
                "يكون الإحرام من الميقات المحدد للقادم إلى مكة.",
                "من كان داخل مكة للعمرة يخرج إلى الحل.",
                "من أمثلة الحل: التنعيم."
            ],

            time: [
                "يكون الإحرام قبل تجاوز الميقات.",
                "يمكن أداء العمرة ليلًا أو نهارًا."
            ]
        },


        tawaf: {
            title: "الطواف",

            do: [
                "يطوف المعتمر حول الكعبة سبعة أشواط.",
                "يبدأ الطواف من جهة الحجر الأسود.",
                "يجعل الكعبة عن يساره أثناء الطواف.",
                "يذكر الله ويدعو أثناء الطواف."
            ],

            dont: [
                "لا ينقص عدد الأشواط عن سبعة.",
                "لا يدفع الآخرين أو يؤذيهم.",
                "لا يزاحم بشدة للوصول إلى الحجر الأسود."
            ],

            location: [
                "يكون الطواف حول الكعبة داخل المسجد الحرام."
            ],

            time: [
                "يكون الطواف بعد الوصول إلى المسجد الحرام.",
                "يمكن أداء الطواف ليلًا أو نهارًا."
            ]
        },


        sai: {
            title: "السعي بين الصفا والمروة",

            do: [
                "يبدأ السعي من الصفا وينتهي عند المروة.",
                "يؤدي المعتمر سبعة أشواط.",
                "يذكر الله ويدعو أثناء السعي.",
                "يسرع الرجل بين العلامتين الخضراوين عند القدرة.",
                "تمشي المرأة مشيًا عاديًا."
            ],

            dont: [
                "لا يبدأ السعي من المروة.",
                "لا ينقص عدد الأشواط عن سبعة.",
                "لا يؤذي الآخرين أثناء السعي."
            ],

            location: [
                "يكون السعي في المسعى بين الصفا والمروة."
            ],

            time: [
                "يكون السعي بعد الطواف.",
                "يمكن أداء السعي ليلًا أو نهارًا."
            ]
        },


        haircut: {
            title: "الحلق أو التقصير",

            do: [
                "يحلق الرجل شعر رأسه أو يقصره.",
                "الحلق أفضل للرجل إذا تيسر.",
                "تقص المرأة قدرًا قليلًا من أطراف شعرها.",
                "بعد الحلق أو التقصير ينتهي الإحرام."
            ],

            dont: [
                "لا تحلق المرأة شعر رأسها.",
                "لا يتحلل المعتمر قبل الحلق أو التقصير.",
                "لا يقتصر الرجل على قص جزء صغير من الشعر."
            ],

            location: [
                "يكون الحلق أو التقصير بعد الانتهاء من السعي."
            ],

            time: [
                "يكون الحلق أو التقصير بعد السعي."
            ]
        }

    }

};


/* ترجمة إنجليزية للخطوات */

umrahSteps.en = {

    ihram: {
        title: "Ihram",

        do: [
            "Make the intention to perform Umrah.",
            "Perform ghusl before Ihram if possible.",
            "Men wear the izar and rida.",
            "Women wear modest covering clothing.",
            "Recite the Talbiyah: Labbayka Umrah."
        ],

        dont: [
            "Do not pass the Miqat without Ihram.",
            "After entering Ihram, men and women should not use perfume.",
            "Do not cut hair or nails.",
            "Men should not cover the head with a fitted covering.",
            "Avoid arguments and sinful behavior."
        ],

        location: [
            "Ihram begins from the designated Miqat.",
            "A person inside Makkah goes outside the Haram boundary for Umrah."
        ],

        time: [
            "Enter Ihram before passing the Miqat.",
            "Umrah may be performed during the day or night."
        ]
    },


    tawaf: {
        title: "Tawaf",

        do: [
            "Circle the Kaaba seven times.",
            "Begin from the Black Stone.",
            "Keep the Kaaba on your left.",
            "Remember Allah and make supplication."
        ],

        dont: [
            "Do not perform fewer than seven rounds.",
            "Do not push or harm others.",
            "Avoid severe crowding."
        ],

        location: [
            "Tawaf is performed around the Kaaba."
        ],

        time: [
            "Tawaf is performed after arriving at Masjid al-Haram."
        ]
    },


    sai: {
        title: "Sa'i between Safa and Marwah",

        do: [
            "Begin at Safa and finish at Marwah.",
            "Complete seven rounds.",
            "Remember Allah and make supplication.",
            "Men may move faster between the green markers.",
            "Women walk normally."
        ],

        dont: [
            "Do not begin at Marwah.",
            "Do not perform fewer than seven rounds.",
            "Do not harm others."
        ],

        location: [
            "Sa'i is performed between Safa and Marwah."
        ],

        time: [
            "Sa'i is performed after Tawaf."
        ]
    },


    haircut: {
        title: "Shaving or Shortening Hair",

        do: [
            "Men shave or shorten their hair.",
            "Women trim a small amount from the ends of their hair.",
            "Ihram ends after shaving or shortening."
        ],

        dont: [
            "Women do not shave their heads.",
            "Do not leave Ihram before shaving or shortening."
        ],

        location: [
            "It is done after completing Sa'i."
        ],

        time: [
            "It is done after Sa'i."
        ]
    }

};


/*
   مؤقتًا اللغات الأخرى تستخدم نفس بيانات
   الإنجليزية حتى لا تتعطل الصفحة
*/

umrahSteps.ur = umrahSteps.en;
umrahSteps.id = umrahSteps.en;
umrahSteps.tr = umrahSteps.en;
umrahSteps.bn = umrahSteps.en;


/* =================================
   خطوات الحج
================================= */

const hajjSteps = {

    ar: {

        hajj_ihram: {
            title: "الإحرام",

            do: [
                "النية للدخول في الحج.",
                "الاغتسال قبل الإحرام إن أمكن.",
                "يلبس الرجل الإزار والرداء.",
                "تلبس المرأة لباسًا ساترًا.",
                "التلبية بالحج."
            ],

            dont: [
                "لا يستخدم الطيب بعد نية الإحرام.",
                "لا يقص الشعر أو الأظافر.",
                "لا يغطي الرجل رأسه بما يلامسه."
            ],

            location: [
                "يكون الإحرام من الميقات المحدد."
            ],

            time: [
                "يكون قبل تجاوز الميقات."
            ]
        },


        arrival_tawaf: {
            title: "طواف القدوم",

            do: [
                "يطوف الحاج حول الكعبة سبعة أشواط.",
                "يبدأ من الحجر الأسود.",
                "يجعل الكعبة عن يساره."
            ],

            dont: [
                "لا يؤذي الآخرين أثناء الطواف.",
                "لا ينقص عدد الأشواط."
            ],

            location: [
                "المسجد الحرام."
            ],

            time: [
                "عند القدوم إلى مكة."
            ]
        },


        hajj_sai: {
            title: "السعي",

            do: [
                "يبدأ من الصفا.",
                "ينتهي عند المروة.",
                "يكمل سبعة أشواط."
            ],

            dont: [
                "لا يبدأ من المروة.",
                "لا ينقص عدد الأشواط."
            ],

            location: [
                "بين الصفا والمروة."
            ],

            time: [
                "بعد الطواف."
            ]
        },


        tarwiyah: {
            title: "يوم التروية",

            do: [
                "يتوجه الحاج إلى منى.",
                "يصلي الصلوات في أوقاتها.",
                "يستعد ليوم عرفة."
            ],

            dont: [
                "يتجنب إيذاء الآخرين والزحام."
            ],

            location: [
                "منى."
            ],

            time: [
                "اليوم الثامن من ذي الحجة."
            ]
        },


        arafah: {
            title: "الوقوف بعرفة",

            do: [
                "يقف الحاج بعرفة.",
                "يكثر من الدعاء والذكر."
            ],

            dont: [
                "لا يغادر عرفة قبل الوقت المشروع لمن وصل نهارًا."
            ],

            location: [
                "عرفات."
            ],

            time: [
                "اليوم التاسع من ذي الحجة."
            ]
        },


        muzdalifah: {
            title: "المبيت بمزدلفة",

            do: [
                "يتوجه الحاج إلى مزدلفة.",
                "يصلي المغرب والعشاء.",
                "يمكث فيها حسب استطاعته وحاله."
            ],

            dont: [
                "يتجنب الزحام وإيذاء الآخرين."
            ],

            location: [
                "مزدلفة."
            ],

            time: [
                "ليلة العاشر من ذي الحجة."
            ]
        },


        jamrat_aqabah: {
            title: "رمي جمرة العقبة",

            do: [
                "يرمي الحاج جمرة العقبة.",
                "يرمي سبع حصيات."
            ],

            dont: [
                "لا يرمي الأشياء الكبيرة.",
                "لا يؤذي الآخرين."
            ],

            location: [
                "منى."
            ],

            time: [
                "يوم النحر."
            ]
        },


        hajj_haircut: {
            title: "الحلق أو التقصير",

            do: [
                "يحلق الرجل أو يقصر شعره.",
                "تقص المرأة قدرًا قليلًا من أطراف شعرها."
            ],

            dont: [
                "لا تحلق المرأة رأسها."
            ],

            location: [
                "بعد رمي جمرة العقبة وما يتعلق بأعمال يوم النحر."
            ],

            time: [
                "يوم النحر."
            ]
        },


        ifadah: {
            title: "طواف الإفاضة",

            do: [
                "يطوف الحاج بالكعبة سبعة أشواط."
            ],

            dont: [
                "لا ينقص عدد الأشواط.",
                "لا يؤذي الآخرين."
            ],

            location: [
                "المسجد الحرام."
            ],

            time: [
                "بعد الوقوف بعرفة وأعمال يوم النحر."
            ]
        },


        second_sai: {
            title: "السعي",

            do: [
                "يسعى بين الصفا والمروة إذا كان السعي مطلوبًا في حالته."
            ],

            dont: [
                "لا ينقص عدد الأشواط عن سبعة."
            ],

            location: [
                "المسعى."
            ],

            time: [
                "بعد طواف الإفاضة عند الحاجة."
            ]
        },


        tashreeq: {
            title: "أيام التشريق",

            do: [
                "يرمي الحاج الجمرات في أيام التشريق.",
                "يكثر من ذكر الله."
            ],

            dont: [
                "لا يؤذي الآخرين أثناء الرمي."
            ],

            location: [
                "منى."
            ],

            time: [
                "أيام التشريق."
            ]
        },


        farewell_tawaf: {
            title: "طواف الوداع",

            do: [
                "يطوف الحاج حول الكعبة سبعة أشواط قبل مغادرة مكة."
            ],

            dont: [
                "لا يؤذي الآخرين أثناء الطواف."
            ],

            location: [
                "المسجد الحرام."
            ],

            time: [
                "عند الاستعداد لمغادرة مكة."
            ]
        }

    }

};


/* اللغات الأخرى مؤقتًا تستخدم العربية/الإنجليزية */

hajjSteps.en = hajjSteps.ar;
hajjSteps.ur = hajjSteps.ar;
hajjSteps.id = hajjSteps.ar;
hajjSteps.tr = hajjSteps.ar;
hajjSteps.bn = hajjSteps.ar;


/* =================================
   اللغة الحالية
================================= */

function getLanguage() {

    const savedLanguage =
        localStorage.getItem("selectedLanguage") ||
        localStorage.getItem("language") ||
        "ar";
    const language = supportedLanguages.includes(savedLanguage)
        ? savedLanguage
        : "ar";

    if (localStorage.getItem("selectedLanguage") !== language) {
        localStorage.setItem("selectedLanguage", language);
    }

    return language;
}


/* =================================
   تغيير اللغة
================================= */

function setLanguage(lang) {

    if (!supportedLanguages.includes(lang)) {
        lang = "ar";
    }

    localStorage.setItem(
        "selectedLanguage",
        lang
    );

    applyLanguage();

    window.dispatchEvent(
        new Event("languageChanged")
    );
}


/* =================================
   ترجمة مفتاح
================================= */

function t(key) {

    const lang = getLanguage();

    const parts =
        key.split(".");

    let value =
        translations[lang];


    for (const part of parts) {

        if (
            value &&
            value[part] !== undefined
        ) {

            value =
                value[part];
        }
        else {

            return key;
        }
    }


    return value;
}


/* =================================
   تطبيق اللغة
================================= */

function applyLanguage() {

    const lang =
        getLanguage();


    document.documentElement.lang =
        lang;

    // مشاركة نسبة تكبير الخط مع تنسيقات الصفحات.
    const savedSize = Number(localStorage.getItem("app_font_size") || "0");
    const fontSize = [0, 10, 20, 30, 40, 50, 60].includes(savedSize)
        ? savedSize
        : 0;

    document.documentElement.style.setProperty(
        "--app-font-scale",
        String(1 + fontSize / 100)
    );

    document.documentElement.style.setProperty(
        "--app-font-percent",
        fontSize + "%"
    );


    if (
        lang === "ar" ||
        lang === "ur"
    ) {

        document.documentElement.dir =
            "rtl";
    }
    else {

        document.documentElement.dir =
            "ltr";
    }


    document
        .querySelectorAll(
            "[data-i18n]"
        )
        .forEach(function(element) {

            const key =
                element.getAttribute(
                    "data-i18n"
                );

            const value =
                t(key);

            if (
                typeof value ===
                "string"
            ) {

                element.textContent =
                    value;
            }

        });


    document
        .querySelectorAll(
            "[data-i18n-placeholder]"
        )
        .forEach(function(element) {

            const key =
                element.getAttribute(
                    "data-i18n-placeholder"
                );

            element.placeholder =
                t(key);

        });

}


/* =================================
   الصوت
================================= */

function speakText(text) {

    if (
        !("speechSynthesis" in window)
    ) {

        return;
    }


    window.speechSynthesis.cancel();


    const speech =
        new SpeechSynthesisUtterance(
            text
        );


    speech.lang =
        voiceLanguages[
            getLanguage()
        ] || "ar-SA";


    // قراءة السرعة المحفوظة بنفس مفتاح بقية الصفحات.
    const savedSpeed = Number(localStorage.getItem("tts_speed") || "1");
    const speed = [0.25, 0.5, 1, 1.5, 2].includes(savedSpeed)
        ? savedSpeed
        : 1;

    speech.rate = 0.9 * speed;


    window.speechSynthesis.speak(
        speech
    );
}


function speakKey(key) {

    speakText(
        t(key)
    );
}


/* عند فتح الصفحة */

document.addEventListener(
    "DOMContentLoaded",
    applyLanguage
);
