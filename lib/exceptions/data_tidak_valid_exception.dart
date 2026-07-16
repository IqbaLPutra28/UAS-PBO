// Custom Exception buatan sendiri biar pesan errornya lebih spesifik
class DataTidakValidException implements Exception {
  final String pesan;
  
  DataTidakValidException(this.pesan);

  @override
  String toString() => 'ERROR VALIDASI: $pesan';
}