import 'dart:async';
import 'package:get/get.dart';
import 'package:tasbih/core/tasbih_model.dart';
import 'package:tasbih/lahaol_module/lahaol_service.dart';

class LaholaaController extends GetxController {
  final LaholaaService _service = LaholaaService();

  var count = 0.obs;
  var set = 1.obs;
  var range = 100000.obs;

  // Timer
  var elapsedSeconds = 0.obs;
  var isRunning = false.obs;
  Timer? _timer;

  // DB list
  var tasbihList = <Tasbih>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTasbih();
    startTimer();
  }

  // ✅ Fetch from DB
  void fetchTasbih() async {
    final data = await _service.getTasbihList();
    tasbihList.assignAll(data);
  }

  // ✅ Increment Counter
  void increment() {
    if (count.value < range.value) {
      count.value++;
    } else {
      count.value = 0;
      set.value++;
    }
  }

  // ✅ Reset Counter
  void resetCounter() {
    count.value = 0;
    set.value = 1;
  }

  // ✅ Timer Functions
  void startTimer() {
    if (!isRunning.value) {
      isRunning.value = true;
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        elapsedSeconds.value++;
      });
    }
  }

  void pauseTimer() {
    if (_timer != null && _timer!.isActive) {
      _timer!.cancel();
      isRunning.value = false;
    }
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

  // ✅ Save Tasbih in DB
  Future<void> saveTasbih() async {
    final tasbih = Tasbih(name: "Laholaa", count: count.value);
    await _service.insertTasbih(tasbih);
    fetchTasbih();
  }

  // ✅ Update existing tasbih
  Future<void> updateTasbih(Tasbih tasbih) async {
    await _service.updateTasbih(tasbih);
    fetchTasbih();
  }

  // ✅ Delete Tasbih
  Future<void> deleteTasbih(int id) async {
    await _service.deleteTasbih(id);
    fetchTasbih();
  }
}
