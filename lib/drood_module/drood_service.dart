import 'package:tasbih/core/db_helper.dart';
import 'package:tasbih/core/tasbih_model.dart';

class DroodPakService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<Tasbih?> getTasbihByName(String name) async {
    final list = await _dbHelper.getTasbihList();
    try {
      return list.firstWhere((tasbih) => tasbih.name == name);
    } catch (e) {
      return null;
    }
  }

  Future<void> insertTasbih(Tasbih tasbih) async {
    await _dbHelper.insertTasbih(tasbih);
  }

  Future<void> updateTasbih(Tasbih tasbih) async {
    await _dbHelper.updateTasbih(tasbih);
  }

  Future<void> deleteTasbih(int id) async {
    await _dbHelper.deleteTasbih(id);
  }
}
