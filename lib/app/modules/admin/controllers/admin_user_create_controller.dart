import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../data/models/user_model.dart';

class AdminUserCreateController extends GetxController {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  
  final formKey = GlobalKey<FormState>();
  final isLoading = false.obs;
  final selectedRole = 'siswa'.obs;

  // Form fields
  final namaController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nipController = TextEditingController();
  final nisController = TextEditingController();
  final kelasController = TextEditingController();
  final alamatController = TextEditingController();
  final noTelpController = TextEditingController();

  @override
  void onClose() {
    namaController.dispose();
    emailController.dispose();
    passwordController.dispose();
    nipController.dispose();
    nisController.dispose();
    kelasController.dispose();
    alamatController.dispose();
    noTelpController.dispose();
    super.onClose();
  }

  void updateRole(String role) {
    selectedRole.value = role;
    // Reset field controllers based on role
    nipController.clear();
    nisController.clear();
    kelasController.clear();
  }

  Future<void> createUser() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      // Create user in Firebase Auth
      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      final String userId = userCredential.user!.uid;

      // Create user model
      final user = UserModel(
        id: userId,
        email: emailController.text,
        nama: namaController.text,
        role: selectedRole.value,
        nip: selectedRole.value == 'guru' ? nipController.text : null,
        nis: selectedRole.value == 'siswa' ? nisController.text : null,
        kelas: selectedRole.value == 'siswa' ? kelasController.text : null,
        alamat: alamatController.text,
        noTelp: noTelpController.text,
      );

      // Save user data to Firestore
      await _db.collection('users').doc(userId).set(user.toMap());

      Get.snackbar(
        'Sukses',
        'Pengguna berhasil ditambahkan',
        snackPosition: SnackPosition.BOTTOM,
      );

      // Navigate back to users list
      Get.back();
    } on FirebaseAuthException catch (e) {
      String message = '';
      switch (e.code) {
        case 'weak-password':
          message = 'Password terlalu lemah';
          break;
        case 'email-already-in-use':
          message = 'Email sudah terdaftar';
          break;
        case 'invalid-email':
          message = 'Email tidak valid';
          break;
        default:
          message = 'Terjadi kesalahan: ${e.message}';
      }
      Get.snackbar(
        'Error',
        message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Terjadi kesalahan: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
    } finally {
      isLoading.value = false;
    }
  }

  String? validateRequired(String? value, String field) {
    if (value == null || value.isEmpty) {
      return '$field tidak boleh kosong';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email tidak boleh kosong';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Email tidak valid';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong';
    }
    if (value.length < 6) {
      return 'Password minimal 6 karakter';
    }
    return null;
  }
}