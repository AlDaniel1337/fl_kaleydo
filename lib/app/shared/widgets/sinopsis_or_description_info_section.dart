import 'package:material_ui/material_ui.dart';

class SinopsisOrDescriptionSection extends StatelessWidget {
  final String sinopsisOrDescription;

  const SinopsisOrDescriptionSection({super.key, required this.sinopsisOrDescription});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: SingleChildScrollView(
        child: Text(
          sinopsisOrDescription,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}