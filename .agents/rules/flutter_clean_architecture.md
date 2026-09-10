# Flutter Clean Architecture Rules

تحدد هذه القواعد متطلبات تطبيق الهيكلية النظيفة (Clean Architecture) بنظام التقسيم المعتمد على الميزات (Feature-First) في المشروع.

---

## 1. مبادئ الطبقات الثلاث (Three-Tier Separation)

### أ. طبقة النطاق (Domain Layer) - Core Business Logic
- **الموقع**: `lib/features/[feature_name]/domain/`
- **المكونات**:
  - `entities/`: كائنات بيانات غير قابلة للتغيير (Immutable)، خالية من تفاصيل الـ JSON أو الـ UI.
  - `repositories/`: واجهات تجريدية (Abstract Classes/Interfaces) تحدد عقود العمليات دون الاكتراث بكيفية جلبها.
  - `usecases/`: فئات تمثل فعلاً واحداً محدداً من أفعال النظام (Single Responsibility Principle) مع دالة `call(...)`.
- **القيود الصارمة**:
  - يمنع منعاً باتاً استيراد أي مكتبة من مكتبات الـ Flutter UI (`package:flutter/material.dart` إلخ).
  - يمنع استيراد أي ملف من طبقة `data` أو `presentation`.

### ب. طبقة البيانات (Data Layer) - Infrastructure & Storage
- **الموقع**: `lib/features/[feature_name]/data/`
- **المكونات**:
  - `datasources/`: فئات مسؤولة عن الاتصال بالإنترنت (Remote) أو التخزين المحلي (Local Cache/Database).
  - `models/`: تمثيل البيانات القادمة من الـ API أو قاعدة البيانات، ترث أو تحول إلى `Entity`، وتحتوي دوال التحويل `fromJson` و `toJson`.
  - `repositories/`: التطبيق الفعلي (Implementation) للعقود المعرفة في طبقة النطاق (`domain`).
- **القيود**:
  - التقاط الاستثناءات (`Exceptions`) القادمة من مصادر البيانات وتحويلها إلى كائنات `Failure` من طبقة النطاق.

### ج. طبقة العرض (Presentation Layer) - UI & State
- **الموقع**: `lib/features/[feature_name]/presentation/`
- **المكونات**:
  - `controllers/` أو `bloc/` أو `cubit/`: إدارة حالة الشاشة والتفاعل مع حالات الاستخدام (`UseCases`).
  - `screens/`: الشاشات الرئيسية (Pages) التي تربط الحالة بالعناصر المرئية.
  - `widgets/`: المكونات الصغيرة المخصصة لهذه الميزة وتكون غبية (Stateless / Dumb Widgets قدر الإمكان).
- **القيود**:
  - لا تتواصل طبقة العرض مباشرة مع طبقة البيانات؛ التواصل يتم حصراً عبر `UseCases` أو واجهات `Repository`.

---

## 2. نمط حالة الاستخدام (UseCase Pattern Example)

```dart
// domain/usecases/get_plants_usecase.dart
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class NoParams {
  const NoParams();
}

class GetPlantsUseCase implements UseCase<List<PlantEntity>, NoParams> {
  final PlantsRepository repository;

  const GetPlantsUseCase(this.repository);

  @override
  Future<Either<Failure, List<PlantEntity>>> call(NoParams params) {
    return repository.getPlants();
  }
}
```

---

## 3. نمط المستودع وفصل البيانات (Repository Implementation Example)

```dart
// data/repositories/plants_repository_impl.dart
class PlantsRepositoryImpl implements PlantsRepository {
  final PlantsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  const PlantsRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<PlantEntity>>> getPlants() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'لا يوجد اتصال بالإنترنت'));
    }
    try {
      final remoteData = await remoteDataSource.fetchPlants();
      return Right(remoteData.map((model) => model.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: e.toString()));
    }
  }
}
```

---

## 4. حقن الاعتماديات (Dependency Injection)
- تسجيل كافة الـ DataSources والـ Repositories والـ UseCases والـ Blocs/Controllers في ملف حقن مخصص (`service_locator.dart` أو `di.dart`) باستخدام `get_it` أو آليات الـ DI المعتمدة.
- دائماً اربط الواجهة بالتنفيذ (`registerLazySingleton<PlantsRepository>(() => PlantsRepositoryImpl(...))`).
