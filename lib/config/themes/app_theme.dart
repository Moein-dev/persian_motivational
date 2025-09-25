import 'package:flutter/material.dart';
import 'package:persian_motivational/config/assets/fonts.dart';

part "theme_data.dart";
part "color_scheme.dart";
part "text_theme.dart";

class AppTheme {
  static AppThemeData of(BuildContext context) {
    return const AppThemeData(
      colorScheme: AppColorScheme(
        themeColorScheme: ThemeColorScheme(
          stepColor: MaterialColor(0xff2E363C, {}),
          commentColor: MaterialColor(0xffB8B7EB, {}),
          questionColor: MaterialColor(0xffEBB7E3, {}),
          ideaColor: MaterialColor(0xffD7EBB7, {}),
          welcomeColor: MaterialColor(0xffEBDEB7, {}),
        ),
        textColorScheme: TextColorScheme(
          textStepColor: MaterialColor(0xffFFFFFF, {}),
          textCommentColor: MaterialColor(0xff7371D0, {}),
          textQuestionColor: MaterialColor(0xffC571B8, {}),
          textIdeaColor: MaterialColor(0xff97BA5E, {}),
          textWelcomeColor: MaterialColor(0xffC4AE6C, {}),
        ),
      ),
      textTheme: AppTextTheme(
        main: TextStyle(
          fontSize: 18,
          color: Colors.white,
          fontFamily: AppFonts.lalezar,
        ),
      ),
    );
  }
}
