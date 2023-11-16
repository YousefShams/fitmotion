
abstract class Plan<T> {

  final String name;
  final String subtitle;
  final String animationPath;
  final String id;
  final List<T> exercises;
  final bool public;
  final String dbKey;
  String get userDbKey;
  Plan(this.name, this.animationPath,
      this.id, this.exercises, this.subtitle, this.public, this.dbKey);

}