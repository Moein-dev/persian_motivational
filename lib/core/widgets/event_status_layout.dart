import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:persian_motivational/core/models/error_model.dart';
import 'package:persian_motivational/core/models/event_status.dart';

class EventStatusLayout<T> extends StatelessWidget {
  final EventStatus<T> status;
  final Widget onErrorStatus;
  final void Function(ErrorModel error)? onErrorListener;
  final Widget Function(BuildContext context, T? data) onCompletedStatus;
  final Widget onInitialStatus;
  final Widget onLoadingStatus;
  const EventStatusLayout({
    super.key,
    required this.status,
    required this.onCompletedStatus,
    required this.onErrorStatus,
    required this.onInitialStatus,
    required this.onLoadingStatus,
    this.onErrorListener,
  });

  @override
  Widget build(BuildContext context) {
    if (status is EventError) {
      if (onErrorListener != null) {
        onErrorListener!(status.message!);
      }
    }
    if (status is EventCompleted || status is EventNoData) {
      return StreamBuilder(
        stream: Stream.value(status),
        builder: (context, snapshot) {
          log(status.data!.toString());
          return onCompletedStatus(context, status.data);
        },
      );
    }
    if (status is EventError) {
      return onErrorStatus;
    }
    if (status is EventInitial) {
      return onInitialStatus;
    }
    if (status is EventLoading) {
      return onLoadingStatus;
    }
    return Container();
  }
}
