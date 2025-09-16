import 'package:tasbih/core/db_helper.dart';
import 'package:tasbih/core/tasbih_model.dart';

class AllahuAkbarService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  Future<int> insertTasbih(Tasbih tasbih) async {
    return await _dbHelper.insertTasbih(tasbih);
  }

  Future<int> updateTasbih(Tasbih tasbih) async {
    return await _dbHelper.updateTasbih(tasbih);
  }

  Future<Tasbih?> getTasbihByName(String name) async {
    final list = await _dbHelper.getTasbihList();
    try {
      return list.firstWhere((t) => t.name == name);
    } catch (e) {
      return null;
    }
  }
}
