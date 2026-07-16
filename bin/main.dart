import 'dart:io';
import '../lib/models/anjing.dart';
import '../lib/models/kucing.dart';
import '../lib/controllers/pet_manager.dart';
import '../lib/exceptions/data_tidak_valid_exception.dart';

// Fungsi main ditandai async karena di dalamnya akan nunggu simpanData()
void main() async {
  final manager = PetManager();
  bool isRunning = true;

  while (isRunning) {
    print('\n===== MENU PENGELOLAAN HEWAN =====');
    print('1. Tambah Data Kucing');
    print('2. Tambah Data Anjing');
    print('3. Lihat Semua Data');
    print('4. Cari Data');
    print('5. Hitung Total Biaya Adopsi');
    print('6. Simpan Data');
    print('7. Keluar');
    stdout.write('Pilih menu (1-7): ');
    
    String? pilihan = stdin.readLineSync();

    // Dibungkus try-catch agar kalau salah input angka/data, program gak crash
    try {
      switch (pilihan) {
        case '1':
          stdout.write('Masukkan nama kucing: ');
          String nama = stdin.readLineSync() ?? '';
          stdout.write('Masukkan umur (tahun): ');
          int umur = int.parse(stdin.readLineSync() ?? '0');
          stdout.write('Masukkan biaya adopsi: ');
          double biaya = double.parse(stdin.readLineSync() ?? '0');
          stdout.write('Jenis bulu (Panjang/Pendek/Botak): ');
          String bulu = stdin.readLineSync() ?? '';
          
          manager.tambah(Kucing(nama, umur, biaya, bulu));
          break;
          
        case '2':
          stdout.write('Masukkan nama anjing: ');
          String nama = stdin.readLineSync() ?? '';
          stdout.write('Masukkan umur (tahun): ');
          int umur = int.parse(stdin.readLineSync() ?? '0');
          stdout.write('Masukkan biaya adopsi: ');
          double biaya = double.parse(stdin.readLineSync() ?? '0');
          stdout.write('Ukuran (Kecil/Sedang/Besar): ');
          String ukuran = stdin.readLineSync() ?? '';
          
          manager.tambah(Anjing(nama, umur, biaya, ukuran));
          break;
          
        case '3':
          manager.lihatSemua();
          break;
          
        case '4':
          stdout.write('Masukkan kata kunci nama: ');
          String keyword = stdin.readLineSync() ?? '';
          manager.cari(keyword);
          break;
          
        case '5':
          double total = manager.hitungTotalBiaya();
          print('\nTotal Potensi Biaya Adopsi: Rp$total');
          break;
          
        case '6':
          // Pakai await karena methodnya balikin Future
          await manager.simpanData();
          break;
          
        case '7':
          print('\nTerima kasih telah menggunakan sistem ini!');
          isRunning = false;
          break;
          
        default:
          print('\nPilihan tidak valid. Silakan coba lagi.');
      }
    } on FormatException {
      // Nangkep error kalau user masukin huruf pas disuruh masukin angka
      print('\n[ERROR] Input harus berupa angka yang valid!');
    } on DataTidakValidException catch (e) {
      // Nangkep error validasi dari setter (misal umur diisi minus)
      print('\n[$e]');
    } catch (e) {
      // Penampung error tak terduga lainnya
      print('\n[TERJADI KESALAHAN SISTEM]: $e');
    }
  }
}