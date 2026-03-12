# 🎬 سينما كلاكيت - WatchNow

تطبيق Flutter لمشاهدة الأفلام والمسلسلات بتصميم حديث يشبه Netflix.

## 📁 هيكل المشروع

```
watchnow/
├── lib/
│   ├── main.dart                          # نقطة الدخول
│   ├── core/
│   │   └── theme/
│   │       └── app_theme.dart             # الثيم والألوان
│   ├── data/
│   │   ├── models/
│   │   │   ├── movie_model.dart           # نموذج الفيلم
│   │   │   └── series_model.dart          # نموذج المسلسل/الموسم/الحلقة
│   │   └── repositories/
│   │       └── mock_repository.dart       # البيانات الوهمية
│   ├── screens/
│   │   ├── home/
│   │   │   └── home_screen.dart           # الشاشة الرئيسية
│   │   ├── details/
│   │   │   └── series_details_screen.dart # تفاصيل المسلسل
│   │   └── navigation/
│   │       └── main_navigation.dart       # التنقل السفلي
│   └── widgets/
│       ├── content_card.dart              # بطاقة الفيلم/المسلسل
│       ├── section_header.dart            # رأس القسم
│       ├── hero_slider.dart               # السلايدر الرئيسي
│       ├── telegram_card.dart             # بطاقة تيليجرام
│       └── episode_card.dart             # بطاقة الحلقة + Dropdown الموسم
└── assets/
    └── data/
        └── mock_data.json                 # البيانات الوهمية
```

## 🚀 خطوات التشغيل

### 1. تثبيت Flutter
```
https://docs.flutter.dev/get-started/install/windows
```
استخرج الملف في `C:\flutter` وأضف `C:\flutter\bin` إلى متغير PATH

### 2. تثبيت الحزم
```bash
cd watchnow
flutter pub get
```

### 3. تشغيل التطبيق
```bash
# على جهاز/محاكي متصل
flutter run

# أو بناء APK للاندرويد
flutter build apk --release
```

## ✨ المميزات

- 🌙 **Dark Mode** حديث بألوان داكنة أنيقة
- 🔤 **RTL كامل** مع دعم اللغة العربية (خط Cairo)
- 🎠 **HeroSlider** تلقائي مع مؤشر شرائح
- 🃏 **بطاقات** بشارات HD/جديد وتقييم ذهبي
- 📺 **تصنيفات** أفقية قابلة للضغط
- 📡 **بطاقة تيليجرام** بتدرج Gradient
- 🎯 **8 أقسام** محتوى في الصفحة الرئيسية
- 📋 **تفاصيل المسلسل** مع مواسم وحلقات
- 🔽 **Dropdown مواسم** بـ Bottom Sheet مخصص
- 🔲 **شبكة حلقات** مع مؤشر تحميل انيميشن
- ❤️ **مسلسلات مشابهة** في نهاية التفاصيل
- 🧭 **تنقل سفلي** بـ 5 تبويبات

## 📚 المكتبات المستخدمة

```yaml
google_fonts: ^6.2.1          # خط Cairo العربي
cached_network_image: ^3.3.1  # تحميل الصور مع cache
carousel_slider: ^4.2.1       # السلايدر الرئيسي
smooth_page_indicator: ^1.1.0 # مؤشر الشرائح
```

## 🎨 نظام الألوان

| اللون | الكود |
|-------|-------|
| الخلفية | `#0A0D1A` |
| السطح | `#131929` |
| البطاقة | `#1C2336` |
| الأزرق الرئيسي | `#1A6BFF` |
| الفيروزي | `#00E5FF` |
| الذهبي | `#FFB800` |
