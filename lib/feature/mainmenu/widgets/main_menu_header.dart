import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/app_constant.dart';
import 'package:gameapp/core/constants/layout_constants.dart';
import 'package:gameapp/core/constants/text_style.dart';
import 'package:gameapp/core/extension/context_extension.dart';
import 'package:gameapp/feature/settings_screen/settings_view.dart';
import 'package:gameapp/product/providers/general_provider.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class MainMenuHeader extends StatelessWidget {
  const MainMenuHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<GeneralProvider>().user;
    
    return Padding(
      padding: const EdgeInsets.only(left: LayoutConstants.midSize),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user?.username ?? '',
                style: AppTextStyles.username,
              ),
              Text(
                'High Score: ${user?.highScore ?? 0}',
                style: AppTextStyles.highScore,
              ),
            ],
          ),
          GestureDetector(
            onTap: () => _showSettingsDialog(context),
            child: Lottie.asset(
              AnimationAssets.setting,
              fit: BoxFit.cover,
              height: context.height / 6,
            ),
          ),
        ],
      ),
    );
  }
  
  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const SettingsView(),
    );
  }
}
