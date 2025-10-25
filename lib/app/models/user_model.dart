enum Role { admin, guru, siswa, orangtua }

class UserModel {
  final String uid;
  final String nama;
  final String email;
  final Role role;
  final String? idKelas;
  final String? nomorInduk;
  final String? alamat;
  final String? fotoProfile;

  UserModel({
    required this.uid,
    required this.nama,
    required this.email,
    required this.role,
    this.idKelas,
    this.nomorInduk,
    this.alamat,
    this.fotoProfile,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    String roleStr = (map['role'] ?? 'siswa') as String;
    Role r = Role.siswa;
    switch (roleStr) {
      case 'admin':
        r = Role.admin;
        break;
      case 'guru':
        r = Role.guru;
        break;
      case 'orangtua':
        r = Role.orangtua;
        break;
      default:
        r = Role.siswa;
    }

    return UserModel(
      uid: uid,
      nama: map['nama'] ?? '',
      email: map['email'] ?? '',
      role: r,
      idKelas: map['id_kelas'],
      nomorInduk: map['nomor_induk'],
      alamat: map['alamat'],
      fotoProfile: map['foto_profile'],
    );
  }

  Map<String, dynamic> toMap() {
    String roleStr;
    switch (role) {
      case Role.admin:
        roleStr = 'admin';
        break;
      case Role.guru:
        roleStr = 'guru';
        break;
      case Role.orangtua:
        roleStr = 'orangtua';
        break;
      default:
        roleStr = 'siswa';
    }

    return {
      'nama': nama,
      'email': email,
      'role': roleStr,
      'id_kelas': idKelas,
      'nomor_induk': nomorInduk,
      'alamat': alamat,
      'foto_profile': fotoProfile,
    };
  }
}
