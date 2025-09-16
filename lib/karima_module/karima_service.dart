import 'package:tasbih/core/db_helper.dart';
import 'package:tasbih/core/tasbih_model.dart';

class AyatAlKarimaService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  // ✅ Get Tasbih by Name
  Future<Tasbih?> getTasbihByName(String name) async {
    final list = await _dbHelper.getTasbihList();
    try {
      return list.firstWhere((tasbih) => tasbih.name == name);
    } catch (e) {
      return null;
    }
  }

  // ✅ Insert
  Future<int> insertTasbih(Tasbih tasbih) async {
    return await _dbHelper.insertTasbih(tasbih);
  }

  // ✅ Update
  Future<int> updateTasbih(Tasbih tasbih) async {
    return await _dbHelper.updateTasbih(tasbih);
  }

  // ✅ Delete
  Future<int> deleteTasbih(int id) async {
    return await _dbHelper.deleteTasbih(id);
  }
}
