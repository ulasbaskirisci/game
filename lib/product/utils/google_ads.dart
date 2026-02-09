import 'dart:ui';

import 'package:gameapp/core/constants/string_ads.dart';
import 'package:gameapp/core/services/logger_service.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class GoogleAds {
  bool isInterstitialShown = false;
  int _score = 0;
  int get score => _score;

  InterstitialAd? _interstitialAd;
  BannerAd? _bannerAd;
  RewardedAd? _rewardedAd;

  InterstitialAd? get interstitialAd => _interstitialAd;
  BannerAd? get bannerAd => _bannerAd;
  RewardedAd? get rewardedAd => _rewardedAd;

  void loadInterstitialAd({bool showAfterLoad = false}) {
    InterstitialAd.load(
      adUnitId: AdStrings.interstitialAd1,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _setupInterstitialAdCallbacks(ad);
          if (showAfterLoad) {
            showInterstitialAd();
          }
        },
        onAdFailedToLoad: (LoadAdError error) {
          _interstitialAd = null;
          LoggerService.instance.warning(
            'Failed to load interstitial ad: ${error.message}',
            error: error,
            tag: 'GoogleAds',
          );
        },
      ),
    );
  }

  void _setupInterstitialAdCallbacks(InterstitialAd ad) {
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (InterstitialAd ad) {
        ad.dispose();
        _interstitialAd = null;
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        ad.dispose();
        _interstitialAd = null;
        LoggerService.instance.warning(
          'Failed to show interstitial ad: ${error.message}',
          error: error,
          tag: 'GoogleAds',
        );
      },
    );
  }

  void showInterstitialAd() {
    if (_interstitialAd != null) {
      _interstitialAd!.show();
    }
  }

  void loadBannerAd({required VoidCallback adLoaded}) {
    _bannerAd = BannerAd(
      adUnitId: AdStrings.bannerAd1,
      request: const AdRequest(),
      size: AdSize.largeBanner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          _bannerAd = ad as BannerAd;
          adLoaded();
        },
        onAdFailedToLoad: (ad, err) {
          ad.dispose();
          _bannerAd = null;
          LoggerService.instance.warning(
            'Failed to load banner ad: ${err.message}',
            error: err,
            tag: 'GoogleAds',
          );
        },
      ),
    )..load();
  }

  void loadRewardedAd({
    bool showAfterLoad = false,
    void Function(RewardItem)? onRewardEarned,
  }) {
    RewardedAd.load(
      adUnitId: AdStrings.rewardedAd1,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _setupRewardedAdCallbacks(ad, onRewardEarned);
          if (showAfterLoad) {
            showRewardedAd(onRewardEarned: onRewardEarned);
          }
        },
        onAdFailedToLoad: (LoadAdError error) {
          _rewardedAd = null;
          LoggerService.instance.warning(
            'Failed to load rewarded ad: ${error.message}',
            error: error,
            tag: 'GoogleAds',
          );
        },
      ),
    );
  }

  void showRewardedAd({void Function(RewardItem)? onRewardEarned}) {
    if (_rewardedAd == null) {
      loadRewardedAd(showAfterLoad: true, onRewardEarned: onRewardEarned);
      return;
    }
    
    _rewardedAd!.show(
      onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
        onRewardEarned?.call(reward);
      },
    );
  }

  void _setupRewardedAdCallbacks(
    RewardedAd ad,
    void Function(RewardItem)? onRewardEarned,
  ) {
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (RewardedAd ad) {
      },
      onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error) {
        ad.dispose();
        _rewardedAd = null;
        LoggerService.instance.warning(
          'Failed to show rewarded ad: ${error.message}',
          error: error,
          tag: 'GoogleAds',
        );
      },
      onAdDismissedFullScreenContent: (RewardedAd ad) {
        ad.dispose();
        _rewardedAd = null;
      },
      onAdImpression: (RewardedAd ad) {
      },
    );
  }

  void dispose() {
    _interstitialAd?.dispose();
    _bannerAd?.dispose();
    _rewardedAd?.dispose();
    _interstitialAd = null;
    _bannerAd = null;
    _rewardedAd = null;
  }
}
