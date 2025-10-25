class JadwalModel {
  final String idJadwal;
  final String idKelas;
  final String idGuru;
  final String mataPelajaran;
  final String hari;
  final String jamMulai;
  final String jamSelesai;
  final String semester;
  final String tahunAjaran;
  
  JadwalModel({
    required this.idJadwal,
    required this.idKelas,
    required this.idGuru,
    required this.mataPelajaran,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.semester,
    required this.tahunAjaran,
  });

  factory JadwalModel.fromMap(Map<String, dynamic> map, String id) {
    return JadwalModel(
      idJadwal: id,
      idKelas: map['kelas_id'] ?? '',
      idGuru: map['guru_id'] ?? '',
      mataPelajaran: map['mata_pelajaran'] ?? '',
      hari: map['hari'] ?? '',
      jamMulai: map['jam_mulai'] ?? '',
      jamSelesai: map['jam_selesai'] ?? '',
      semester: map['semester'] ?? '',
      tahunAjaran: map['tahun_ajaran'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'kelas_id': idKelas,
      'guru_id': idGuru,
      'mata_pelajaran': mataPelajaran,
      'hari': hari,
      'jam_mulai': jamMulai,
      'jam_selesai': jamSelesai,
      'semester': semester,
      'tahun_ajaran': tahunAjaran,
    };
  }
}