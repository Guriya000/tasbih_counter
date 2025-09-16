//
import 'package:get/get.dart';
import 'package:tasbih/AllahuAkbar_module/AllahuAkbar_controller.dart';
import 'package:tasbih/astaghfirullah_module/astaghfirullah_controller.dart';
import 'package:tasbih/hasb_module/hasb_controller.dart';
import 'package:tasbih/pehlaKalma_module/pehlaKalma_controller.dart';
import 'package:tasbih/karima_module/karima_controller.dart';
import 'package:tasbih/qayyum_module/qayyum_controller.dart';
import 'package:tasbih/subhanallah_module/subhanallah_controller.dart';
import 'package:tasbih/drood_module/drood_controller.dart';
import 'package:tasbih/lahaol_module/lahaol_controller.dart';
import 'package:tasbih/dua_module/dua_controller.dart';

class ZikrController extends GetxController {
  // Get all controllers
  final AllahuAkbarController allahuAkbarController = Get.put(
    AllahuAkbarController(),
  );
  final AstaghfirullahController astaghfirullahController = Get.put(
    AstaghfirullahController(),
  );
  final PehlaKalmaController pehlaKalmaController = Get.put(
    PehlaKalmaController(),
  );
  final AyatAlKarimaController karimaController = Get.put(
    AyatAlKarimaController(),
  );

  final SubhanAllahController subhanAllahController = Get.put(
    SubhanAllahController(),
  );
  final DroodPakController droodController = Get.put(DroodPakController());
  final LaholaaController lahaolaaController = Get.put(LaholaaController());
  final DuaController duaController = Get.put(DuaController());
  final HasbController hasbController = Get.put(HasbController());
  final QayyumController qayyumController = Get.put(QayyumController());

  var zikrCounts = <String, int>{}.obs;

  @override
  void onInit() {
    super.onInit();

    // Bind each zikr count with map
    ever(allahuAkbarController.count, (val) {
      zikrCounts["الله أكبر"] = val as int;
    });

    ever(astaghfirullahController.count, (val) {
      zikrCounts["أستغفر الله"] = val as int;
    });

    ever(pehlaKalmaController.count, (val) {
      zikrCounts["لَا إِلٰهَ إِلَّا اللهُ مُحَمَّدٌ رَسُوْلُ اللهِ"] =
          val as int;
    });

    ever(karimaController.count, (val) {
      zikrCounts["لَا إِلَهَ إِلَّا أَنتَ سُبْحَانَكَ إِنِّي كُنتُ مِنَ الظَّالِمِينَ"] =
          val as int;
    });

    ever(subhanAllahController.count, (val) {
      zikrCounts["سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ العَظِيم"] =
          val as int;
    });

    ever(droodController.count, (val) {
      zikrCounts["ٱللَّٰهُمَّ صَلِّ عَلَىٰ مُحَمَّدٍ وَعَلَىٰ آلِ مُحَمَّدٍ"] =
          val as int;
    });

    ever(lahaolaaController.count, (val) {
      zikrCounts["لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللّٰهِ"] = val as int;
    });

    ever(duaController.count, (val) {
      zikrCounts["رَبِّ إِنِّى لِمَآ أَنزَلْتَ إِلَىَّ مِنْ خَيْرٍۢ فَقِيرٌۭ"] =
          val as int;
    });
    ever(hasbController.count, (val) {
      zikrCounts["حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ"] = val as int;
    });
    ever(qayyumController.count, (val) {
      zikrCounts["يَا حَيُّ يَا قَيُّوْمُ بِرَحْمَتِكَ أَسْتَغِيْث"] =
          val as int;
    });
  }
}
