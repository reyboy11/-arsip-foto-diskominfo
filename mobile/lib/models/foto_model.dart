class FotoModel {
  final int idFoto;

  final String namaFile;

  final String pathFile;

  final String judul;

  final String lokasi;

  FotoModel({
    required this.idFoto,

    required this.namaFile,

    required this.pathFile,

    required this.judul,

    required this.lokasi,
  });

  factory FotoModel.fromJson(Map<String, dynamic> json) {
    return FotoModel(
      idFoto: json['id_foto'],

      namaFile: json['nama_file'],

      pathFile: json['path_file'],

      judul: json['judul'],

      lokasi: json['lokasi'],
    );
  }
}
