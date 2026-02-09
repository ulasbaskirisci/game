import 'dart:ui';

import 'package:flame/components.dart';
import 'package:gameapp/core/services/logger_service.dart';
import 'package:gameapp/core/services/navigation_service.dart';
import 'package:gameapp/product/providers/general_provider.dart';
import 'package:provider/provider.dart';

class Score extends TextComponent {
  static const int _scoreDivisor = 100;
  static const int _scoreIncrement = 1;
  
  final TextComponent scoreText = TextComponent();

  int _score = 0;
  int get score => _score ~/ _scoreDivisor;

  @override
  void render(Canvas canvas) {
    scoreText.text = "Score: $score";
    scoreText.render(canvas);
  }

  @override
  void update(double dt) {
    try {
      _score += _scoreIncrement;
      NavigationService.instance.context.read<GeneralProvider>().currentScore = score;
    } catch (e, stackTrace) {
      LoggerService.instance.warning(
        'Failed to update score',
        error: e,
        stackTrace: stackTrace,
        tag: 'Score',
      );
    }
  }
}
