import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:responsi/bindings/spell_binding.dart';
import 'package:responsi/repository/api_book_repository.dart';
import 'package:responsi/repository/book_repository.dart';
import 'package:responsi/screens/book_detail_screen.dart';
import 'package:responsi/screens/book_screen.dart';
import 'package:responsi/screens/favorite_screen.dart';
import 'package:responsi/screens/login_screen.dart';
import 'package:responsi/screens/profile_screen.dart';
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

    BookRepository bookRepository = ApiBookRepository();

    return GetMaterialApp(
      initialRoute: "/login",
      getPages: [
        GetPage(name: "/login", page: () => LoginScreen()),
        GetPage(name: "/book", page: () => BookScreen(repository: bookRepository)),
        GetPage(name: "/book/:id", page: () => BookDetailScreen(characterRepository: bookRepository)),
        GetPage(name: "/spell", page: () => SpellScreen(), binding: SpellBinding()),
        GetPage(name: "/favorite", page: () => FavoriteScreen(), binding: SpellBinding()),
        GetPage(name: "/profile", page: () => ProfileScreen()),
      ]
    );
  }
}
