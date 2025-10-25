import 'package:cloud_firestore/cloud_firestore.dart';

enum JenisNilai { tugas, ulangan, uts, uas }

class NilaiModel {
  final String idNilai;
  final String idSiswa;
  final String idGuru;
  final String idKelas;
  final String mataPelajaran;
  final JenisNilai jenisNilai;
  final double nilai;
  final String? keterangan;
  final String semester;
  final String tahunAjaran;
  final DateTime tanggal;

  NilaiModel({
    required this.idNilai,
    required this.idSiswa,
    required this.idGuru,
    required this.idKelas,
    required this.mataPelajaran,
    required this.jenisNilai,
    required this.nilai,
    this.keterangan,
    required this.semester,
    required this.tahunAjaran,
    required this.tanggal,
  });

  factory NilaiModel.fromMap(Map<String, dynamic> map, String id) {
    return NilaiModel(
      idNilai: id,
      idSiswa: map['siswa_id'] ?? '',
      idGuru: map['guru_id'] ?? '',
      idKelas: map['kelas_id'] ?? '',
      mataPelajaran: map['mata_pelajaran'] ?? '',
      jenisNilai: _stringToJenisNilai(map['jenis_nilai'] ?? 'tugas'),
      nilai: (map['nilai'] ?? 0.0).toDouble(),
      keterangan: map['keterangan'],
      semester: map['semester'] ?? '',
      tahunAjaran: map['tahun_ajaran'] ?? '',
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
      'jenis_nilai': _jenisNilaiToString(jenisNilai),
      'nilai': nilai,
      'keterangan': keterangan,
      'semester': semester,
      'tahun_ajaran': tahunAjaran,
      'tanggal': Timestamp.fromDate(tanggal),
    };
  }

  static JenisNilai _stringToJenisNilai(String str) {
    switch (str.toLowerCase()) {
      case 'uts':
        return JenisNilai.uts;
      case 'uas':
        return JenisNilai.uas;
      case 'ulangan':
        return JenisNilai.ulangan;
      default:
        return JenisNilai.tugas;
    }
  }

  static String _jenisNilaiToString(JenisNilai jenis) {
    switch (jenis) {
      case JenisNilai.uts:
        return 'uts';
      case JenisNilai.uas:
        return 'uas';
      case JenisNilai.ulangan:
        return 'ulangan';
      default:
        return 'tugas';
    }
  }
}
