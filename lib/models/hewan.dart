import '../exceptions/data_tidak_valid_exception.dart';

abstract class Hewan {
  // Field private (Encapsulation)
  String _nama;
  int _umur;
  double _biayaAdopsi;

  Hewan(this._nama, this._umur, this._biayaAdopsi);

  // Getter
  String get nama => _nama;
  int get umur => _umur;
  double get biayaAdopsi => _biayaAdopsi;

  // Setter dengan Validasi ketat
  set nama(String value) {
    if (value.trim().isEmpty) {
      throw DataTidakValidException('Nama hewan tidak boleh kosong!');
    }
    _nama = value;
  }

  set umur(int value) {
    if (value < 0) {
      throw DataTidakValidException('Umur hewan tidak boleh negatif!');
    }
    _umur = value;
  }

  set biayaAdopsi(double value) {
    if (value < 0) {
      throw DataTidakValidException('Biaya adopsi tidak boleh negatif!');
    }
    _biayaAdopsi = value;
  }

  // Method abstract yang wajib di-override oleh child class (Polymorphism)
  void tampilkanInfo();
}