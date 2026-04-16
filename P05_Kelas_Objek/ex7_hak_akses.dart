class Point {
  int _x;
  int _y;
  Point() : _x = 0, _y = 0;
  Point.createInstance(this._x, this._y);
  int get x => _x;
  int get y => _y;
  void setLocation(int xValue, int yValue) {
    this._x = xValue;
    this._y = yValue;
  }
  Point clone() {
    return Point.createInstance(this._x, this._y);
  }
}
void main(List<String> args) {
  Point a, b, c;

  a = Point();
  // Mengakses melalui getter (a.x bukan a._x)
  print('Titik a terletak di koordinat (${a.x}, ${a.y})');

  b = Point.createInstance(2, 3);
  print('Titik b terletak di koordinat (${b.x}, ${b.y})');

  c = b.clone();
  print('Titik c terletak di koordinat (${c.x}, ${c.y})');
}