import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import 'package:tasbih/zikr_controller.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final zikrController = Get.put(ZikrController());

  final List<String> quranAyat = [
    "وَذَكِّرْ فَإِنَّ الذِّكْرَى تَنفَعُ الْمُؤْمِنِينَ (51:55)",
    "فَاذْكُرُونِي أَذْكُرْكُمْ (2:152)",
    "إِنَّ اللَّهَ مَعَ الصَّابِرِينَ (2:153)",
    "إِنَّ مَعَ الْعُسْرِ يُسْرًا (94:6)",
    "وَاصْبِرْ وَمَا صَبْرُكَ إِلَّا بِاللَّهِ (16:127)",
    "وَلَا تَهِنُوا وَلَا تَحْزَنُوا وَأَنْتُمُ الْأَعْلَوْنَ إِنْ كُنْتُمْ مُؤْمِنِينَ (3:139)",

    "فَإِنَّ مَعَ الْعُسْرِ يُسْرًا (94:5)",
    "وَلَا تَهِنُوا وَلَا تَحْزَنُوا وَأَنْتُمُ الْأَعْلَوْنَ إِنْ كُنْتُمْ مُؤْمِنِينَ (3:139)",

    //"يَا أَيُّهَا الَّذِينَ آمَنُوا اسْتَعِينُوا بِالصَّبْرِ وَالصَّلَاةِ إِنَّ اللَّهَ مَعَ الصَّابِرِينَ (2:153)",
    "فَإِنَّ مَعَ الْعُسْرِ يُس    رًا (94:6)",
    "وَاصْبِرْ وَمَا صَبْرُكَ إِلَّا بِاللَّهِ (16:127)",
    "فَصْبِرْ صَبْرًا جَمِيلًا (70:5)",
    "وَاصْبِرْ عَلَىٰ مَا أَصَابَكَ إِنَّ ذَٰلِكَ مِنْ عَزْمِ الْأُمُورِ (31:17)",

    //"وَلَنَبْلُوَنَّكُمْ بِشَيْءٍٍ مِنَ الْخَوْفِ وَالْجُوعِ وَنَقْصٍ مِنَ الْأَمْوَالِ وَالْأَنْفُسِ وَالثَّمَرَاتِ ۗ وَبَشِّرِ الصَّابِرِينَ (2:155)",
    "إِنَّمَا يُوَفَّى الصَّابِرُونَ أَجْرَهُمْ بِغَيْرِ حِسَابٍ (39:10)",
    "وَبَشِّرِ الصَّابِرِينَ (2:155)",
    "إِنَّ اللَّهَ مَعَ الصَّابِرِينَ (2:153)",
    "وَاصْبِرْ وَمَا صَبْرُكَ إِلَّا بِاللَّهِ (16:127)",
    "فَإِنَّ مَعَ الْعُسْرِ يُسْرًا (94:5)",
    "فَإِنَّ مَعَ الْعُسْرِ يُسْرًا (94:6)",
    "فَصْبِرْ صَبْرًا جَمِيلًا (70:5)",
    "وَاصْبِرْ عَلَىٰ مَا أَصَابَكَ إِنَّ ذَٰلِكَ مِنْ عَزْمِ الْأُمُورِ (31:17)",
    "وَذَكِّرْ فَإِنَّ الذِّكْرَى تَنفَعُ الْمُؤْمِنِينَ (51:55)",
    "فَاذْكُرُونِي أَذْكُرْكُمْ (2:152)",

    // "وَلَنَبْلُوَنَّكُمْ بِشَيْءٍ   مِنَ الْخَوْفِ وَالْجُوعِ وَنَقْصٍ مِنَ الْأَمْوَالِ وَالْأَنْفُسِ وَالثَّمَرَاتِ ۗ وَبَشِّرِ الصَّابِرِينَ (2:155)",
    "إِنَّمَا يُوَفَّى الصَّابِرُونَ أَجْرَهُمْ بِغَيْرِ حِسَابٍ (39:10)",
    "وَبَشِّرِ الصَّابِرِينَ (2:155)",
    

    "يَا أَيُّهَا الَّذِينَ آمَنُوا اسْتَعِينُوا بِالصَّبْرِ وَالصَّلَاةِ إِنَّ اللَّهَ مَعَ الصَّابِرِينَ (2:153)",
  ];

  String getRandomAyat() {
    final random = Random();
    int index = random.nextInt(quranAyat.length);
    return quranAyat[index];
  }

  late String todayDate;
  late String todayDay;
  late String todayHijri;

  @override
  void initState() {
    super.initState();

    // ✅ Normal date
    todayDate = DateFormat('dd MMMM yyyy').format(DateTime.now());
    todayDay = DateFormat('EEEE').format(DateTime.now());

    // ✅ Hijri date
    final hijri = HijriCalendar.now();
    todayHijri = "${hijri.hDay} ${hijri.longMonthName} ${hijri.hYear} AH";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade800,
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            opacity: 0.2,
            fit: BoxFit.cover,
            image: AssetImage("assets/net.jpg"),
          ),
        ),
        child: Column(
          children: [
            // 🔹 Date Box (Day, Gregorian, Hijri)
            Padding(
              padding: const EdgeInsets.only(
                top: 25,
                right: 11,
                left: 11,
                bottom: 10,
              ),
              child: Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage("assets/f1.jpg"),
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        todayDay,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        todayDate,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        todayHijri,
                        style: const TextStyle(
                          color: Colors.amber,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // 🔹 Quran Ayat Box
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Container(
                height: 80,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage("assets/green.jpg"),
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Text(
                    getRandomAyat(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

            // 🔹 Zikr List with Counts
            Expanded(
              child: Obx(() {
                return ListView(
                  padding: const EdgeInsets.all(12),
                  children: zikrController.zikrCounts.entries.map((entry) {
                    final zikrName = entry.key;
                    final zikrCount = entry.value;

                    return Card(
                      color: Theme.of(context).colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Text(
                            zikrCount.toString(),
                            style: TextStyle(
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(
                          zikrName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          "Counts: $zikrCount",
                          style: TextStyle(
                            color: Colors.amber.shade800,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
