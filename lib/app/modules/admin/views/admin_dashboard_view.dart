import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_dashboard_controller.dart';
import '../../../widgets/stat_card.dart';

class AdminDashboardView extends GetView<AdminDashboardController> {
  const AdminDashboardView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Admin'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => controller.logout(),
          ),
        ],
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: () => controller.loadDashboardData(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Selamat Datang, Admin',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          IconButton(
                            icon: const Icon(Icons.refresh),
                            onPressed: controller.refreshData,
                            tooltip: 'Perbarui Data',
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return GridView.count(
                            crossAxisCount: constraints.maxWidth > 600 ? 4 : 2,
                            crossAxisSpacing: 16.0,
                            mainAxisSpacing: 16.0,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            children: [
                              StatCard(
                                title: 'Total Guru',
                                value: controller.totalGuru.toString(),
                                icon: Icons.school,
                                color: Colors.blue,
                                onTap: () => Get.toNamed('/admin/users'),
                              ),
                              StatCard(
                                title: 'Total Siswa',
                                value: controller.totalSiswa.toString(),
                                icon: Icons.people,
                                color: Colors.green,
                                onTap: () => Get.toNamed('/admin/users'),
                              ),
                              StatCard(
                                title: 'Total Kelas',
                                value: controller.totalKelas.toString(),
                                icon: Icons.class_,
                                color: Colors.orange,
                                onTap: () => Get.toNamed('/admin/classes'),
                              ),
                              StatCard(
                                title: 'Pengumuman',
                                value: controller.totalPengumuman.toString(),
                                icon: Icons.campaign,
                                color: Colors.purple,
                                onTap: () =>
                                    Get.toNamed('/admin/announcements'),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Menu Utama',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.blue.withOpacity(0.1),
                                child: const Icon(Icons.people,
                                    color: Colors.blue),
                              ),
                              title: const Text('Manajemen Pengguna'),
                              subtitle: const Text(
                                  'Kelola data guru, siswa, dan orang tua'),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => Get.toNamed('/admin/users'),
                            ),
                            const Divider(),
                            ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.orange.withOpacity(0.1),
                                child: const Icon(Icons.class_,
                                    color: Colors.orange),
                              ),
                              title: const Text('Manajemen Kelas'),
                              subtitle:
                                  const Text('Kelola data kelas dan jadwal'),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => Get.toNamed('/admin/classes'),
                            ),
                            const Divider(),
                            ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.purple.withOpacity(0.1),
                                child: const Icon(Icons.campaign,
                                    color: Colors.purple),
                              ),
                              title: const Text('Pengumuman'),
                              subtitle: const Text(
                                  'Buat dan kelola pengumuman sekolah'),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => Get.toNamed('/admin/announcements'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (controller.error.value.isNotEmpty)
                        Card(
                          color: Colors.red.shade50,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Icon(Icons.error_outline,
                                    color: Colors.red.shade700),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Text(
                                    controller.error.value,
                                    style: TextStyle(
                                      color: Colors.red.shade700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed('/admin/announcements/create'),
        child: const Icon(Icons.add),
        tooltip: 'Buat Pengumuman Baru',
      ),
    );
  }
}
