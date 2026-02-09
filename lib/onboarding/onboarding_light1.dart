import 'package:flutter/material.dart';

class OnboardingLight1 extends StatefulWidget {
  const OnboardingLight1({super.key});

  @override
  State<OnboardingLight1> createState() => _OnboardingLight1State();
}

class _OnboardingLight1State extends State<OnboardingLight1> {
  bool isDark = false;
  String selectedLanguage = "English";

  final Color primaryBlue = const Color(0xFF0E3A99);
  final Color textGrey = const Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),


            Center(
              child: Image.asset(
                'assets/images/Evently_logo.png',
                height: 28,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 24),

            // -------- Illustration --------
            Center(
              child: Image.asset(
                'assets/images/being-creative.png',
                width: 343,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 24),

            // -------- Title --------
            const Text(
              "Personalize Your Experience",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                height: 1,
              ),
            ),

            const SizedBox(height: 8),

            // -------- Description --------
            Text(
              "Choose your preferred theme and language to get started with a comfortable, tailored experience.",
              style: TextStyle(
                fontSize: 18,
                color: textGrey,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 24),

            // -------- Language --------
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "Language",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Row(
                    children: [
                      _languageButton("English"),
                      const SizedBox(width: 12),
                      _languageButton("Arabic"),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // -------- Theme --------
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "Theme",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(width: 16),
                const Spacer(),
                _themeIcon(
                  icon: Icons.wb_sunny_outlined,
                  selected: !isDark,
                  onTap: () => setState(() => isDark = false),
                ),

                const SizedBox(width: 12),

                _themeIcon(
                  icon: Icons.nightlight_round,
                  selected: isDark,
                  onTap: () => setState(() => isDark = true),
                ),
              ],
            ),


            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  // -------- Language Button --------
  Widget _languageButton(String lang) {
    final bool isSelected = selectedLanguage == lang;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedLanguage = lang),
        child: Container(
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? primaryBlue : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            // هنا الـ Border سليم تماماً
            border: Border.all(color: primaryBlue),
          ),
          child: Text(
            lang,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              // الخطأ كان هنا: لازم تكتب Color قبل القوس
              color: isSelected ? Colors.white : const Color(0xFF0E3A99),
            ),
          ),
        ),
      ),
    );
  }


  // -------- Theme Icon --------
  Widget _themeIcon({
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: selected ? primaryBlue : Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(color: primaryBlue),
        ),
        child: Icon(
          icon,
          size: 22,
          color: selected ? Colors.white : primaryBlue,
        ),
      ),
    );
  }
}
