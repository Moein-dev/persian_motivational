import 'package:persian_motivational/features/main/data/models/cylcle_life_model.dart';
import 'package:persian_motivational/features/main/domain/entities/motivation_entity.dart';

class MotivationModel extends MotivationEntity {
  const MotivationModel({
    super.steps,
    super.comments,
    super.questions,
    super.ideas,
    super.daily,
  });

  factory MotivationModel.fromJson(Map<String, dynamic> json) => MotivationModel(
        steps: json["steps"] == null
            ? []
            : List<CycleLife>.from(
                json["steps"]!.map((x) => CycleLife.fromJson(x))),
        comments: json["comments"] == null
            ? []
            : List<String>.from(json["comments"]!.map((x) => x)),
        questions: json["questions"] == null
            ? []
            : List<String>.from(json["questions"]!.map((x) => x)),
        ideas: json["ideas"] == null
            ? []
            : List<String>.from(json["ideas"]!.map((x) => x)),
        daily: json["daily"] == null
            ? []
            : List<CycleLife>.from(
                json["daily"]!.map((x) => CycleLife.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "steps": steps == null
            ? []
            : List<dynamic>.from(steps!.map((x) => x.toJson())),
        "comments":
            comments == null ? [] : List<dynamic>.from(comments!.map((x) => x)),
        "questions": questions == null
            ? []
            : List<dynamic>.from(questions!.map((x) => x)),
        "ideas": ideas == null ? [] : List<dynamic>.from(ideas!.map((x) => x)),
        "daily": daily == null
            ? []
            : List<dynamic>.from(daily!.map((x) => x.toJson())),
      };

  @override
  List<Object?> get props => [
        steps,
        comments,
        questions,
        ideas,
        daily,
      ];
}
