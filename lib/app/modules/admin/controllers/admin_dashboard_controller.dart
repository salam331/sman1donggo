import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminDashboardController extends GetxController {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  final totalGuru = 0.obs;
  final totalSiswa = 0.obs;
  final totalKelas = 0.obs;
  final totalPengumuman = 0.obs;
  final isLoading = true.obs;
  final error = ''.obs;
  @override
  void onInit() {
    super.onInit();
    loadDashboardData();
  }

  Future<void> loadDashboardData() async {
    try {
      isLoading.value = true;
      error.value = '';

      // Load total students
      final studentsSnapshot = await _db
          .collection('users')
          .where('role', isEqualTo: 'siswa')
          .count()
          .get();
      totalSiswa.value = studentsSnapshot.count ?? 0;

      // Load total teachers
      final teachersSnapshot = await _db
          .collection('users')
          .where('role', isEqualTo: 'guru')
          .count()
          .get();
      totalGuru.value = teachersSnapshot.count ?? 0;

      // Load total classes
      final classesSnapshot = await _db.collection('kelas').count().get();
      totalKelas.value = classesSnapshot.count ?? 0;

      // Load total announcements
      final announcementsSnapshot =
          await _db.collection('pengumuman').count().get();
      totalPengumuman.value = announcementsSnapshot.count ?? 0;
    } catch (e) {
      error.value = 'Gagal memuat data: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Gagal memuat data dashboard: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void refreshData() {
    loadDashboardData();
  }

  Future<void> logout() async {
    try {
      await _auth.signOut();
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal logout: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
