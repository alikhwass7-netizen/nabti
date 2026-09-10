---
name: flutter-quality-gate
description: >-
  Runs full verification, static analysis, code formatting checks, and test execution for Flutter projects to ensure zero warnings and strict quality compliance before finishing tasks or committing code. Use this skill whenever the user asks to test, verify, analyze, or check code quality in the Flutter project.
---

# Flutter Quality Gate Skill

هذه المهارة تضمن تطبيق بوابة الجودة الصارمة (Quality Gate) على مشروع Flutter قبل اعتماد أي كود أو إنهاء المهام البرمجية.

---

## خطوات فحص الجودة الإلزامية

### الخطوة 1: فحص التنسيق القياسي (Code Formatting)
قم بالتحقق من مطابقة الأكواد للتنسيق الرسمي للغة Dart:
```bash
dart format --output=none --set-exit-if-changed .
```
- إذا نتجت أي ملفات غير منسقة، قم بتطبيق التنسيق تلقائياً:
```bash
dart format .
```

### الخطوة 2: التحليل الثابت الشامل (Static Code Analysis)
قم بتشغيل محلل الأكواد للتأكد من عدم وجود أي أخطاء، تحذيرات، أو تنبيهات غير معالجة:
```bash
dart analyze
```
- **المعيار الإلزامي**: يجب أن تكون النتيجة `No issues found!`.
- في حال وجود أي ملاحظات، يجب فحصها وإصلاحها فوراً أو استخدام `dart fix --apply` للإصلاحات التلقائية المدعومة.

### الخطوة 3: تشغيل الاختبارات الآلية (Automated Tests)
قم بتشغيل جميع اختبارات الوحدة والواجهات:
```bash
flutter test
```
- التأكد من نجاح جميع حالات الاختبار بنسبة 100%.
- في حال فشل أي اختبار، يجب الرجوع إلى سبب الفشل وتصحيحه قبل الإغلاق.

### الخطوة 4: فحص حزم الاعتماديات (Dependencies Health)
التأكد من خلو ملفات `pubspec.yaml` من التضارب:
```bash
flutter pub get
```

---

## تقرير الجودة
بعد إتمام الخطوات الأربع، يجب إصدار ملخص يوضح:
- حالة التحليل الثابت (`dart analyze`): (ناجح/فاشل)
- حالة التنسيق (`dart format`): (مطابق/تم تصحيحه)
- عدد الاختبارات التي تم اجتيازها في `flutter test`
