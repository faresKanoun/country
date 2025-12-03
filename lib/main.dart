import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/theme_provider.dart';
import 'models/country_provider.dart';
import 'screens/country_list_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountryProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Country Explorer',

          // LIGHT THEME
          theme: ThemeData(
            primarySwatch: Colors.indigo,
            brightness: Brightness.light,
            useMaterial3: true,
            inputDecorationTheme: const InputDecorationTheme(
              filled: true,
              fillColor: Color(0xFFEFEFEF),
            ),
          ),

          // DARK THEME
          darkTheme: ThemeData(
            primarySwatch: Colors.indigo,
            brightness: Brightness.dark,
            useMaterial3: true,
            inputDecorationTheme: const InputDecorationTheme(
              filled: true,
              fillColor: Color(0xFF333333),
            ),
          ),

          themeMode: themeProvider.themeMode,
          home: const CountryListScreen(),
        );
      },
    );
  }
}
