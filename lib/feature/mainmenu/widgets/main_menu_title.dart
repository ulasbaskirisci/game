import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/text_style.dart';

class MainMenuTitle extends StatelessWidget {
  const MainMenuTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'FLUT BIRD',
          style: AppTextStyles.titleLarge,
        ),
      ],
    );
  }
}
