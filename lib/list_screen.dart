import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tasbih/allahuakbar_module/allahuakbar_screen.dart';
import 'package:tasbih/astaghfirullah_module/astaghfirullah_screen.dart';
import 'package:tasbih/drood_module/drood_screen.dart';
import 'package:tasbih/dua_module/dua_screen.dart';
import 'package:tasbih/hasb_module/hasb_screen.dart';
import 'package:tasbih/karima_module/karima_screen.dart';
import 'package:tasbih/lahaol_module/lahaol_screen.dart';
import 'package:tasbih/pehlaKalma_module/pehlaKalma_screen.dart';
import 'package:tasbih/qayyum_module/qayyum_screen.dart';
import 'package:tasbih/subhanallah_module/subhanallah_screen.dart';

class ZikrListScreen extends StatelessWidget {
  const ZikrListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> zikrItems = [
      {"title": "اللہ أكبر", "screen": AllahuAkbarScreen()},
      {"title": "أستغفر الله", "screen": AstaghfirullahScreen()},
      {
        "title": "لَا إِلٰهَ إِلَّا اللهُ مُحَمَّدٌ رَسُوْلُ اللهِ",
        "screen": const PehlaKalmaScreen(),
      },
      {
        "title":
            "لَا إِلَهَ إِلَّا أَنتَ سُبْحَانَكَ إِنِّي كُنتُ مِنَ الظَّالِمِينَ",
        "screen": const AyatAlKarimaScreen(),
      },
      {
        "title": "سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ العَظِيم",
        "screen": const SubhanAllahScreen(),
      },
      {
        "title": "ٱللَّٰهُمَّ صَلِّ عَلَىٰ مُحَمَّدٍ وَعَلَىٰ آلِ مُحَمَّدٍ",
        "screen": const DroodPakScreen(),
      },
      {
        "title": "لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللّٰهِ",
        "screen": const LaholaaScreen(),
      },
      {
        "title": "رَبِّ إِنِّى لِمَآ أَنزَلْتَ إِلَىَّ مِنْ خَيْرٍۢ فَقِيرٌۭ",
        "screen": const DuaScreen(),
      },
      {
        "title": "حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ",
        "screen": const HasbScreen(),
      },

      {
        "title": "يَا حَيُّ يَا قَيُّوْمُ بِرَحْمَتِكَ أَسْتَغِيْث",
        "screen": QayyumScreen(),
      },
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: zikrItems.length,
          itemBuilder: (context, index) {
            final zikr = zikrItems[index];
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              height: 70,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  opacity: 0.5,
                  image: AssetImage("assets/g1.jpg"),
                ),
              ),
              child: ListTile(
                title: Text(
                  zikr["title"],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                ),
                onTap: () {
                  // Get.to(() => zikr["screen"]);
                  final screen = zikr["screen"] as Widget;
                  Get.to(() => screen);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
