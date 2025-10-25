import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/user_model.dart';

class AdminUserEditController extends GetxController {
  final _db = FirebaseFirestore.instance;
  
  final formKey = GlobalKey<FormState>();
  final isLoading = false.obs;
  final selectedRole = ''.obs;
  final userId = ''.obs;
  final userDoc = Rxn<UserModel>();

  // Form fields
  final namaController = TextEditingController();
  final emailController = TextEditingController();
  final nipController = TextEditingController();
  final nisController = TextEditingController();
  final kelasController = TextEditingController();
  final alamatController = TextEditingController();
  final noTelpController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    // Get user ID from route parameter
    userId.value = Get.parameters['id'] ?? '';
    if (userId.value.isNotEmpty) {
      loadUserData();
    } else {
      Get.back();
    }
  }

  @override
  void onClose() {
    namaController.dispose();
    emailController.dispose();
    nipController.dispose();
    nisController.dispose();
    kelasController.dispose();
    alamatController.dispose();
    noTelpController.dispose();
    super.onClose();
  }

  Future<void> loadUserData() async {
    try {
      isLoading.value = true;
      
      final docSnapshot = await _db.collection('users').doc(userId.value).get();
      if (!docSnapshot.exists) {
        Get.back();
        Get.snackbar(
          'Error',
          'Pengguna tidak ditemukan',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      final userData = UserModel.fromFirestore(docSnapshot);
      userDoc.value = userData;

      // Populate form fields
      namaController.text = userData.nama;
      emailController.text = userData.email;
      selectedRole.value = userData.role;
      nipController.text = userData.nip ?? '';
      nisController.text = userData.nis ?? '';
      kelasController.text = userData.kelas ?? '';
      alamatController.text = userData.alamat ?? '';
      noTelpController.text = userData.noTelp ?? '';

    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal memuat data pengguna: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateUser() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      // Update user data in Firestore
      final updatedUser = userDoc.value?.copyWith(
        nama: namaController.text,
        role: selectedRole.value,
        nip: selectedRole.value == 'guru' ? nipController.text : null,
        nis: selectedRole.value == 'siswa' ? nisController.text : null,
        kelas: selectedRole.value == 'siswa' ? kelasController.text : null,
        alamat: alamatController.text,
        noTelp: noTelpController.text,
        updatedAt: DateTime.now(),
      );

      if (updatedUser != null) {
        await _db
            .collection('users')
            .doc(userId.value)
            .update(updatedUser.toMap());

        Get.snackbar(
          'Sukses',
          'Data pengguna berhasil diperbarui',
          snackPosition: SnackPosition.BOTTOM,
        );

        Get.back();
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal memperbarui data pengguna: ${e.toString()}',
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

  void updateRole(String role) {
    selectedRole.value = role;
    // Reset role-specific fields
    nipController.clear();
    nisController.clear();
    kelasController.clear();
  }
}