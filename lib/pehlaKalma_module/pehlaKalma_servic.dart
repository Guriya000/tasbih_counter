import 'package:tasbih/core/db_helper.dart';
import 'package:tasbih/core/tasbih_model.dart';

class PehlaKalmaService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  // ✅ Get Tasbih by Name (Pehla Kalma)
  Future<Tasbih?> getTasbihByName(String name) async {
    final list = await _dbHelper.getTasbihList();
    try {
      return list.firstWhere((tasbih) => tasbih.name == name);
    } catch (e) {
      return null; // agar Pehla Kalma ka record exist na kare
    }
  }

  // ✅ Insert new Tasbih
  Future<int> insertTasbih(Tasbih tasbih) async {
    return await _dbHelper.insertTasbih(tasbih);
  }

  // ✅ Update existing Tasbih
  Future<int> updateTasbih(Tasbih tasbih) async {
    return await _dbHelper.updateTasbih(tasbih);
  }

  // ✅ Delete Tasbih
  Future<int> deleteTasbih(int id) async {
    return await _dbHelper.deleteTasbih(id);
  }
}
