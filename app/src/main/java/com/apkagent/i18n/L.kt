package com.apkagent.i18n

/**
 * Pick Chinese or English text based on [LocaleManager].
 *
 * Both arguments may be Kotlin string templates — they are evaluated
 * eagerly, which is fine for tool/backend messages.
 *
 * Prefer this over growing [AppStrings] for the large apktools surface.
 *
 * For Arabic the UI catalog ([StringsAr]) covers the interface; the long tail of
 * tool/backend messages falls back to English so nothing renders as broken text.
 * Where an Arabic variant is worth it, use [T] instead.
 */
fun L(zh: String, en: String): String = when (LocaleManager.resolved) {
    ResolvedLanguage.ZH -> zh
    ResolvedLanguage.EN -> en
    ResolvedLanguage.AR -> en
}

/**
 * ثلاثي اللغات: صيني / إنجليزي / عربي.
 * @param ar الترجمة العربية (إن تُركت فارغة يُستخدم الإنجليزي).
 */
fun T(zh: String, en: String, ar: String = ""): String = when (LocaleManager.resolved) {
    ResolvedLanguage.ZH -> zh
    ResolvedLanguage.EN -> en
    ResolvedLanguage.AR -> ar.ifBlank { en }
}
