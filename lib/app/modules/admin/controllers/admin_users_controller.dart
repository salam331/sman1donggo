import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/user_model.dart';

class AdminUsersController extends GetxController {
  final _db = FirebaseFirestore.instance;
  
  final RxList<UserModel> users = <UserModel>[].obs;
  final RxBool isLoading = true.obs;
  final RxString error = ''.obs;
  final RxString selectedRole = 'semua'.obs;

  @override
  void onInit() {
    super.onInit();
    loadUsers();
  }

  Future<void> loadUsers() async {
    try {
      isLoading.value = true;
      error.value = '';

      Query query = _db.collection('users');
      
      if (selectedRole.value != 'semua') {
        query = query.where('role', isEqualTo: selectedRole.value);
      }

      final snapshot = await query.get();
      users.value = snapshot.docs
          .map((doc) => UserModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      error.value = 'Gagal memuat data pengguna: ${e.toString()}';
      Get.snackbar(
        'Error',
        'Gagal memuat data pengguna: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void filterByRole(String role) {
    selectedRole.value = role;
    loadUsers();
  }

  Future<void> deleteUser(String userId) async {
    try {
      await _db.collection('users').doc(userId).delete();
      await loadUsers();
      Get.snackbar(
        'Sukses',
        'Pengguna berhasil dihapus',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal menghapus pengguna: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> toggleUserStatus(String userId, bool isActive) async {
    try {
      await _db.collection('users').doc(userId).update({
        'isActive': isActive,
      });
      await loadUsers();
      Get.snackbar(
        'Sukses',
        'Status pengguna berhasil diperbarui',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal memperbarui status pengguna: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}