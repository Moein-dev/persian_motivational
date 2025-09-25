part of "app_theme.dart";

class AppColorScheme {
  final ThemeColorScheme themeColorScheme;
  final TextColorScheme textColorScheme;
  const AppColorScheme({
    required this.themeColorScheme,
    required this.textColorScheme,
  });
}

class ThemeColorScheme {
  final MaterialColor stepColor;
  final MaterialColor commentColor;
  final MaterialColor questionColor;
  final MaterialColor ideaColor;
  final MaterialColor welcomeColor;

  const ThemeColorScheme({
    required this.stepColor,
    required this.commentColor,
    required this.questionColor,
    required this.ideaColor,
    required this.welcomeColor,
  });
}

class TextColorScheme {
  final MaterialColor textStepColor;
  final MaterialColor textCommentColor;
  final MaterialColor textQuestionColor;
  final MaterialColor textIdeaColor;
  final MaterialColor textWelcomeColor;

  const TextColorScheme({
    required this.textStepColor,
    required this.textCommentColor,
    required this.textQuestionColor,
    required this.textIdeaColor,
    required this.textWelcomeColor,
  });
}
