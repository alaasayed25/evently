import 'package:flutter/material.dart';

class OnboardingLight4 extends StatelessWidget {
  const OnboardingLight4({super.key});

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
          'assets/images/illustraion4.png',
          height: 360,
        ),

        const SizedBox(height: 40),

        const Text(
          'Connect with Friends & Share Moments',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 16),

        const Text(
          'Make every event memorable by sharing'
              ' the experience with others. Our platform '
              'lets you invite friends, keep everyone in the'
              ' loop, and celebrate moments together.'
              ' Capture and share the excitement with'
              ' your network, so you can relive the'
              ' highlights and cherish the memories.',
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 16,
              color: Colors.grey),


        ),
      ],
    );
  }
}
