
abstract class Plan<T> {

  final String name;
  final String subtitle;
  final String animationPath;
  final String id;
  final List<T> exercises;
  Plan(this.name, this.animationPath,
      this.id, this.exercises, this.subtitle);

}