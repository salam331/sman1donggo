import 'package:cloud_firestore/cloud_firestore.dart';

class PengumumanModel {
  final String idPengumuman;
  final String judul;
  final String isi;
  final String dibuatOleh;
  final List<String>? targetRole;
  final List<String>? targetKelas;
  final DateTime tanggal;
  final String? lampiran;
  
  PengumumanModel({
    required this.idPengumuman,
    required this.judul,
    required this.isi,
    required this.dibuatOleh,
    this.targetRole,
    this.targetKelas,
    required this.tanggal,
    this.lampiran,
  });

  factory PengumumanModel.fromMap(Map<String, dynamic> map, String id) {
    return PengumumanModel(
      idPengumuman: id,
      judul: map['judul'] ?? '',
      isi: map['isi'] ?? '',
      dibuatOleh: map['dibuat_oleh'] ?? '',
      targetRole: map['target_role'] != null 
          ? List<String>.from(map['target_role'])
          : null,
      targetKelas: map['target_kelas'] != null 
          ? List<String>.from(map['target_kelas'])
          : null,
      tanggal: map['tanggal'] != null 
          ? (map['tanggal'] as Timestamp).toDate()
          : DateTime.now(),
      lampiran: map['lampiran'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'judul': judul,
      'isi': isi,
      'dibuat_oleh': dibuatOleh,
      'target_role': targetRole,
      'target_kelas': targetKelas,
      'tanggal': Timestamp.fromDate(tanggal),
      'lampiran': lampiran,
    };
  }
}