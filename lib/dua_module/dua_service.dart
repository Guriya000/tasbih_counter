import 'package:tasbih/core/db_helper.dart';
import 'package:tasbih/core/tasbih_model.dart';

class DuaService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  // ✅ Insert Dua Tasbih
  Future<int> insertTasbih(Tasbih tasbih) async {
    return await _dbHelper.insertTasbih(tasbih);
  }

  // ✅ Get All Dua Records
  Future<List<Tasbih>> getTasbihList() async {
    return await _dbHelper.getTasbihList();
  }

  // ✅ Update Dua Tasbih
  Future<int> updateTasbih(Tasbih tasbih) async {
    return await _dbHelper.updateTasbih(tasbih);
  }

  // ✅ Delete Dua Tasbih
  Future<int> deleteTasbih(int id) async {
    return await _dbHelper.deleteTasbih(id);
  }
}
