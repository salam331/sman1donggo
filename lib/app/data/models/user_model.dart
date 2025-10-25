import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String nama;
  final String role;
  final bool isActive;
  final String? nip;
  final String? nis;
  final String? kelas;
  final String? alamat;
  final String? noTelp;
  final String? photoUrl;
  final DateTime? lastLogin;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.email,
    required this.nama,
    required this.role,
    this.isActive = true,
    this.nip,
    this.nis,
    this.kelas,
    this.alamat,
    this.noTelp,
    this.photoUrl,
    this.lastLogin,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'nama': nama,
      'role': role,
      'isActive': isActive,
      'nip': nip,
      'nis': nis,
      'kelas': kelas,
      'alamat': alamat,
      'noTelp': noTelp,
      'photoUrl': photoUrl,
      'lastLogin': lastLogin?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      nama: map['nama'] ?? '',
      role: map['role'] ?? '',
      isActive: map['isActive'] ?? true,
      nip: map['nip'],
      nis: map['nis'],
      kelas: map['kelas'],
      alamat: map['alamat'],
      noTelp: map['noTelp'],
      photoUrl: map['photoUrl'],
      lastLogin: map['lastLogin'] != null
          ? DateTime.parse(map['lastLogin'])
          : null,
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    return UserModel.fromMap({
      'id': doc.id,
      ...doc.data() as Map<String, dynamic>
    });
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? nama,
    String? role,
    bool? isActive,
    String? nip,
    String? nis,
    String? kelas,
    String? alamat,
    String? noTelp,
    String? photoUrl,
    DateTime? lastLogin,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      nama: nama ?? this.nama,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      nip: nip ?? this.nip,
      nis: nis ?? this.nis,
      kelas: kelas ?? this.kelas,
      alamat: alamat ?? this.alamat,
      noTelp: noTelp ?? this.noTelp,
      photoUrl: photoUrl ?? this.photoUrl,
      lastLogin: lastLogin ?? this.lastLogin,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}