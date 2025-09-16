import 'package:tasbih/core/db_helper.dart';
import 'package:tasbih/core/tasbih_model.dart';

class LaholaaService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  // ✅ Insert new record
  Future<int> insertTasbih(Tasbih tasbih) async {
    return await _dbHelper.insertTasbih(tasbih);
  }

  // ✅ Get all tasbih records
  Future<List<Tasbih>> getTasbihList() async {
    return await _dbHelper.getTasbihList();
  }

  // ✅ Update specific tasbih
  Future<int> updateTasbih(Tasbih tasbih) async {
    return await _dbHelper.updateTasbih(tasbih);
  }

  // ✅ Delete tasbih
  Future<int> deleteTasbih(int id) async {
    return await _dbHelper.deleteTasbih(id);
  }
}
