import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persian_motivational/config/themes/app_theme.dart';
import 'package:persian_motivational/core/services/locator.dart';
import 'package:persian_motivational/core/widgets/event_status_layout.dart';
import 'package:persian_motivational/features/main/presentation/bloc/main_bloc.dart';
import 'package:persian_motivational/features/main/presentation/widgets/card_widget.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  void initState() {
    locator<MainBloc>().add(
      GetMotivationsEvent(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    AppThemeData themeData = AppTheme.of(context);
    return Scaffold(
      backgroundColor: themeData.colorScheme.themeColorScheme.stepColor,
      body: BlocBuilder<MainBloc, MainState>(
        builder: (context, state) {
          return EventStatusLayout(
            status: state.motivations,
            onCompletedStatus: (context, data) {
              int randomShow = Random().nextInt(data!.length);
              return CardWidget(
                text: data[randomShow].text,
                type: data[randomShow].type,
                
              );
            },
            onErrorStatus: const SizedBox(),
            onInitialStatus: const SizedBox(),
            onLoadingStatus: Center(
              child: CircularProgressIndicator(
                color: themeData.colorScheme.textColorScheme.textStepColor,
              ),
            ),
          );
        },
      ),
    );
  }


}
