import 'package:bloc_clean_architecture/core/exceptions/custom_exception.dart';
import 'package:bloc_clean_architecture/main.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'api_error_handler.dart';

void configureInterceptors(Dio dio, BuildContext context) {
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) => handleRequest(options, handler),
      onResponse:
          (response, handler) => handleResponse(response, handler, context),
      onError: (e, handler) => handleErrorResponse(e, handler, context),
    ),
  );
  dio.options.validateStatus = (status) => status! < 600;
}

void handleRequest(RequestOptions options, RequestInterceptorHandler handler) {
  handler.next(options);
}

handleResponse(Response response, handler, BuildContext context) {
  print("============ Response Status Code ${response.statusCode}");
  print("============ Response Status Data ${response.data}");
  if (!kReleaseMode) {
    print("On Response Method Invoked ---------------------->");
  }
  try {
    if (response.statusCode == 500) {
      final error = DioException(
        requestOptions: response.requestOptions,
        error: CustomException("Internal Server Error."),
      );
      return handler.reject(error);
    }
    else {
      final responseData = response.data as Map<String, dynamic>?;
      if (isErrorResponse(response.statusCode!, responseData)) {
        final errorMessage = responseData!['error'] as String;
        print("==========  ErrorMessage = $errorMessage");
        final error = DioException(
          requestOptions: response.requestOptions,
          error: CustomException(errorMessage),
          type: DioExceptionType.unknown,
        );
        return handler.reject(error);
      }
    }
  } catch (e, s) {
    if (!kReleaseMode) {
      print("============== Error $e");
      print("============== Stack $s");
    }
    final error = DioException(
      requestOptions: response.requestOptions,
      error: CustomException("Something went wrong"),
      type: DioExceptionType.unknown,
    );
    return handler.reject(error);
  }
  handler.next(response);
}

handleErrorResponse(
  DioException e,
  ErrorInterceptorHandler handler,
  BuildContext context,
) {
  if (kDebugMode) {
    print('On Error Method Invoked ------------------->');
    print('On Error Method Invoked -------------------> ${e.message}');
  }
  /*stopLoader(navigatorKey.currentContext!);*/
  String errorMessage = '';
  BuildContext context = navigatorKey.currentContext!;

  if (e.response != null) {
    final response = e.response!;
    final statusCode = response.statusCode;
    String errorMessage = getStatusCode(statusCode!);
    if (errorMessage.isNotEmpty) {
      showErrorToast(context, errorMessage);
    }
  } else if (e.type == DioExceptionType.sendTimeout) {
    errorMessage = "Send Timeout Exception";
  } else if (e.type == DioExceptionType.receiveTimeout) {
    errorMessage = "Receive Timeout Exception";
  } else if (e.type == DioExceptionType.connectionTimeout) {
    errorMessage = "Connection Timeout Exception";
  } else if (e.type == DioExceptionType.badResponse) {
    errorMessage = "Bad Response Error";
  } else if (e.type == DioExceptionType.cancel) {
    errorMessage = "Request Cancelled Error";
  } else {
    errorMessage = "No Internet Connection";
  }

  // showErrorToast(context, errorMessage);
  // Create a custom DioException with your CustomException as the error
  print("============== errorMessage ==== $errorMessage");
  final dioError = DioException(
    requestOptions: e.requestOptions,
    error: CustomException(errorMessage), // Pass your CustomException here
    type: e.type,
    message: errorMessage,
  );
  // Reject with the custom DioException
  handler.reject(dioError);

  if (!kReleaseMode) {
    if (kDebugMode) {
      print('Error Message -------------------> $errorMessage');
    }
  }
}

getStatusCode(int statusCode) {
  String code;
  final statusCodeMap = {
    400: "Bad Response Error",
    401: "Unauthorized",
    403: "Forbidden",
    404: "Not Found",
    422: "Unprocessed Entity",
    500: "Internal Server Error",
    502: "Bad Gateway Error",
    503: "Service Unavailable",
    504: "Gateway Timeout Error",
  };

  if (statusCodeMap.containsKey(statusCode)) {
    code = statusCodeMap[statusCode]!;
  } else {
    code = '';
  }
  return code;
}
