import 'package:onboarding/shared/enums/activity_categories_enum.dart';

abstract class Plan<T> {

  final String name;
  final String subtitle;
  final String animationPath;
  final ActivityCategory category;
  final String id;
  final List<T> exercises;
  Plan(this.name,this.category, this.animationPath,
      this.id, this.exercises, this.subtitle);

}