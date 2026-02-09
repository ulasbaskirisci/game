import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/app_constant.dart';
import 'package:gameapp/core/extension/context_extension.dart';
import 'package:gameapp/core/services/navigation_service.dart';
import 'package:gameapp/product/navigate/navigation_enums.dart';
import 'package:lottie/lottie.dart';

class MainMenuPlayButton extends StatelessWidget {
  const MainMenuPlayButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () => NavigationService.instance.navigateToPage(NavEnums.gameplay),
          child: Lottie.asset(
            AnimationAssets.play,
            fit: BoxFit.cover,
            height: context.height / 6,
          ),
        ),
      ],
    );
  }
}
