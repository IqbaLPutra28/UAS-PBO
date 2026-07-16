import 'hewan.dart';

class Kucing extends Hewan {
  String jenisBulu; // Misal: Panjang, Pendek, Botak

  Kucing(String nama, int umur, double biayaAdopsi, this.jenisBulu)
      : super(nama, umur, biayaAdopsi);

  @override
  void tampilkanInfo() {
    print('KUCING | Nama: $nama | Umur: $umur thn | Bulu: $jenisBulu | Biaya: Rp$biayaAdopsi');
  }
}