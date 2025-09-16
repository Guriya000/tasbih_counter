//
import 'dart:async';
import 'package:get/get.dart';
import 'package:tasbih/AllahuAkbar_module/AllahuAkbar_service.dart';
import 'package:tasbih/core/tasbih_model.dart';

class AllahuAkbarController extends GetxController {
  final AllahuAkbarService _service = AllahuAkbarService();

  var count = 0.obs;
  var set = 1.obs;
  var range = 100000.obs; // default 100000
  var elapsedSeconds = 0.obs;
  var isRunning = false.obs; // default stopped

  Tasbih? _tasbih;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _loadTasbih();
    startTimer();
  }

  Future<void> _loadTasbih() async {
    _tasbih = await _service.getTasbihByName("Allahu Akbar");
    if (_tasbih != null) {
      count.value = _tasbih!.count;
    } else {
      _tasbih = Tasbih(name: "Allahu Akbar", count: 0);
      await _service.insertTasbih(_tasbih!);
    }
  }

  // increment tasbih and update DB
  Future<void> increment() async {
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

  Future<void> reset() async {
    count.value = 0;
    set.value = 1;
    elapsedSeconds.value = 0;
    if (_tasbih != null) {
      _tasbih = Tasbih(id: _tasbih!.id, name: _tasbih!.name, count: 0);
      await _service.updateTasbih(_tasbih!);
    }
  }

  // timer tick callback
  void _onTick(Timer t) {
    elapsedSeconds.value++;
  }

  // public start method
  void startTimer() {
    if (isRunning.value) return; // already running
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), _onTick);
    isRunning.value = true;
  }

  void pauseTimer() {
    _timer?.cancel();
    isRunning.value = false;
  }

  void resumeTimer() {
    if (!isRunning.value && elapsedSeconds.value > 0) {
      startTimer();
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
