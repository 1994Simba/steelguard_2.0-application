import 'package:hive/hive.dart';
import '../models/hazard_model.dart';

class HazardStorage {
  final Box<Hazard> _box = Hive.box<Hazard>('hazards');

  Future<void> addHazard(Hazard hazard) async {
    await _box.add(hazard);
  }

  List<Hazard> getHazards() {
    return _box.values.toList();
  }

  Future<void> deleteHazard(int index) async {
    await _box.deleteAt(index);
  }
}
