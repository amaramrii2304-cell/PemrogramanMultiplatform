class Point {
  int x;
  int y;

  // Memberikan nilai default di dalam kurung siku
  Point([this.x = 0, this.y = 0]);

  void setLocation(int xValue, int yValue) {
    this.x = xValue;
    this.y = yValue;
  }
}

void main(List<String> args) {
  Point a;
  
  // Memasukkan satu argumen (untuk x), y akan otomatis jadi 0
  a = Point(2); 
  
  print('Sebelum diubah:');
  print('Titik a terletak di koordinat (${a.x}, ${a.y})');
  
  a.setLocation(4, 5);
  
  print('\nSetelah diubah:');
  print('Titik a terletak di koordinat (${a.x}, ${a.y})');
}