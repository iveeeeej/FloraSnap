import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:florasnap/widgets/flora_app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const FloraAppBar(),
      body: SafeArea(
        child: Center(child: Text('Hello', style: GoogleFonts.outfit())),
      ),
    );
  }
}
