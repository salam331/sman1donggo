import 'package:cloud_firestore/cloud_firestore.dart';

class PesanModel {
  final String idPesan;
  final String pengirimId;
  final String penerimaId;
  final String isi;
  final DateTime waktuKirim;
  final bool sudahDibaca;
  final String? lampiran;
  
  PesanModel({
    required this.idPesan,
    required this.pengirimId,
    required this.penerimaId,
    required this.isi,
    required this.waktuKirim,
    required this.sudahDibaca,
    this.lampiran,
  });

  factory PesanModel.fromMap(Map<String, dynamic> map, String id) {
    return PesanModel(
      idPesan: id,
      pengirimId: map['pengirim_id'] ?? '',
      penerimaId: map['penerima_id'] ?? '',
      isi: map['isi'] ?? '',
      waktuKirim: map['waktu_kirim'] != null 
          ? (map['waktu_kirim'] as Timestamp).toDate()
          : DateTime.now(),
      sudahDibaca: map['sudah_dibaca'] ?? false,
      lampiran: map['lampiran'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'pengirim_id': pengirimId,
      'penerima_id': penerimaId,
      'isi': isi,
      'waktu_kirim': Timestamp.fromDate(waktuKirim),
      'sudah_dibaca': sudahDibaca,
      'lampiran': lampiran,
    };
  }

  PesanModel copyWith({
    String? idPesan,
    String? pengirimId,
    String? penerimaId,
    String? isi,
    DateTime? waktuKirim,
    bool? sudahDibaca,
    String? lampiran,
  }) {
    return PesanModel(
      idPesan: idPesan ?? this.idPesan,
      pengirimId: pengirimId ?? this.pengirimId,
      penerimaId: penerimaId ?? this.penerimaId,
      isi: isi ?? this.isi,
      waktuKirim: waktuKirim ?? this.waktuKirim,
      sudahDibaca: sudahDibaca ?? this.sudahDibaca,
      lampiran: lampiran ?? this.lampiran,
    );
  }
}