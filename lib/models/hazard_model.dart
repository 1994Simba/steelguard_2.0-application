import 'package:hive/hive.dart';

part 'hazard_model.g.dart';

@HiveType(typeId: 0)
class Hazard extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  String severity;

  @HiveField(4)
  String photoPath;

  @HiveField(5)
  DateTime timestamp;

  Hazard({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    required this.photoPath,
    required this.timestamp,
  });
}
