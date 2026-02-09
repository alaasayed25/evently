import 'package:flutter/material.dart';

class OnboardingLight3 extends StatelessWidget {
  const OnboardingLight3({super.key});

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
          'assets/images/illustration3.png',
          height: 360,
        ),

        const SizedBox(height: 24),

        const Text(
          'Effortless Event Planning',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 10),

        const Text(
           'Take the hassle out of organizing events'
            'with our all-in-one planning tools. From '
            'setting up invites and managing RSVPs to '
            'scheduling reminders and coordinating'
            'details, we’ve got you covered. Plan with '
              'ease and focus on what matters – '
              'creating an unforgettable experience for'
              ' you and your guests.',
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 16,
              color: Colors.grey),
        ),
      ],
    );
  }
}
