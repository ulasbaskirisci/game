import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/app_constant.dart';
import 'package:gameapp/core/constants/text_style.dart';
import 'package:gameapp/feature/store/StoreBar.dart';
import 'package:gameapp/product/enums/dash_type.dart';
import 'package:gameapp/product/utils/google_ads.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class StoreMainWidget extends StatefulWidget {
  const StoreMainWidget({super.key});

  @override
  State<StoreMainWidget> createState() => _StoreMainWidgetState();
}

class _StoreMainWidgetState extends State<StoreMainWidget> {
  final GoogleAds _googleAds = GoogleAds();
  bool _isRewardedAdAvailable = true;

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
    return Scaffold(
      backgroundColor: Colors.amber[500],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          'STORE',
          style: AppTextStyles.storeTitle,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (_googleAds.bannerAd != null)
              Align(
                alignment: Alignment.bottomCenter,
                child: SafeArea(
                  child: SizedBox(
                    width: GameConstants.bannerAdWidth,
                    height: GameConstants.bannerAdHeight,
                    child: AdWidget(ad: _googleAds.bannerAd!),
                  ),
                ),
              ),
            _buildCoinSection(),
            _buildStoreItems(),
          ],
        ),
      ),
    );
  }

  Widget _buildCoinSection() {
    return Row(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 0),
          child: Image(
            image: AssetImage('assets/png/store/flutcoin.png'),
            width: 75,
          ),
        ),
        const Text(
          '300',
          style: AppTextStyles.coinAmount,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 80.0),
          child: TextButton(
            onPressed: _handleRewardedAdTap,
            child: const Text(
              'Ad',
              style: AppTextStyles.coinAmount,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStoreItems() {
    return Column(
      children: const [
        StoreBar(
          image: 'ClassicFlutBird.png',
          name: 'Classic\nFlutBird',
          price: 500,
        ),
        StoreBar(
          image: 'RetroFlutBird.png',
          name: 'Retro\nFlutBird',
          price: 500,
          dashType: DashType.retro,
        ),
        StoreBar(
          image: 'DancerFlutBird.png',
          name: 'Dancer\nFlutBird',
          price: 500,
          dashType: DashType.dancer,
        ),
        StoreBar(
          image: 'WhitePrensFlutBird.png',
          name: 'Soul\nFlutBird',
          price: 750,
          dashType: DashType.white,
        ),
        StoreBar(
          image: 'TwilightFlutBird.png',
          name: 'Twilight\nFlutBird',
          price: 750,
          dashType: DashType.tw,
        ),
        StoreBar(
          image: 'EvilFlutBird.png',
          name: 'Evil\nFlutBird',
          price: 1000,
          dashType: DashType.evil,
        ),
      ],
    );
  }

  void _handleRewardedAdTap() {
    if (!_isRewardedAdAvailable) return;

    _googleAds.loadRewardedAd(
      showAfterLoad: true,
      onRewardEarned: (reward) {
        setState(() {
          _isRewardedAdAvailable = false;
        });
        _startRewardedAdCooldown();
      },
    );
  }

  void _startRewardedAdCooldown() {
    Future.delayed(
      const Duration(seconds: GameConstants.rewardedAdCooldownSeconds),
      () {
        if (mounted) {
          setState(() {
            _isRewardedAdAvailable = true;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _googleAds.dispose();
    super.dispose();
  }
}
