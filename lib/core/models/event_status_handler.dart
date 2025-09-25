import 'package:flutter/material.dart';
import 'package:persian_motivational/core/models/data_state.dart';
import 'package:persian_motivational/core/models/error_model.dart';
import 'package:persian_motivational/core/models/event_status.dart';

class StatusHandler {
  static EventStatus<T> getStatus<T>(
    DataState<T> dataState, {
    Function(T? data)? onSuccess,
    Function(ErrorModel data)? onError,
  }) {
    if (dataState is DataSuccess) {
      if (onSuccess != null) {
        onSuccess(dataState.data);
      }
      return EventCompleted<T>(dataState.data as T);
    } else {
      if (onError != null) {
        onError(dataState.error!);
      }
      return EventError<T>(message: dataState.error!);
    }
  }

  static void of<T>(
    EventStatus<T> status, {
    void Function(T? data)? onResolve,
    void Function(ErrorModel error)? onError,
    VoidCallback? onLoading,
    VoidCallback? onInitial,
    VoidCallback? onCompleted,
  }) {
    if (status is EventCompleted && onResolve != null) {
      onResolve(status.data);
    }
    if (status is EventError && onError != null) {
      onError(status.message!);
    }
    if (status is EventLoading && onLoading != null) {
      onLoading();
    }
    if (status is EventInitial && onInitial != null) {
      onInitial();
    }
    if ((status is EventCompleted || status is EventError) &&
        onCompleted != null) {
      onCompleted();
    }
  }
}
