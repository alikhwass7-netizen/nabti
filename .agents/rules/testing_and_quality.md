# Flutter Testing & Quality Assurance Rules

تحدد هذه القواعد متطلبات كتابة الاختبارات الآلية وضمان الجودة الصارمة للكود.

---

## 1. هرم الاختبارات (Testing Pyramid)

1. **اختبارات الوحدة (Unit Tests) - الأساس الأكبر**:
   - يجب اختبار جميع حالات الاستخدام (`UseCases`) والتأكد من استدعاء المستودعات بالمعاملات الصحيحة.
   - اختبار تحويل النماذج (`Models`) من وإلى JSON (`fromJson`, `toJson`).
   - اختبار منطق مستودعات البيانات (`Repositories`) ومحاكاة حالات الخطأ والنجاح.
2. **اختبارات المكونات والواجهات (Widget Tests)**:
   - اختبار تفاعل العناصر مع الحالات المختلفة (Loading State, Success State, Empty State, Error State).
   - اختبار التحقق من حقول الإدخال (Form Validation).
3. **مطابقة بنية المجلدات (Mirroring Structure)**:
   - يجب أن تطابق شجرة مجلد `test/` شجرة مجلد `lib/` تماماً:
   ```text
   lib/features/plants/domain/usecases/get_plants_usecase.dart
   test/features/plants/domain/usecases/get_plants_usecase_test.dart
   ```

---

## 2. ممارسات المحاكاة (Mocking Best Practices)

1. **استخدام مكتبة `mocktail` أو `mockito`**:
   - استخدم `mocktail` لمحاكاة الاعتماديات بدون الحاجة إلى توليد أكواد تلقائي (Code Generation).
   ```dart
   class MockPlantsRepository extends Mock implements PlantsRepository {}
   ```
2. **عزل الاختبارات (Isolation)**:
   - لا تجعل الاختبارات تعتمد على اتصالات شبكة حقيقية أو قواعد بيانات فعلية.
   - قم بإعادة تهيئة المحاكيات داخل دالة `setUp()` لكل اختبار.
3. **نمط Arrange-Act-Assert (AAA)**:
   - قسّم كود كل اختبار بوضوح:
   ```dart
   test('يجب أن يعيد قائمة النباتات بنجاح عند استدعاء المستودع', () async {
     // Arrange
     when(() => mockRepo.getPlants()).thenAnswer((_) async => const Right([tPlant]));

     // Act
     final result = await useCase(const NoParams());

     // Assert
     expect(result, const Right([tPlant]));
     verify(() => mockRepo.getPlants()).called(1);
     verifyNoMoreInteractions(mockRepo);
   });
   ```

---

## 3. سياسة انعدام التحذيرات (Zero-Warning Policy)

1. **التدقيق الثابت الإلزامي**:
   - لا يعتبر أي عمل مكتملاً إذا كان هناك أي خطأ أو تحذير في `dart analyze`.
2. **تنسيق الأكواد التلقائي**:
   - الالتزام التام بتنسيق لغة Dart الرسمي:
   ```bash
   dart format .
   ```
3. **التحقق المستمر قبل الحفظ والإيداع**:
   - تشغيل `dart analyze` وفحص ملفات الاختبار `flutter test` بانتظام.
