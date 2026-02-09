class ProductConstants {
  static ProductConstants? _instance;
  static ProductConstants get instance {
    _instance ??= ProductConstants._init();
    return _instance!;
  }

  ProductConstants._init();

  final String appName = 'Flut Bird';
  final String apiUrl = '';
  final String backgroundSound = 'sounds/flp.mp3';
  final String jumpSound = 'sounds/jump.mp3';
}
