
class Landmark {

  final double x;
  final double y;
  final double z;
  final double accuracy;
  final String type;
  final int index;

  Landmark(this.x, this.y, this.z , this.type, this.index, this.accuracy);

  Landmark copy() {
    return Landmark(x, y, z, type, index, accuracy);
  }
  Landmark copyWith(double newX, double newY) {
    return Landmark(newX, newY, z, type, index, accuracy);
  }
}