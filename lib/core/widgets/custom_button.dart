import 'package:bloc_clean_architecture/core/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final String btnText;
  final double? width;
  final void Function()? onPressed;
  const CustomButton({super.key, required this.btnText, this.onPressed, this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.maxFinite,
      child: MaterialButton(
        height: 40.h,
        splashColor: kGrey,
        color: kWhite,
        minWidth: double.maxFinite,
        onPressed: onPressed,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10)
        ),
        child: Text(btnText, style: TextStyle(color: kBlack, fontSize: 16.sp, fontWeight: FontWeight.w500),),
      ),
    );
  }
}
