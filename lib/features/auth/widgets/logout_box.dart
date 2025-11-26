import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/utils/app_colors.dart';
import 'package:to_do_application/widgets/custom_elevated_btn.dart';

import '../providers/auth_providers.dart';

Future logoutBox(BuildContext context) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.0)),
        backgroundColor: Colors.white,
        title: const Text('Are you sure you want to log out?'),
        titleTextStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
        content: Text("You’ll need to log in again to continue using the app."),
        contentTextStyle: const TextStyle(
          fontSize: 16,
          color: Colors.black,
          fontWeight: FontWeight.w400,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actionsPadding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
        actions: [
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: CustomElevatedButton(
                    elevation: 0,
                    onPress: () {
                      Navigator.pop(context);
                    },
                    buttonContent: const Text(
                      "No",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: Consumer(
                    builder: (context, ref, child) {
                      return CustomElevatedButton(
                        buttonColor: Colors.white,
                        elevation: 0,
                        onPress: () async {
                          final authVM = ref.read(authProvider.notifier);
                          await authVM.logout();
                        },
                        border: BorderSide(
                          width: 1,
                          color: AppColors.primaryColor,
                        ),
                        buttonContent: Text(
                          "Yes",
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}
