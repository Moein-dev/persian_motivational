import 'package:equatable/equatable.dart';
import 'package:persian_motivational/features/main/data/models/cylcle_life_model.dart';

abstract class MotivationEntity extends Equatable {
  final List<CycleLife>? steps;
  final List<String>? comments;
  final List<String>? questions;
  final List<String>? ideas;
  final List<CycleLife>? daily;

  const MotivationEntity({
    required this.steps,
    required this.comments,
    required this.questions,
    required this.ideas,
    required this.daily,
  });
}
