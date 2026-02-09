import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/layout_constants.dart';
import 'package:gameapp/core/constants/text_style.dart';
import 'package:gameapp/product/constants/image_constants.dart';
import 'package:stacked/stacked.dart';

import 'splash_view_model.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<SplashViewModel>.reactive(
      viewModelBuilder: () => SplashViewModel(),
      builder: _buildView,
      onViewModelReady: (viewModel) => viewModel.onViewModelReady(),
    );
  }

  Widget _buildView(BuildContext context, SplashViewModel viewModel, Widget? child) {
    return Scaffold(
      body: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(ImageConstants.instance.flutterDash),
          LayoutConstants.midEmptyHeight,
          const Text(
            'FLUT BIRD',
            style: AppTextStyles.titleLarge,
          ),
        ],
      ),
    );
  }
}
