import 'package:material_ui/material_ui.dart';
import 'package:florasnap/theme/app_theme.dart';
import 'package:florasnap/pages/splashscreen.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "FloraSnap",
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}