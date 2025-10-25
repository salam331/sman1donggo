import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sman1donggo/app/services/auth_service.dart';
import 'package:sman1donggo/app/models/user_model.dart';

class AuthController extends GetxController {
  final emailC = TextEditingController();
  final passwordC = TextEditingController();
  final namaC = TextEditingController();
  final selectedRole = 'siswa'.obs;
  final loading = false.obs;

  Future<void> login() async {
    try {
      loading.value = true;
      final user =
          await AuthService.to.signIn(emailC.text.trim(), passwordC.text);
      if (user != null) {
        // redirect based on role
        switch (user.role) {
          case Role.admin:
            Get.offAllNamed('/admin');
            break;
          case Role.guru:
            Get.offAllNamed('/guru');
            break;
          case Role.orangtua:
            Get.offAllNamed('/orangtua');
            break;
          default:
            Get.offAllNamed('/siswa');
        }
      } else {
        Get.snackbar(
            'Login Gagal', 'Profil pengguna tidak ditemukan di Firestore');
      }
    } catch (e) {
      Get.snackbar('Login Error', e.toString());
    } finally {
      loading.value = false;
    }
  }

  Future<void> register() async {
    try {
      loading.value = true;
      final user = await AuthService.to.signUp(
        emailC.text.trim(),
        passwordC.text,
        namaC.text.trim(),
        selectedRole.value,
      );
      if (user != null) {
        Get.snackbar('Berhasil', 'Akun berhasil dibuat');
        Get.offAllNamed('/login');
      } else {
        Get.snackbar('Register Gagal', 'Gagal membuat akun');
      }
    } catch (e) {
      Get.snackbar('Register Error', e.toString());
    } finally {
      loading.value = false;
    }
  }

  @override
  void onClose() {
    emailC.dispose();
    passwordC.dispose();
    namaC.dispose();
    super.onClose();
  }
}
