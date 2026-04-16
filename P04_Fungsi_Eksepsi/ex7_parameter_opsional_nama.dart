import 'dart:io';

// Menambahkan tanda '?' agar parameter bisa menerima nilai null
// atau memberikan nilai default langsung pada parameter
void printString(String s, {int? n, bool? newLine}) {
  // Menggunakan operator '??=' (if null assignment)
  n ??= 1;

  for (int i = 0; i < n; i++) {
    // Memeriksa apakah newLine null atau false
    if (newLine == null || newLine == false) {
      stdout.write('${i + 1}. $s\t');
    } else {
      stdout.writeln('${i + 1}. $s');
    }
  }
}

void main(List<String> args) {
  print('Satu argumen:');
  printString('Dart');
  
  print('\n\nDua argumen dengan newLine bernilai null:');
  printString('Dart', n: 3);
  
  print('\n\nDua argumen dengan n bernilai null:');
  printString('Dart', newLine: true);
  
  print('\n\nTiga argumen:');
  printString('Dart', n: 3, newLine: true);
}