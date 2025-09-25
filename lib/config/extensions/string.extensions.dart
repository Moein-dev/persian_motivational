part of "extensions.dart";

extension StringExtensions on String {
  Duration get timeDuration {
    List<String> timeComponents = split(':');
    int hours = int.parse(timeComponents[0]);

    DateTime startTime = DateTime(0, 1, 1, hours, 0);
    Duration duration = Duration(
      days: 0,
      hours: startTime.hour,
      minutes: startTime.minute,
    );
    return duration;
  }
}
