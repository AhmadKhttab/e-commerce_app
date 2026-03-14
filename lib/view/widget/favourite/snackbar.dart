import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';

class CustomSnackBar {
  static void show(String message, IconData icon) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // ✅ انتظر قليلاً حتى يثبت الـ Overlay
      await Future.delayed(const Duration(milliseconds: 50));

      if (Get.overlayContext == null) return;

      if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();

      Get.rawSnackbar(
        messageText: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
        backgroundColor: colorApp.primary,
        borderRadius: 12,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
        animationDuration: const Duration(milliseconds: 400),
        isDismissible: true,
      );
    });
  }
}
