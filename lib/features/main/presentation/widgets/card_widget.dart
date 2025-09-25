import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:persian_motivational/config/assets/vectors.dart';
import 'package:persian_motivational/config/enums/enums.dart';
import 'package:persian_motivational/config/extensions/extensions.dart';
import 'package:persian_motivational/config/themes/app_theme.dart';

class CardWidget extends StatelessWidget {
  final String text;
  final MotivationType type;
  const CardWidget({
    super.key,
    required this.text,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    AppThemeData themeData = AppTheme.of(context);
    double iconSize = 20;
    return Container(
      width: context.screenWidth,
      height: context.screenHeight,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: backgroundColorHandler(
          type,
          themeData: themeData,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              SvgPicture.asset(
                iconHandler(type),
                width: iconSize,
                height: iconSize,
              ),
            ],
          ),
          Text(
            text,
            style: themeData.textTheme.main.apply(
              color: foregroundColorHandler(
                type,
                themeData: themeData,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              SvgPicture.asset(
                iconHandler(type),
                width: iconSize,
                height: iconSize,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String iconHandler(MotivationType type) {
    switch (type) {
      case MotivationType.comment:
        return AppVectors.cotation;
      case MotivationType.idea:
        return AppVectors.ideaMark;
      case MotivationType.step:
        return AppVectors.heart;
      case MotivationType.question:
        return AppVectors.question;
      case MotivationType.lifeDaily:
        return AppVectors.image;
    }
  }

  Color foregroundColorHandler(
    MotivationType type, {
    required AppThemeData themeData,
  }) {
    switch (type) {
      case MotivationType.comment:
        return themeData.colorScheme.textColorScheme.textCommentColor;
      case MotivationType.idea:
        return themeData.colorScheme.textColorScheme.textIdeaColor;
      case MotivationType.step:
        return themeData.colorScheme.textColorScheme.textStepColor;
      case MotivationType.question:
        return themeData.colorScheme.textColorScheme.textQuestionColor;
      case MotivationType.lifeDaily:
        return themeData.colorScheme.textColorScheme.textWelcomeColor;
    }
  }

  Color backgroundColorHandler(
    MotivationType type, {
    required AppThemeData themeData,
  }) {
    switch (type) {
      case MotivationType.comment:
        return themeData.colorScheme.themeColorScheme.commentColor;
      case MotivationType.idea:
        return themeData.colorScheme.themeColorScheme.ideaColor;
      case MotivationType.step:
        return themeData.colorScheme.themeColorScheme.stepColor;
      case MotivationType.question:
        return themeData.colorScheme.themeColorScheme.questionColor;
      case MotivationType.lifeDaily:
        return themeData.colorScheme.themeColorScheme.welcomeColor;
    }
  }
}
