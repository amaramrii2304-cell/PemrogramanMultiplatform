class Mahasiswa {
  String name;
  // 1. Tambahkan '?' agar Function boleh bernilai null
  void Function(String name)? doingHobby;

  // 2. Gunakan 'required' untuk name karena String tidak boleh null
  Mahasiswa(this.name, {this.doingHobby});

  void takeARest() {
    // 3. Pengecekan nullability yang benar
    if (doingHobby != null) {
      doingHobby!(name); // Gunakan '!' untuk meyakinkan Dart bahwa ini tidak null
    }
  }
}