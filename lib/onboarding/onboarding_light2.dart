import 'package:flutter/material.dart';

class OnboardingLight2 extends StatelessWidget {
  const OnboardingLight2({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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

        Image.asset(
          'assets/images/illusration2.png',
          height: 343,
        ),

        const SizedBox(height: 40),

        const Text(
          'Find Events That Inspire You',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 10),

        const Text(
          'Dive into a world of events crafted to fit'
              ' your unique interests.Whether youre into '
          'live music, art workshops professional '
          'networking, or simply discovering new '
          'experiences, we have something for'
          ' everyone. Our curated recommendations'
          'will help you explore,connect, and make'
            ' the most of every opportunity around you..',
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 16,
              color: Colors.grey),

        ),
      ],
    );
  }
}
