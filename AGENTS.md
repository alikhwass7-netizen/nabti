# Nabti (نبتي) - Project Developer & AI Guide

هذا الملف يحدد القواعد الأساسية والمعايير الهندسية لمشروع **Nabti**، ويُلزم أي وكيل ذكاء اصطناعي أو مطور بالالتزام بها.

---

## 1. نبذة عن المشروع والمكدس التقني (Tech Stack)
- **إطار العمل**: Flutter (Dart SDK ^3.11.4+)
- **النمط المعماري**: Feature-First Clean Architecture (Domain, Data, Presentation)
- **مبادئ التصميم**: SOLID Principles, Material 3, Full Arabic RTL First-Class Support
- **إدارة الحالة المقترحة**: BLoC / Cubit أو Riverpod (فصل تام بين منطق العمل وطبقة العرض)

---

## 2. الهيكلية العامة للمشروع (Folder Structure)

```text
lib/
├── app/                        # إعدادات التطبيق العامة، التوجيه (Routing)، والسمات (Themes)
│   ├── app.dart
│   ├── router/
│   └── theme/
├── core/                       # الأدوات والموارد المشتركة عبر التطبيق بالكامل
│   ├── constants/              # الثوابت (Colors, Assets, Dimensions, API Endpoints)
│   ├── error/                  # تعريفات الأخطاء والإخفاقات (Failures & Exceptions)
│   ├── network/                # عميل الشبكة وإدارة الاتصال (Dio / Http Client)
│   ├── services/               # الخدمات الأساسية (Storage, Logging, Analytics)
│   ├── utils/                  # دوال مساعدة ومُمددات (Extensions, Formatters)
│   └── widgets/                # عناصر الواجهة العامة المشتركة (Buttons, TextFields, Loaders)
└── features/                   # الميزات مقسمة حسب كل Feature (Feature-First)
    └── [feature_name]/
        ├── data/               # تنفيذ مصادر البيانات والمستودعات
        │   ├── datasources/    # Remote & Local Data Sources
        │   ├── models/         # DTOs / JSON Serializers
        │   └── repositories/   # Implementation of Domain Repositories
        ├── domain/             # منطق العمل النقي (لا يعتمد على Flutter أو مكاتب خارجية)
        │   ├── entities/       # كائنات العمل الأساسية (Immutable Entities)
        │   ├── repositories/   # عقود وواجهات المستودعات (Abstract Repositories)
        │   └── usecases/       # حالات الاستخدام (Use Cases / Interactors)
        └── presentation/       # طبقة العرض والواجهات
            ├── controllers/    # إدارة الحالة (Bloc/Cubit/Notifier)
            ├── screens/        # الشاشات الكاملة (Screens/Pages)
            └── widgets/        # العناصر التابعة للميزة فقط
```

---

## 3. القواعد الصارمة للتطوير (Golden Rules)

1. **قاعدة التبعية في المعمارية النظيفة (Dependency Rule)**:
   - طبقة `domain` مستقلة تماماً؛ لا تستورد أبداً أي ملف من `data` أو `presentation` ولا تعتمد على أي مكتبات خارجية خاصة بالـ UI.
   - طبقة `data` تعتمد فقط على `domain`.
   - طبقة `presentation` تعتمد على `domain` لعرض البيانات وتنفيذ العمليات.
2. **عدم كتابة المنطق داخل الـ Widgets**:
   - لا تضع أي استدعاءات شبكة مباشرة أو حسابات عمل معقدة داخل `build()` أو دوال الواجهة.
   - استخدم دائماً حالات الاستخدام (`UseCases`) وإدارة الحالة المناسبة.
3. **الأداء والموارد**:
   - استخدم `const` في كل مكان ممكن لعناصر الـ Widgets.
   - احرص على إغلاق وحدات التحكم ومصادر البيانات (`dispose()` للـ Controllers و `close()` للـ Streams/Blocs).
   - تحقق دائماً من `mounted` قبل استخدام `BuildContext` بعد أي عملية غير متزامنة (`await`).
4. **دعم اللغة العربية والاتجاه (RTL)**:
   - التطبيق عربي بالأساس؛ استخدم دائماً المحاذاة الاتجاهية (`EdgeInsetsDirectional`, `AlignmentDirectional`, `start/end`).
5. **معالجة الأخطاء الوظيفية**:
   - لا تسمح بانهيار التطبيق أو استخدام `try/catch` عشوائي في الواجهات؛ استخدم كائنات `Failure` أو نمط `Result/Either`.
6. **فحص الجودة**:
   - يجب تشغيل `dart analyze` والتأكد من انعدام التحذيرات والأخطاء قبل إنهاء أي مهمة.

---

## 4. ملفات القواعد المرجعية التابعة
- [الهيكلية النظيفة بالتفصيل](file:///.agents/rules/flutter_clean_architecture.md)
- [إدارة الحالة والأداء](file:///.agents/rules/flutter_state_and_performance.md)
- [التصميم ودعم اللغة العربية](file:///.agents/rules/flutter_ui_ux_and_rtl.md)
- [معايير هندسة البرمجيات النظيفة](file:///.agents/rules/software_engineering_standards.md)
- [معايير الاختبار وضمان الجودة](file:///.agents/rules/testing_and_quality.md)
