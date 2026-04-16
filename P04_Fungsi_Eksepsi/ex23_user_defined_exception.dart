import 'dart:io';

// Custom Exception
class NegativeError implements Exception {
  final String? message; // Menggunakan String? karena boleh null
  NegativeError([this.message]);

  @override
  String toString() => message ?? "NegativeError: Nilai tidak boleh negatif";
}

void main(List<String> args) {
  int a;
  try {
    stdout.write('Masukkan bilangan non-negatif: ');
    String? input = stdin.readLineSync();
    if (input == null || input.isEmpty) {
      print('Input tidak boleh kosong.');
      return;
    }
    a = int.parse(input);
    if (a < 0) {
      throw NegativeError('SALAH: anda memasukkan nilai negatif ($a).');
    }
    print('Anda memasukkan nilai $a.');
  
  } on FormatException {
    print('SALAH: nilai yang dimasukkan bukan bilangan.');
  } on NegativeError catch (e) {
    // Menggunakan pesan dari objek exception jika ada
    print(e.message ?? 'SALAH: anda memasukkan nilai negatif.');
  } catch (exception, stackTrace) {
    print('SALAH: terjadi eksepsi bertipe ${exception.runtimeType}.');
  }
}