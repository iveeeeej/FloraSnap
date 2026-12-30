import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:florasnap/widgets/loading_indicator.dart';
import 'package:florasnap/pages/home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const HomeScreen()
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF1F4F9),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/icons/florasnap_logo_transparent.png',
                width: 120,
                height: 120,
              ),

              SizedBox(height: 5),

              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.outfit(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                  children: const [
                    TextSpan(
                      text: 'Flora',
                      style: TextStyle(color: Color(0xFF66a344)),
                    ),
                    TextSpan(
                      text: 'Snap',
                      style: TextStyle(color: Color(0xFF353A40)),
                    ),
                  ],
                ),
              ),

              Text(
                'Explore. Identify. Understand. Every leaf has a story.',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: Color(0xFF353A40),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 35),
              const FloraLoadingIndicator(label: 'Loading FloraSnap'),
            ],
          ),
        ),
      ),
    );
  }
}
