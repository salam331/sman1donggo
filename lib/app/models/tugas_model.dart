import 'package:cloud_firestore/cloud_firestore.dart';

class TugasModel {
  final String idTugas;
  final String idGuru;
  final String idKelas;
  final String mataPelajaran;
  final String judul;
  final String deskripsi;
  final DateTime deadline;
  final String? fileTugas;
  final String semester;
  final String tahunAjaran;
  final DateTime tanggalDibuat;
  
  TugasModel({
    required this.idTugas,
    required this.idGuru,
    required this.idKelas,
    required this.mataPelajaran,
    required this.judul,
    required this.deskripsi,
    required this.deadline,
    this.fileTugas,
    required this.semester,
    required this.tahunAjaran,
    required this.tanggalDibuat,
  });

  factory TugasModel.fromMap(Map<String, dynamic> map, String id) {
    return TugasModel(
      idTugas: id,
      idGuru: map['guru_id'] ?? '',
      idKelas: map['kelas_id'] ?? '',
      mataPelajaran: map['mata_pelajaran'] ?? '',
      judul: map['judul'] ?? '',
      deskripsi: map['deskripsi'] ?? '',
      deadline: map['deadline'] != null 
          ? (map['deadline'] as Timestamp).toDate()
          : DateTime.now(),
      fileTugas: map['file_tugas'],
      semester: map['semester'] ?? '',
      tahunAjaran: map['tahun_ajaran'] ?? '',
      tanggalDibuat: map['tanggal_dibuat'] != null 
          ? (map['tanggal_dibuat'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'guru_id': idGuru,
      'kelas_id': idKelas,
      'mata_pelajaran': mataPelajaran,
      'judul': judul,
      'deskripsi': deskripsi,
      'deadline': Timestamp.fromDate(deadline),
      'file_tugas': fileTugas,
      'semester': semester,
      'tahun_ajaran': tahunAjaran,
      'tanggal_dibuat': Timestamp.fromDate(tanggalDibuat),
    };
  }
}