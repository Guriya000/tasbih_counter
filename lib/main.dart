import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:tasbih/core/db_helper.dart';
import 'package:tasbih/first_screen.dart';
import 'package:tasbih/hasb_module/hasb_screen.dart';
import 'package:tasbih/main_screen.dart';
import 'package:tasbih/qayyum_module/qayyum_screen.dart';
import 'package:tasbih/zikr_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  await DatabaseHelper().initDb();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Tasbih Counter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          primary: Color.fromARGB(255, 4, 52, 47),
          secondary: Colors.white,
        ),
      ),
      home: firstScreen(),
    );
  }
}
