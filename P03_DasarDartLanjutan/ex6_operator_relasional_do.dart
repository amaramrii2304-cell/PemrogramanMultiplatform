// penerapan operator relasional
import 'dart:io';

void main(List<String> args) {
  // Inisialisasi variabel dengan nilai awal agar aman
  double a = 0, b = 0;

  stdout.write('Masukkan nilai a: ');
  // Menambahkan ! karena readLineSync bisa mengembalikan null
  a = double.parse(stdin.readLineSync()!);

  do {
    stdout.write('Masukkan nilai b: ');
    // Menambahkan ! di sini juga
    b = double.parse(stdin.readLineSync()!);

    if (b == 0.0) {
      print('SALAH: Nilai b tidak boleh nol.');
    }
  } while (b == 0.0);

  print('$a / $b: ${a / b}');
}