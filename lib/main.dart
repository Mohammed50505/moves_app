import 'package:flutter/material.dart';
import 'package:moves_app/home_scrrn.dart';
import 'package:moves_app/view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final bool? LocalDarkMode = prefs.getBool("isDarkMode");

  vm.isDarkMode.value = LocalDarkMode ?? true;

  /////////////////////////////////////////////////////
  //   final pref = await SharedPreferences.getInstance();
  // final bool? iscSCek = prefs.getBool("isSeck");

  // Widget.model.value = LocalDarkMode ?? true;
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: vm.isDarkMode,
      builder: (context, value, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: vm.isDarkMode.value ? ThemeData.dark() : ThemeData.light(),
          home: HomeScreen(),
        );
      },
    );
  }
}
