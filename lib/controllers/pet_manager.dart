import '../models/hewan.dart';

class PetManager {
  // Collection: List yang nyimpen tipe induk (Hewan), 
  // tapi isinya nanti bisa KUCING atau ANJING (Polymorphism)
  final List<Hewan> _daftarHewan = [];

  void tambah(Hewan hewan) {
    _daftarHewan.add(hewan);
    print('\n[SUKSES] ${hewan.nama} berhasil ditambahkan ke sistem!');
  }

  void lihatSemua() {
    if (_daftarHewan.isEmpty) {
      print('\nBelum ada data hewan.');
      return;
    }
    print('\n=== DAFTAR HEWAN ===');
    for (var hewan in _daftarHewan) {
      hewan.tampilkanInfo(); // Dynamic dispatch (Polymorphism)
    }
  }

  void cari(String keyword) {
    // HOF: .where() untuk filtering data
    var hasil = _daftarHewan.where((h) => 
        h.nama.toLowerCase().contains(keyword.toLowerCase())).toList();

    if (hasil.isEmpty) {
      print('\nHewan dengan kata kunci "$keyword" tidak ditemukan.');
    } else {
      print('\n=== HASIL PENCARIAN ===');
      for (var hewan in hasil) {
        hewan.tampilkanInfo();
      }
    }
  }

  double hitungTotalBiaya() {
    // HOF: .fold() untuk menjumlahkan semua biaya adopsi
    return _daftarHewan.fold(0, (total, hewan) => total + hewan.biayaAdopsi);
  }

  // Async/Await untuk simulasi proses berat (seperti nyimpen ke database)
  Future<void> simpanData() async {
    print('\nMenyimpan data ke server...');
    await Future.delayed(Duration(seconds: 2));
    print('[SUKSES] Data berhasil disimpan dengan aman!');
  }
}