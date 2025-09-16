import 'dart:async';
import 'package:get/get.dart';
import 'package:tasbih/core/tasbih_model.dart';
import 'package:tasbih/pehlaKalma_module/pehlaKalma_servic.dart';

class PehlaKalmaController extends GetxController {
  final PehlaKalmaService _service = PehlaKalmaService();

  var count = 0.obs;
  var set = 1.obs;
  var range = 100000.obs; // default 1000
  var elapsedSeconds = 0.obs;
  var isRunning = true.obs; // ✅ timer running or not

  Tasbih? _tasbih;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _loadTasbih();
    startTimer();
  }

  // ✅ Load tasbih data from DB
  Future<void> _loadTasbih() async {
    _tasbih = await _service.getTasbihByName("Pehla Kalma");

    if (_tasbih != null) {
      count.value = _tasbih!.count;
    } else {
      _tasbih = Tasbih(name: "Pehla Kalma", count: 0);
      await _service.insertTasbih(_tasbih!);
    }
  }

  // ✅ Increment counter
  void increment() async {
    if (count.value < range.value) {
      count.value++;
      if (_tasbih != null) {
        _tasbih = Tasbih(
          id: _tasbih!.id,
          name: _tasbih!.name,
          count: count.value,
        );
        await _service.updateTasbih(_tasbih!);
      }
    } else {
      set.value++;
      count.value = 0;
    }
  }

  // ✅ Reset everything
  void reset() async {
    count.value = 0;
    set.value = 1;
    elapsedSeconds.value = 0;
    if (_tasbih != null) {
      _tasbih = Tasbih(id: _tasbih!.id, name: _tasbih!.name, count: 0);
      await _service.updateTasbih(_tasbih!);
    }
  }

  // ✅ Timer controls
  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isRunning.value) {
        elapsedSeconds.value++;
      }
    });
    isRunning.value = true;
  }

  void pauseTimer() {
    _timer?.cancel();
    isRunning.value = false;
  }

  void resumeTimer() {
    if (!isRunning.value) {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        elapsedSeconds.value++;
      });
      isRunning.value = true;
    }
  }

  void resetTimer() {
    _timer?.cancel();
    elapsedSeconds.value = 0;
    isRunning.value = false;
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
