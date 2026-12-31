import 'package:material_ui/material_ui.dart';
import 'package:florasnap/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class FloraAppBar extends StatelessWidget implements PreferredSizeWidget {
  const FloraAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            Image.asset(
              'assets/logos/florasnap_logo_transparent.png',
              width: 40,
              height: 40,
              fit: BoxFit.contain,
            ),

            const SizedBox(width: 8),

            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
                children: const [
                  TextSpan(
                    text: 'Flora',
                    style: TextStyle(color: AppColors.brandGreen),
                  ),
                  TextSpan(
                    text: 'Snap',
                    style: TextStyle(color: AppColors.charcoal),
                  ),
                ],
              ),
            ),
            
          ],
        ),
    );
  }
}
