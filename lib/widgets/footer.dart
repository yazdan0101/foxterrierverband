import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.only(top: 80, bottom: 16),
      child: Text('© 2025 Deutscher Foxterrier-Verband e.V.',
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.poppins(
            color: isDarkMode ? Colors.white60 : Colors.black54,
            fontSize: 14,
          )),
    );
  }
}
