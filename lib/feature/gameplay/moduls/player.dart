import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/flame.dart';
import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/text_style.dart';
import 'package:gameapp/core/extension/context_extension.dart';
import 'package:gameapp/core/services/logger_service.dart';
import 'package:gameapp/product/navigate/navigation_enums.dart';
import 'package:gameapp/product/services/user_service.dart';
import 'package:provider/provider.dart';

import '../../../core/services/navigation_service.dart';
import '../../../product/providers/general_provider.dart';

class Player extends SpriteAnimationComponent
    with CollisionCallbacks, HasGameRef {
  Player() : super(position: Vector2.all(100), size: Vector2.all(50));

  final velocity = Vector2(0, 150);

  @override
  Future<void> onLoad() async {
    try {
      final dashType = NavigationService.instance.context.read<GeneralProvider>().dashType;
      final imagePath = dashType != null
          ? 'dashs/${dashType.asset}'
          : 'dash.png';
      final textureSize = dashType?.size.toDouble() ?? 16.0;
      
      animation = SpriteAnimation.fromFrameData(
        await Flame.images.load(imagePath),
        SpriteAnimationData.sequenced(
          amount: 3,
          textureSize: Vector2.all(textureSize),
          stepTime: 0.12,
        ),
      );
      add(CircleHitbox());
    } catch (e, stackTrace) {
      LoggerService.instance.error(
        'Failed to load player sprite',
        error: e,
        stackTrace: stackTrace,
        tag: 'Player',
      );
      rethrow;
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.y += velocity.y * dt;
  }

  @override
  void onCollisionStart(Set<Vector2> _, PositionComponent other) {
    super.onCollisionStart(_, other);
    gameRef.pauseEngine();
    _handleGameOver();
  }

  void _handleGameOver() {
    try {
      final generalProvider = NavigationService.instance.context.read<GeneralProvider>();
      final currentScore = generalProvider.currentScore;
      final user = generalProvider.user;
      
      if (user != null && user.id != null) {
        final highScore = user.highScore ?? 0;
        if (currentScore > highScore) {
          UserService.instance.setUserScore(user.id!, currentScore);
          LoggerService.instance.info(
            'New high score achieved: $currentScore',
            tag: 'Player',
          );
        }
      }
      
      showDialog(
        barrierDismissible: false,
        context: NavigationService.instance.context,
        builder: (context) => _buildGameOverDialog(context, currentScore),
      );
    } catch (e, stackTrace) {
      LoggerService.instance.error(
        'Error handling game over',
        error: e,
        stackTrace: stackTrace,
        tag: 'Player',
      );
      gameRef.resumeEngine();
    }
  }

  Widget _buildGameOverDialog(BuildContext context, int score) {
    return AlertDialog(
      backgroundColor: Colors.teal,
      title: const Text(
        'GAME OVER',
        style: AppTextStyles.titleMedium,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'SCORE: $score',
                style: AppTextStyles.titleMedium.copyWith(color: Colors.white),
              ),
            ],
          ),
          Card(
            color: Colors.white,
            child: Image.asset(
              'assets/png/flutGif.gif',
              height: context.height / 4,
            ),
          ),
        ],
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            NavigationService.instance.navigateToPageClear(NavEnums.menu);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
          ),
          child: const Text(
            'MAIN MENU',
            style: AppTextStyles.buttonMedium,
          ),
        ),
        ElevatedButton(
          onPressed: () {
            NavigationService.instance.navigateToPageClear(NavEnums.gameplay);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
          ),
          child: const Text(
            'RESTART',
            style: AppTextStyles.buttonMedium,
          ),
        ),
      ],
    );
  }

  void fly() {
    add(
      MoveByEffect(
        Vector2(0, -100),
        EffectController(
          duration: 0.2,
          curve: Curves.decelerate,
        ),
      ),
    );
  }
}
