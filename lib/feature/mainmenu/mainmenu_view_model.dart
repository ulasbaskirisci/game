import 'package:audioplayers/audioplayers.dart';
import 'package:gameapp/core/services/logger_service.dart';
import 'package:gameapp/core/services/navigation_service.dart';
import 'package:gameapp/product/constants/product_constants.dart';
import 'package:gameapp/product/providers/general_provider.dart';
import 'package:provider/provider.dart';
import 'package:stacked/stacked.dart';

class MainMenuViewModel extends BaseViewModel {
  AudioPlayer get _audioPlayer =>
      NavigationService.instance.context.read<GeneralProvider>().audioPlayer;

  void onViewModelReady() {
    _initBackgroundMusic();
  }

  Future<void> _initBackgroundMusic() async {
    try {
      await _audioPlayer
          .setSourceAsset(ProductConstants.instance.backgroundSound);
      await _audioPlayer
          .play(AssetSource(ProductConstants.instance.backgroundSound));
      await _audioPlayer.setReleaseMode(ReleaseMode.loop);
    } catch (e, stackTrace) {
      LoggerService.instance.error(
        'Failed to initialize background music',
        error: e,
        stackTrace: stackTrace,
        tag: 'MainMenuViewModel',
      );
    }
  }

  Future<void> playJumpSound() async {
    try {
      await _audioPlayer.setSourceAsset(ProductConstants.instance.jumpSound);
      await _audioPlayer.play(AssetSource(ProductConstants.instance.jumpSound));
    } catch (e, stackTrace) {
      LoggerService.instance.warning(
        'Failed to play jump sound',
        error: e,
        stackTrace: stackTrace,
        tag: 'MainMenuViewModel',
      );
    }
  }
}
