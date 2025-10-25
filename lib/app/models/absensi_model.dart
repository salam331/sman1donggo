import 'package:cloud_firestore/cloud_firestore.dart';

enum StatusKehadiran { hadir, izin, sakit, alfa }

class AbsensiModel {
  final String idAbsen;
  final String idSiswa;
  final String idGuru;
  final String idKelas;
  final String mataPelajaran;
  final StatusKehadiran status;
  final String? keterangan;
  final DateTime tanggal;
  
  AbsensiModel({
    required this.idAbsen,
    required this.idSiswa,
    required this.idGuru,
    required this.idKelas,
    required this.mataPelajaran,
    required this.status,
    this.keterangan,
    required this.tanggal,
  });

  factory AbsensiModel.fromMap(Map<String, dynamic> map, String id) {
    return AbsensiModel(
      idAbsen: id,
      idSiswa: map['siswa_id'] ?? '',
      idGuru: map['guru_id'] ?? '',
      idKelas: map['kelas_id'] ?? '',
      mataPelajaran: map['mata_pelajaran'] ?? '',
      status: _stringToStatusKehadiran(map['status'] ?? 'alfa'),
      keterangan: map['keterangan'],
      tanggal: map['tanggal'] != null 
          ? (map['tanggal'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'siswa_id': idSiswa,
      'guru_id': idGuru,
      'kelas_id': idKelas,
      'mata_pelajaran': mataPelajaran,
      'status': _statusKehadiranToString(status),
      'keterangan': keterangan,
      'tanggal': Timestamp.fromDate(tanggal),
    };
  }

  static StatusKehadiran _stringToStatusKehadiran(String str) {
    switch (str.toLowerCase()) {
      case 'hadir':
        return StatusKehadiran.hadir;
      case 'izin':
        return StatusKehadiran.izin;
      case 'sakit':
        return StatusKehadiran.sakit;
      default:
        return StatusKehadiran.alfa;
    }
  }

  static String _statusKehadiranToString(StatusKehadiran status) {
    switch (status) {
      case StatusKehadiran.hadir:
        return 'hadir';
      case StatusKehadiran.izin:
        return 'izin';
      case StatusKehadiran.sakit:
        return 'sakit';
      default:
        return 'alfa';
    }
  }
}