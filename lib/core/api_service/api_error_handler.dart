import 'package:bloc_clean_architecture/core/constants/toasts.dart';
import 'package:bloc_clean_architecture/main.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

String getErrorMessage(DioException e) {
  final context = navigatorKey.currentContext!;
  switch (e.type) {
    case DioExceptionType.sendTimeout:
      return "Send Timeout Exception";
    case DioExceptionType.receiveTimeout:
      return "Receive Timeout Exception";
    case DioExceptionType.connectionTimeout:
      return "Connection Timeout Exception";
    case DioExceptionType.badResponse:
      return "Bad Response Error";
    case DioExceptionType.cancel:
      return "Request Cancelled Error";
    default:
      return "No Internet Connection";
  }
}

Future<void> handleUnauthorizedResponse(BuildContext context) async {
  showToast(context, 'Unauthorized', toastType: ToastificationType.error);
  // await clearAppData();
  // context.go(signInRoute);
}

bool isErrorResponse(int statusCode, Map<String, dynamic>? responseData) {
  return statusCode != 200 &&
      statusCode != 201 &&
      responseData != null &&
      responseData.containsKey('error');
}

void showErrorToast(BuildContext context, String message) {
  showToast(context, message, toastType: ToastificationType.error);
}
