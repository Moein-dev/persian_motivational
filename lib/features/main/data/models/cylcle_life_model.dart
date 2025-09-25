import 'package:persian_motivational/config/extensions/extensions.dart';

class CycleLife {
    final Duration? duration;
    final String? text;

    CycleLife({
        this.duration,
        this.text,
    });

    factory CycleLife.fromJson(Map<String, dynamic> json) => CycleLife(
        duration: (json["duration"] as String).timeDuration,
        text: json["text"],
    );

    Map<String, dynamic> toJson() => {
        "duration": duration,
        "text": text,
    };
}