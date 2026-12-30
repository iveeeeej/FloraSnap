import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF1F4F9),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 29, 94, 200),
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleSpacing: 16,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/icons/florasnap_logo_transparent.png',
              width: 40,
              height: 40,
              fit: BoxFit.contain,
            ),

            const SizedBox(width: 8),
            // Brand name
          ],
      ),
      body: SafeArea(
        child: Center(
          child: Text('Hello', style: GoogleFonts.outfit()),
        )
      ),
    );
  }
}