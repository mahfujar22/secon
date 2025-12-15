import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showCustomSnackbar({
  required String message,
  required bool isSuccess,
  String title = '',
}) {
  Get.showSnackbar(
    GetSnackBar(
      titleText: Text(
        title.isEmpty ? (isSuccess ? "Success" : "Failed") : title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Colors.white,
        ),
      ),
      messageText: Text(
        message,
        style: const TextStyle(fontSize: 14, color: Colors.white),
      ),
      backgroundColor: isSuccess ? Colors.green.shade600 : Colors.red.shade600,
      icon: Icon(
        isSuccess ? Icons.check_circle : Icons.error,
        color: Colors.white,
      ),
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      snackPosition: SnackPosition.TOP,
      isDismissible: true,
    ),
  );
}
