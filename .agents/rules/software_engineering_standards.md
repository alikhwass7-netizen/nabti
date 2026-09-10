# Software Engineering Standards & Best Practices

تحدد هذه القواعد المبادئ الهندسية الصارمة لكتابة كود برمجي نظيف، آمن، وقابل للصيانة والاختبار وفق معايير هندسة البرمجيات العالمية (SOLID & Clean Code).

---

## 1. تطبيق مبادئ SOLID الخمسة في Dart

1. **S - مبدأ المسؤولية الواحدة (Single Responsibility Principle - SRP)**:
   - يجب أن يكون لكل فئة (Class) أو دالة سبب واحد فقط للتغيير.
   - لا تجعل فئة الـ Widget مسؤولة عن جلب البيانات أو تخزينها محلياً أو إجراء عمليات التحقق المعقدة.
2. **O - مبدأ الانفتاح والإغلاق (Open/Closed Principle - OCP)**:
   - يجب أن تكون الوحدات البرمجية مفتوحة للتوسيع ومغلقة أمام التعديل المباشر.
   - استخدم التجريد والواجهات (`abstract class`) لتتيح إضافة سلوكيات جديدة (مثل إضافة طريقة دفع جديدة أو مزود بيانات جديد) دون تعديل الكود الأصلي.
3. **L - مبدأ استبدال لسكوف (Liskov Substitution Principle - LSP)**:
   - أي فئة فرعية يجب أن تكون قادرة على استبدال فئتها الأساسية دون كسر منطق النظام أو رمي استثناءات غير متوقعة.
4. **I - مبدأ فصل الواجهات (Interface Segregation Principle - ISP)**:
   - لا تجبر أي فئة على تنفيذ دوال أو واجهات لا تحتاجها.
   - قسّم الواجهات الكبيرة المعقدة إلى واجهات صغيرة ومحددة الهدف (Role Interfaces).
5. **D - مبدأ عكس التبعية (Dependency Inversion Principle - DIP)**:
   - يجب أن تعتمد الوحدات عالية المستوى على التجريدات (Abstractions)، وليس على التنفيذات الملموسة (Concretions).
   - احقن الاعتماديات عبر الـ Constructors بدلاً من إنشائها داخل الفئات باستخدام `new` مباشرة.

---

## 2. معالجة الأخطاء الوظيفية (Functional Error Handling)

1. **الابتعاد عن رمي الاستثناءات العشوائية في منطق العمل**:
   - لا ترمِ `Exception` عشوائي ليصل إلى الواجهة مسبباً شاشة حمراء للمستخدم.
   - عرّف تسلسلاً هرمياً واضحاً للإخفاقات (`Failures`) في طبقة النطاق:
   ```dart
   abstract class Failure {
     final String message;
     final int? code;
     const Failure(this.message, {this.code});
   }
   class ServerFailure extends Failure {
     const ServerFailure({super.message = 'حدث خطأ في الخادم', super.code});
   }
   class NetworkFailure extends Failure {
     const NetworkFailure({super.message = 'يرجى التحقق من اتصالك بالإنترنت', super.code});
   }
   class CacheFailure extends Failure {
     const CacheFailure({super.message = 'فشل استرجاع البيانات المحفوظة', super.code});
   }
   ```
2. **استخدام نمط النتيجة (Result / Either Pattern)**:
   - الدوال في الـ Repositories والـ UseCases ترجع `Result<T>` أو `Either<Failure, T>` لتمثيل النجاح أو الفشل بصورة صريحة دون كسر تسلسل التنفيذ.

---

## 3. نماذج البيانات غير القابلة للتغيير (Immutable Data Models)

1. **كافة الحقول `final`**:
   - كل الـ Entities والـ Models يجب أن تكون غير قابلة للتغيير تماماً (Immutable).
2. **المقارنة بالقيمة (Value Equality)**:
   - استخدم حزمة `equatable` أو قم بتجاوز `operator ==` و `hashCode` لمقارنة الكائنات بناءً على قيمها وليس مراجعها في الذاكرة.

---

## 4. الأمان والحماية (Security & Clean Secret Management)

1. **حظر المفاتيح السرية (Zero Hardcoded Secrets)**:
   - يمنع منعاً باتاً كتابة API Keys أو Tokens أو كلمات مرور داخل ملفات الكود المصدرية.
   - استخدم متغيرات البيئة عبر `.env` بالاعتماد على `flutter_dotenv` أو خيارات `--dart-define`.
2. **التخزين الآمن (Secure Storage)**:
   - البيانات الحساسة مثل رموز الجلسات (JWT Tokens) يجب حفظها في الـ Keychain / Keystore باستخدام `flutter_secure_storage` وليس في `SharedPreferences` العادي غير المشفر.

---

## 5. نظافة الكود وتسمية الملفات (Naming Conventions & Clean Code)

1. **تسمية الملفات**:
   - استخدم `snake_case` لجميع أسماء الملفات والمجلدات (`plant_details_screen.dart`).
2. **تسمية الكلاسات والأنواع**:
   - استخدم `PascalCase` للكلاسات والـ Enums و الـ Extensions (`PlantRepositoryImpl`).
3. **تسمية المتغيرات والدوال**:
   - استخدم `camelCase` للمتغيرات والمعاملات والدوال (`getPlantById()`).
4. **تجنب التكرار (DRY - Don't Repeat Yourself)**:
   - استخرج المكونات البرمجية والمنطق المتكرر في دوال مساعدة أو Extensions مستقلة.
