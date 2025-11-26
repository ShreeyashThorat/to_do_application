import 'package:flutter/material.dart';
import 'package:to_do_application/core/utils/app_colors.dart';

class LoadingWidgets {
  static showLoading(BuildContext context, {bool? canPop}) {
    return showDialog(
      useSafeArea: false,
      barrierDismissible: true,
      context: context,
      builder: (context) {
        return PopScope(
          canPop: canPop ?? false,
          child: Container(
            color: Colors.black12,
            alignment: Alignment.center,
            child: Container(
              width: 100,
              height: 100,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            ),
          ),
        );
      },
    );
  }
}
