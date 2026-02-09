import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gameapp/core/constants/app_constant.dart';
import 'package:gameapp/core/extension/context_extension.dart';
import 'package:gameapp/feature/mainmenu/widgets/main_menu_banner_ad.dart';
import 'package:gameapp/feature/mainmenu/widgets/main_menu_bottom_actions.dart';
import 'package:gameapp/feature/mainmenu/widgets/main_menu_header.dart';
import 'package:gameapp/feature/mainmenu/widgets/main_menu_play_button.dart';
import 'package:gameapp/feature/mainmenu/widgets/main_menu_title.dart';
import 'package:gameapp/product/utils/google_ads.dart';
import 'package:lottie/lottie.dart';
import 'package:stacked/stacked.dart';
import 'mainmenu_view_model.dart';

class MainMenuView extends StatefulWidget {
  const MainMenuView({super.key});

  @override
  State<MainMenuView> createState() => _MainMenuViewState();
}

class _MainMenuViewState extends State<MainMenuView> {
  final GoogleAds _googleAds = GoogleAds();

  @override
  void initState() {
    super.initState();
    _loadBannerAd();
  }

  void _loadBannerAd() {
    _googleAds.loadBannerAd(adLoaded: () {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<MainMenuViewModel>.reactive(
      viewModelBuilder: () => MainMenuViewModel(),
      builder: _buildView,
      onViewModelReady: (viewModel) => viewModel.onViewModelReady(),
    );
  }

  Widget _buildView(
      BuildContext context, MainMenuViewModel viewModel, Widget? child) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    return Scaffold(
      body: Stack(
        children: [
          Lottie.asset(
            AnimationAssets.background,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.max,
            children: [
              Column(
                children: [
                  const MainMenuHeader(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/png/flutGif.gif',
                        height: context.height / 4,
                      ),
                    ],
                  ),
                ],
              ),

              Column(
                children: [
                  const MainMenuTitle(),
                  const MainMenuPlayButton(),
                ],
              ),

              const MainMenuBottomActions(),
            ],
          ),

          MainMenuBannerAd(googleAds: _googleAds),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _googleAds.dispose();
    super.dispose();
  }
}
