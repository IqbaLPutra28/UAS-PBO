import 'hewan.dart';

class Anjing extends Hewan {
  String ukuran; // Misal: Kecil, Sedang, Besar   

  // Wajib panggil super() buat ngirim data ke parent
  Anjing(String nama, int umur, double biayaAdopsi, this.ukuran)
      : super(nama, umur, biayaAdopsi);

  // Polymorphism: menimpa method parent dengan aksi spesifik Anjing
  @override
  void tampilkanInfo() {
    print(' ANJING | Nama: $nama | Umur: $umur thn | Ukuran: $ukuran | Biaya: Rp$biayaAdopsi');
  }
}