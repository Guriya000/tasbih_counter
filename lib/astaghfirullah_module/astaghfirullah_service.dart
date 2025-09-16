import 'package:tasbih/core/db_helper.dart';
import 'package:tasbih/core/tasbih_model.dart';

class AstaghfirullahService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  // get tasbih by name
  Future<Tasbih?> getTasbihByName(String name) async {
    final list = await _dbHelper.getTasbihList();
    try {
      return list.firstWhere((tasbih) => tasbih.name == name);
    } catch (_) {
      return null;
    }
  }

  // insert
  Future<int> insertTasbih(Tasbih tasbih) async {
    return await _dbHelper.insertTasbih(tasbih);
  }

  // update
  Future<int> updateTasbih(Tasbih tasbih) async {
    return await _dbHelper.updateTasbih(tasbih);
  }

  // delete
  Future<int> deleteTasbih(int id) async {
    return await _dbHelper.deleteTasbih(id);
  }
}
