---
name: flutter-clean-feature
description: >-
  Scaffolds and implements a new Flutter feature following Clean Architecture (Domain, Data, Presentation) with entities, models, data sources, repository contracts and implementations, use cases, state management, and UI screens. Use this skill whenever the user asks to create, build, or scaffold a new feature in the Flutter project.
---

# Flutter Clean Feature Scaffolding Skill

هذه المهارة توجه الوكيل البرمجي لبناء أي ميزة جديدة (`feature`) في تطبيق Flutter وفق الهيكلية النظيفة المعتمدة (Feature-First Clean Architecture).

---

## خطوات العمل المتسلسلة لبناء الميزة

### الخطوة 1: تحديد متطلبات الميزة (Feature Requirements)
1. حدد اسم الميزة بصيغة `snake_case` (مثال: `plant_catalog`, `gardening_tips`, `cart`).
2. حدد الكيانات الرئيسية (Entities) والعمليات المطلوبة (UseCases) ومصادر البيانات (DataSources).

### الخطوة 2: إنشاء هيكل المجلدات للميزة
أنشئ المجلدات التالية تحت `lib/features/[feature_name]/`:
```text
lib/features/[feature_name]/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
└── presentation/
    ├── controllers/   # أو bloc/ أو cubit/
    ├── screens/
    └── widgets/
```

### الخطوة 3: بناء طبقة النطاق (Domain Layer) أولاً
1. **Entity**: أنشئ كائن النطاق مع حقول `final` و `const constructor`:
   - خالي تماماً من مكاتب Flutter أو دوال JSON.
2. **Repository Contract**: أنشئ واجهة المستودع التجريدية (`abstract class [Feature]Repository`):
   - استخدم `Future<Either<Failure, T>>` أو نمط النتيجة المحدد.
3. **UseCases**: أنشئ UseCase مخصص لكل عملية:
   - يطبق دالة `call(...)`.
   - يحتوي اعتمادية على واجهة المستودع فقط.

### الخطوة 4: بناء طبقة البيانات (Data Layer)
1. **Model**: أنشئ نموذج البيانات الذي يمتد من أو يحوّل إلى الـ Entity:
   - يحتوي دوال `factory [Model].fromJson(Map<String, dynamic> json)` و `toJson()`.
   - دالة تحويل للكيان `toEntity()`.
2. **DataSource**: أنشئ `[Feature]RemoteDataSource` و `[Feature]LocalDataSource` (إن وجد).
3. **Repository Implementation**: نفّذ واجهة المستودع:
   - التقط أخطاء الشبكة والاتصال وحوّلها إلى كائنات `Failure`.

### الخطوة 5: بناء طبقة العرض (Presentation Layer)
1. **Controller / Cubit / Bloc**:
   - تعريف الحالات بوضوح (`Initial`, `Loading`, `Loaded`, `Error`).
   - استدعاء الـ UseCases وتحديث الحالة بناءً على النتيجة.
2. **Screen**:
   - صفحة الواجهة الكاملة مع دعم RTL والألوان والتباعد الموحد من الـ Theme.
3. **Widgets**:
   - تقسيم المكونات إلى Widgets صغيرة مع `const` لمنع إعادة البناء الزائدة.

### الخطوة 6: حقن الاعتماديات (Dependency Injection)
- تسجيل المكونات الجديدة في `service_locator` الخاص بالمشروع:
  - DataSource كـ `LazySingleton`
  - Repository كـ `LazySingleton`
  - UseCases كـ `LazySingleton`
  - Bloc / Controller كـ `Factory`

### الخطوة 7: التحقق وضمان الجودة
- تشغيل فحص الأكواد:
  ```bash
  dart analyze
  ```
- التأكد من عدم وجود أي تحذيرات أو أخطاء.
