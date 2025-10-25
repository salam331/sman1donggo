class KelasModel {
  final String idKelas;
  final String namaKelas;
  final String waliKelasId;
  final List<String> daftarSiswaId;
  final String tahunAjaran;
  final String semester;

  KelasModel({
    required this.idKelas,
    required this.namaKelas,
    required this.waliKelasId,
    required this.daftarSiswaId,
    required this.tahunAjaran,
    required this.semester,
  });

  factory KelasModel.fromMap(Map<String, dynamic> map, String id) {
    return KelasModel(
      idKelas: id,
      namaKelas: map['nama_kelas'] ?? '',
      waliKelasId: map['wali_kelas'] ?? '',
      daftarSiswaId: List<String>.from(map['daftar_siswa'] ?? []),
      tahunAjaran: map['tahun_ajaran'] ?? '',
      semester: map['semester'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama_kelas': namaKelas,
      'wali_kelas': waliKelasId,
      'daftar_siswa': daftarSiswaId,
      'tahun_ajaran': tahunAjaran,
      'semester': semester,
    };
  }
}
