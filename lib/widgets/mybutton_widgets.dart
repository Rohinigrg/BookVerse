import 'package:material_ui/material_ui.dart';

class MybuttonWidgets extends StatelessWidget {
   const MybuttonWidgets({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF914A16),
          foregroundColor: Colors.white,
        ),
        child: Text(text),
      ),
    );
  }
}