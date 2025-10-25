import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_users_controller.dart';
import '../../../data/models/user_model.dart';
import '../../../routes/app_pages.dart';

class AdminUsersView extends GetView<AdminUsersController> {
  const AdminUsersView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manajemen Pengguna'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Get.toNamed('/admin/users/create'),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => controller.loadUsers(),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildRoleFilter(),
          Expanded(
            child: Obx(
              () => controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : _buildUserList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleFilter() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Obx(
          () => Row(
            children: [
              _filterChip('Semua', 'semua'),
              const SizedBox(width: 8),
              _filterChip('Guru', 'guru'),
              const SizedBox(width: 8),
              _filterChip('Siswa', 'siswa'),
              const SizedBox(width: 8),
              _filterChip('Orang Tua', 'orangtua'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterChip(String label, String role) {
    final isSelected = controller.selectedRole.value == role;
    return FilterChip(
      selected: isSelected,
      label: Text(label),
      onSelected: (bool selected) {
        controller.filterByRole(role);
      },
      backgroundColor: isSelected ? null : Colors.grey.shade200,
      elevation: isSelected ? 0 : 2,
    );
  }

  Widget _buildUserList() {
    if (controller.users.isEmpty) {
      return const Center(
        child: Text('Tidak ada pengguna'),
      );
    }

    return RefreshIndicator(
      onRefresh: () => controller.loadUsers(),
      child: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: controller.users.length,
        itemBuilder: (context, index) {
          final user = controller.users[index];
          return _buildUserCard(user);
        },
      ),
    );
  }

  Widget _buildUserCard(UserModel user) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getRoleColor(user.role).withOpacity(0.1),
          child: Text(
            user.nama.isNotEmpty ? user.nama[0].toUpperCase() : '?',
            style: TextStyle(
              color: _getRoleColor(user.role),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(user.nama),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(user.email),
            Text(
              'Role: ${user.role.capitalizeFirst}',
              style: TextStyle(
                color: _getRoleColor(user.role),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Switch(
              value: user.isActive,
              onChanged: (value) => controller.toggleUserStatus(user.id, value),
            ),
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => Get.toNamed(
                  Routes.ADMIN_USER_EDIT.replaceAll(':id', user.id)),
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              color: Colors.red,
              onPressed: () => _showDeleteConfirmation(user),
            ),
          ],
        ),
        isThreeLine: true,
      ),
    );
  }

  Color _getRoleColor(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return Colors.red;
      case 'guru':
        return Colors.blue;
      case 'siswa':
        return Colors.green;
      case 'orangtua':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Future<void> _showDeleteConfirmation(UserModel user) async {
    return showDialog(
      context: Get.context!,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Apakah Anda yakin ingin menghapus ${user.nama}?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              controller.deleteUser(user.id);
            },
            child: const Text(
              'Hapus',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
