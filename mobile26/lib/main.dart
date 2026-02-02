import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mobile2/screens/main_screen.dart'; // Import MainScreen
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Parroto',
      theme: ThemeData(
        primarySwatch: Colors.amber,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Plus Jakarta Sans',
      ),
      darkTheme: ThemeData.dark().copyWith(
         primaryColor: Colors.amber, // Example customization for dark theme
      ),
      themeMode: ThemeMode.system, // Automatically switch between light and dark theme
      home: const MainScreen(), // Set MainScreen as home
      debugShowCheckedModeBanner: false,
    );
  }
}
