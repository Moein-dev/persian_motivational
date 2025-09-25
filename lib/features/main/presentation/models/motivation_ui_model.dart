import 'package:persian_motivational/config/enums/enums.dart';

class MotivationUIModel {
  final MotivationType type;
  final String text;
  final Duration? duration;

  MotivationUIModel({
    required this.type,
    required this.text,
    this.duration,
  });
}
