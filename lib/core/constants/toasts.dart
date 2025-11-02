import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';
import 'colors.dart';
import 'miscellaneous.dart';
import 'responsive_manager.dart';

// Add these variables at the top of your file or in a global state management class
ToastificationItem? _currentToast;
bool _isToastVisible = false;

Future<void> showToast(BuildContext context, String title,
    {ToastificationType? toastType, Duration? toastCloseDuration}) async {

  // Prevent multiple toasts from stacking
  if (_isToastVisible) {
    await dismissCurrentToast();
  }

  Color shadowColor;
  switch (toastType) {
    case ToastificationType.error:
      shadowColor = kRed.withOpacity(0.3);
      break;
    case ToastificationType.info:
      shadowColor = kPrimaryColor.withOpacity(0.5);
      break;
    case ToastificationType.warning:
      shadowColor = kPrimaryColor.withOpacity(0.5);
      break;
    default:
      shadowColor = kGreen.withOpacity(0.5);
  }

  // Ensure all previous toasts are dismissed before showing new one
  toastification.dismissAll();

  // Small delay to ensure cleanup is complete
  await Future.delayed(Duration(milliseconds: 50));

  if (!context.mounted) return;

  _isToastVisible = true;

  _currentToast = toastification.show(
    context: context,
    title: Text(
      title,
      maxLines: 4,
    ),
    autoCloseDuration: toastCloseDuration ?? kToastCloseDuration,
    alignment: Alignment.bottomCenter,
    animationDuration: kToastAnimationDuration,
    borderRadius: BorderRadius.circular(8),
    type: toastType ?? ToastificationType.success,
    style: ToastificationStyle.fillColored,
    boxShadow: [
      BoxShadow(
        color: shadowColor,
        blurRadius: 5, // was 10
        spreadRadius: 2, // was 5
      ),
    ],
    closeButtonShowType: CloseButtonShowType.none,
    margin: EdgeInsets.symmetric(
        horizontal: 20.w,
        vertical: 10.h),
    padding: EdgeInsets.symmetric(
        horizontal: 20.w,
        vertical: 10.h),
    progressBarTheme: ProgressIndicatorThemeData(
        color: kWhite, linearTrackColor: kWhite.withOpacity(0.5)),
    // applyBlurEffect: true,
    callbacks: ToastificationCallbacks(
      onTap: (toastItem) => dismissCurrentToast(),
      onCloseButtonTap: (toastItem) => dismissCurrentToast(),
      onAutoCompleteCompleted: (toastItem) {
        _isToastVisible = false;
        _currentToast = null;
      },
      onDismissed: (toastItem) {
        _isToastVisible = false;
        _currentToast = null;
      },
    ),
  );
}

Future<void> dismissCurrentToast() async {
  if (_currentToast != null && _isToastVisible) {
    // _currentToast!.dismiss();
    _currentToast = null;
    _isToastVisible = false;

    // Wait for dismissal animation to complete
    await Future.delayed(kToastAnimationDuration + Duration(milliseconds: 50));
  }
}

// Helper function to check if toast is visible
bool get isToastVisible => _isToastVisible;