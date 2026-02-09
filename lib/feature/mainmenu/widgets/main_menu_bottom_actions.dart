import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/app_constant.dart';
import 'package:gameapp/core/constants/text_style.dart';
import 'package:gameapp/core/extension/context_extension.dart';
import 'package:gameapp/core/services/navigation_service.dart';
import 'package:gameapp/feature/store/StoreMainWidget.dart';
import 'package:gameapp/product/navigate/navigation_enums.dart';
import 'package:gameapp/product/utils/google_ads.dart';
import 'package:lottie/lottie.dart';

class MainMenuBottomActions extends StatefulWidget {
  const MainMenuBottomActions({super.key});

  @override
  State<MainMenuBottomActions> createState() => _MainMenuBottomActionsState();
}

class _MainMenuBottomActionsState extends State<MainMenuBottomActions> {
  final GoogleAds _googleAds = GoogleAds();
  int _storeClickCount = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildStoreButton(context),
        _buildLeaderboardButton(context),
      ],
    );
  }

  Widget _buildStoreButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: GestureDetector(
        onTap: () => _handleStoreTap(context),
        child: Card(
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Lottie.asset(
                AnimationAssets.shop,
                fit: BoxFit.cover,
                height: context.height / 8,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextButton(
                  onPressed: () => _handleStoreTap(context),
                  child: const Text(
                    'STORE',
                    style: AppTextStyles.buttonLarge,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeaderboardButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: GestureDetector(
        onTap: () => NavigationService.instance.navigateToPage(NavEnums.leaderboard),
        child: Card(
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Lottie.asset(
                AnimationAssets.leaderBoard,
                fit: BoxFit.cover,
                height: context.height / 8,
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'LEADERBOARD',
                  style: AppTextStyles.buttonLarge,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleStoreTap(BuildContext context) {
    _storeClickCount++;
    if (_storeClickCount % GameConstants.interstitialAdShowInterval == 0) {
      _googleAds.showInterstitialAd();
      _googleAds.loadInterstitialAd();
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const StoreMainWidget()),
    );
  }
}
