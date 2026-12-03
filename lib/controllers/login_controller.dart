import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
  final tempStorage = GetStorage();

  Future<void> login() async {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Email dan Password tidak boleh kosong!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (isLoading.value) return;

    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text.trim(),
          'password': passwordController.text,
        }),
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final user = responseBody['user'];

        await tempStorage.write('username', user['name']);
        await tempStorage.write('email', user['email']);
        await tempStorage.write(
          'token',
          responseBody['access_token'],
        );

        Get.snackbar(
          'Sukses',
          'Selamat Datang! ${user['name']}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // PERBAIKAN: Arahkan ke '/main' agar Dashboard + Floating Navbar tampil bersamaan
        Get.offAllNamed('/main');
      } else {
        final message = responseBody['message'] ??
            'Login gagal. Periksa email dan password Anda.';

        Get.snackbar(
          'Error',
          'Login Gagal! $message',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint('Login error: $e');

      Get.snackbar(
        'Error',
        'Terjadi kesalahan koneksi ke server.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}