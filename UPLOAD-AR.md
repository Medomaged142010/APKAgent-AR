# ارفع المجلد ده على GitHub → هات APK بالعربي في 4 دقايق

> المجلد ده = نسخة **APKAgent 4.6.1** معدّلة: **واجهة عربية RTL كاملة** + **مزوّد API مخصّص** (أي شركة / أي رابط / أي اسم موديل).
> البناء محضّر تلقائياً على GitHub Actions، مش محتاج جهاز قوي ولا Android Studio.

---

## الطريقة 1 — من المتصفح (أسهل، بدون أوامر)

1. افتح <https://github.com/new> → اسم المستودع مثلاً `APKAgent-AR` → **Private** أو Public → **Create repository**.
2. في صفحة المستودع الجديد اضغط **uploading an existing file** (أو Add file → Upload files).
3. افتح المجلد `APKAgent-4.6.1` على جهازك، **حدّد كل اللي جواه** (مش المجلد نفسه) → اسحبهم على صفحة الرفع.
   - لازم تدخل مجلد `.github` كمان (لو مش ظاهر: فعّل «إظهار الملفات المخفية» في النظام).
4. اضغط **Commit changes**.
5. روح تبويب **Actions** → اختر **Build APK (Arabic + custom provider)** → **Run workflow** → Run.
6. استنى ~4 دقائق → افتح آخر Run → في الأسفل **Artifacts** → نزّل `APKAgent-ar-apk.zip` → فكّه → هتلاقي
   `APKAgent-4.6.1-ar-<التاريخ>.apk` + ملف `SHA256SUMS.txt`.
7. ثبّت على الموبايل: `adb install -r الملف.apk` أو انقله للهاتف وافتحه (اسمح بـ«مصادر غير معروفة»).

> ملاحظة: GitHub ساعات بيشيل صلاحية التنفيذ من `gradlew` — الـworkflow فيه `chmod +x gradlew` فالمشكلة دي متغطّاة.

---

## الطريقة 2 — من الطرفية (git)

```bash
cd APKAgent-4.6.1

# المستودع جاهز أصلاً وفيه كوميت واحد بالتعديلات — بس ضيف الريموت وارفع
git remote add origin https://github.com/<USERNAME>/APKAgent-AR.git
git branch -M main
git push -u origin main
```

بعدها: تبويب **Actions** → **Build APK** → **Run workflow** → نزّل الـArtifact.

في المجلد ده **مستودع git جاهز** فيه كوميت واحد:
`عربي (RTL) + مزوّد API مخصّص: أي شركة/URL/موديل`

---

## الطريقة 3 — بناء محلي (لو عندك Android SDK)

```bash
ANDROID_SDK_ROOT=~/Android/Sdk ./build-apk.sh
# الناتج: dist/APKAgent-4.6.1-ar.apk
```

أو المباشر: `./gradlew assembleDebug` → `app/build/outputs/apk/debug/app-debug.apk`.

---

## إيه اللي اتغيّر؟ (باختصار)

| الملف | التغيير |
| --- | --- |
| `i18n/StringsAr.kt` | **جديد** — 211 نصاً عربياً لكل الواجهة |
| `i18n/AppStrings.kt` · `StringsEn.kt` · `StringsZh.kt` | حقول جديدة (لغة عربية + قسم المزوّد المخصّص) |
| `i18n/AppLanguage.kt` · `LocaleManager.kt` · `L.kt` | دعم `AR` + `T(zh,en,ar)` + كشف لغة الجهاز العربية |
| `i18n/AgentPrompts.kt` | الوكيل يرد بالعربية الفصحى (الأكواد تبقى إنجليزي) |
| `MainActivity.kt` | قلب الاتجاه RTL كامل عند اختيار العربية |
| `store/SettingsStore.kt` | حفظ `customProviderName`، وإلغاء فرض رابط DeepSeek على المزوّد المخصّص |
| `ui/SettingsScreen.kt` | خيار «العربية» + حقول المزوّد المخصّص (اسم/URL/Key/موديل حر) + «جلب النماذج» |
| `ui/ChatScreen.kt` · `ProjectScreen.kt` · `TerminalScreen.kt` | ترجمة العناوين والأزرار والبطاقات |
| `.github/workflows/build-ar.yml` | **جديد** — بناء تلقائي وإخراج APK |
| `build-apk.sh` | **جديد** — بناء محلي بأمر واحد |

تفاصيل أكتر: `../APKAgent-AR-custom-flags.md` و`../apkagent-ar.patch`.

## التحقق اللي اتعمل

- ترجمة حزمة `i18n` كاملة بمترجم Kotlin 2.0.21 → نجحت وأخرجت `.class`.
- تحليل كل ملفات المشروع (86 ملف Kotlin) مع 276 مكتبة → **صفر أخطاء** (زي الأصل بالظبط).
- تماثل الكتالوجات: 211 حقلاً في كل لغة، لا ناقص ولا زائد.
