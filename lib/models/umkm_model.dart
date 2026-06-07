class Umkm {
  final String nama;
  final String kategori;
  final String jarak;
  final dynamic gambar; // Bisa berisi String URL, Path Aset, atau Uint8List (Bytes gambar Web)
  final String alamat;
  final String jamBuka;
  final String promo;
  final double rating;

  Umkm({
    required this.nama,
    required this.kategori,
    required this.jarak,
    required this.gambar,
    required this.alamat,
    required this.jamBuka,
    required this.promo,
    required this.rating,
  });
}