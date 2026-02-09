import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/app_constant.dart';
import 'package:gameapp/product/utils/google_ads.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class MainMenuBannerAd extends StatelessWidget {
  final GoogleAds googleAds;
  
  const MainMenuBannerAd({
    super.key,
    required this.googleAds,
  });

  @override
  Widget build(BuildContext context) {
    if (googleAds.bannerAd == null) {
      return const SizedBox.shrink();
    }
    
    return Align(
      alignment: Alignment.bottomCenter,
      child: SafeArea(
        child: SizedBox(
          width: GameConstants.bannerAdWidth,
          height: GameConstants.bannerAdHeight,
          child: AdWidget(ad: googleAds.bannerAd!),
        ),
      ),
    );
  }
}
