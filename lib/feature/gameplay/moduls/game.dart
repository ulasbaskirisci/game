import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:gameapp/core/services/navigation_service.dart';
import 'package:gameapp/feature/gameplay/moduls/score.dart';
import 'package:gameapp/product/providers/general_provider.dart';
import 'package:provider/provider.dart';
import 'box_stack.dart';
import 'ground.dart';
import 'player.dart';
import 'sky.dart';

class FlappyEmberGame extends FlameGame
    with HasCollisionDetection, TapDetector {
  FlappyEmberGame();

  static const double _defaultSpeed = 200.0;
  static const double _boxSpawnInterval = 1.0;
  static const double _usernameTextYPosition = 32.0;

  double speed = _defaultSpeed;
  late final Player _player;

  double _timeSinceBox = 0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _initializeComponents();
  }

  void _initializeComponents() {
    _player = Player();
    add(_player);
    add(Sky());
    add(Ground());
    add(ScreenHitbox());
    add(Score());

    final username = NavigationService.instance.context
            .read<GeneralProvider>()
            .user
            ?.username ??
        '';

    add(TextComponent(
      text: username,
      position: Vector2(0, _usernameTextYPosition),
    ));
  }

  @override
  void onTap() {
    _player.fly();
  }

  @override
  void update(double dt) {
    super.update(dt);
    _updateBoxSpawning(dt);
  }

  void _updateBoxSpawning(double dt) {
    _timeSinceBox += dt;
    if (_timeSinceBox > _boxSpawnInterval) {
      add(BoxStack());
      _timeSinceBox = 0;
    }
  }
}
