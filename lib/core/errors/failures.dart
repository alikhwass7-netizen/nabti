import 'package:equatable/equatable.dart';

/// Base Failure class for Clean Architecture functional error handling
abstract class Failure extends Equatable {
  final String message;
  final int? code;

  const Failure({required this.message, this.code});

  @override
  List<Object?> get props => [message, code];
}

class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'فشل في حفظ أو استرجاع البيانات المحلية',
    super.code,
  });
}

class AssetNotFoundFailure extends Failure {
  const AssetNotFoundFailure({
    super.message = 'لم يتم العثور على ملف البيانات المحلي',
    super.code,
  });
}

class ParseFailure extends Failure {
  const ParseFailure({
    super.message = 'خطأ في معالجة بيانات النباتات',
    super.code,
  });
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure({super.message = 'حدث خطأ غير متوقع', super.code});
}
