import 'package:equatable/equatable.dart';

class QuizOption extends Equatable {
  final String labelAr;
  final String labelEn;
  final String value;
  final String iconName;

  const QuizOption({
    required this.labelAr,
    required this.labelEn,
    required this.value,
    required this.iconName,
  });

  @override
  List<Object?> get props => [labelAr, labelEn, value, iconName];
}

class QuizQuestionEntity extends Equatable {
  final int id;
  final String questionAr;
  final String questionEn;
  final String subtitleAr;
  final String subtitleEn;
  final List<QuizOption> options;

  const QuizQuestionEntity({
    required this.id,
    required this.questionAr,
    required this.questionEn,
    required this.subtitleAr,
    required this.subtitleEn,
    required this.options,
  });

  @override
  List<Object?> get props => [
    id,
    questionAr,
    questionEn,
    subtitleAr,
    subtitleEn,
    options,
  ];
}
