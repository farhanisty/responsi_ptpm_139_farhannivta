import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:responsi/bindings/spell_binding.dart';
import 'package:responsi/screens/login_screen.dart';
import 'package:responsi/screens/spell_screen.dart';
import 'package:responsi/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('favorites');

  await NotificationService
      .instance
      .init();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: "/spell",
      getPages: [
        GetPage(name: "/login", page: () => LoginScreen()),
        GetPage(name: "/spell", page: () => SpellScreen(), binding: SpellBinding())
      ]
    );
  }
}
