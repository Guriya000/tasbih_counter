import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tasbih/pehlaKalma_module/pehlaKalma_controller.dart';

class PehlaKalmaScreen extends StatefulWidget {
  const PehlaKalmaScreen({super.key});

  @override
  State<PehlaKalmaScreen> createState() => _PehlaKalmaScreenState();
}

class _PehlaKalmaScreenState extends State<PehlaKalmaScreen> {
  final PehlaKalmaController controller = Get.put(PehlaKalmaController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,

      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fitHeight,
            image: AssetImage("assets/dee.jpg"),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 160),
              // Top Row (Set & Range)
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Set: ${controller.set.value}",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Range: ${controller.range.value}",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Kalma Text
              const Text(
                "لَا إِلٰهَ إِلَّا اللهُ مُحَمَّدٌ رَسُوْلُ اللهِ",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              // Timer
              Obx(() {
                final minutes = (controller.elapsedSeconds.value ~/ 60)
                    .toString()
                    .padLeft(2, '0');
                final seconds = (controller.elapsedSeconds.value % 60)
                    .toString()
                    .padLeft(2, '0');
                return Text(
                  "$minutes:$seconds",
                  style: const TextStyle(fontSize: 20, color: Colors.white70),
                );
              }),

              const SizedBox(height: 30),

              // Tasbih Counter
              const Text(
                "Tasbih Counter",
                style: TextStyle(color: Colors.white70),
              ),
              Obx(
                () => Text(
                  controller.count.value.toString().padLeft(3, '0'),
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber.shade600,
                  ),
                ),
              ),

              const Spacer(),

              // Timer Controls
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => controller.isRunning.value
                          ? controller.pauseTimer()
                          : controller.startTimer(),
                      child: Text(
                        controller.isRunning.value ? "Pause" : "Start",
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => controller.resumeTimer(),
                      child: const Text("Resume"),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => controller.resetTimer(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: const Text("Reset"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Round Button
              GestureDetector(
                onTap: controller.increment,
                child: Container(
                  height: 70,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    children: [
                      // Left side text
                      const Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Text(
                          "Tap to count",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const Spacer(),

                      // Right side Circle Avatar
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircleAvatar(
                          radius: 35,
                          backgroundColor: Colors.amber.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
