import 'dart:async';
import 'package:get/get.dart';
import 'package:tasbih/core/tasbih_model.dart';
import 'dua_service.dart';

class DuaController extends GetxController {
  final DuaService _service = DuaService();

  var count = 0.obs;
  var set = 1.obs;
  var range = 100000.obs; // default

  // Timer
  var elapsedSeconds = 0.obs;
  var isRunning = false.obs;
  Timer? _timer;

  // DB List
  var tasbihList = <Tasbih>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTasbih();
    startTimer();
  }

  // ✅ Fetch Dua from DB
  void fetchTasbih() async {
    final data = await _service.getTasbihList();
    tasbihList.assignAll(data);
  }

  // ✅ Increment counter
  void increment() {
    if (count.value < range.value) {
      count.value++;
    } else {
      count.value = 0;
      set.value++;
    }
  }

  // ✅ Reset counter
  void resetCounter() {
    count.value = 0;
    set.value = 1;
  }

  // ✅ Timer controls
  void startTimer() {
    if (!isRunning.value) {
      isRunning.value = true;
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        elapsedSeconds.value++;
      });
    }
  }

  void pauseTimer() {
    _timer?.cancel();
    isRunning.value = false;
  }

  void resumeTimer() {
    if (!isRunning.value) {
      startTimer();
    }
  }

  void resetTimer() {
    _timer?.cancel();
    elapsedSeconds.value = 0;
    isRunning.value = false;
  }

  // ✅ Save Dua in DB
  Future<void> saveTasbih() async {
    final tasbih = Tasbih(name: "Dua", count: count.value);
    await _service.insertTasbih(tasbih);
    fetchTasbih();
  }

  // ✅ Update existing
  Future<void> updateTasbih(Tasbih tasbih) async {
    await _service.updateTasbih(tasbih);
    fetchTasbih();
  }

  // ✅ Delete
  Future<void> deleteTasbih(int id) async {
    await _service.deleteTasbih(id);
    fetchTasbih();
  }
}
