import 'package:material_ui/material_ui.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class FloraLoadingIndicator extends StatelessWidget {
  const FloraLoadingIndicator({
    super.key,
    this.color = const Color(0xFF353A40),
    this.size = 30,
    this.duration = const Duration(milliseconds: 1800),
    this.label = 'Loading',
  });

final Color color;
final double size;
final Duration duration;
final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: SpinKitFoldingCube(
        color: color,
        size: size,
        duration: duration,
      ),
    );
  }
}