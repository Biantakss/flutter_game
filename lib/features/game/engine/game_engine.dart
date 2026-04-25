import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import '../obstacles/finish_component.dart';
import '../obstacles/lava_component.dart';
import '../player/player_component.dart';

class StickmanGame extends FlameGame with TapCallbacks, HasCollisionDetection {
  late PlayerComponent player;

  // Callback ke Flutter widget
  VoidCallback? onGameOver;
  VoidCallback? onFinish;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Background
    add(
      SpriteComponent(
        sprite: await loadSprite('background.jpeg'),
        size: size,
        position: Vector2.zero(),
        priority: -10,
      ),
    );

    // Ground
    add(
      RectangleComponent(
        position: Vector2(0, size.y - 60),
        size: Vector2(size.x, 60),
        paint: Paint()..color = const Color(0xFF163D1D),
      ),
    );

    player = PlayerComponent();
    add(player);

    // === OBSTACLES ===

    // Lava 1
    add(LavaComponent(position: Vector2(300, size.y - 90)));

    // Box obstacle
    // add(BoxComponent(position: Vector2(480, size.y - 115)));

    add(LavaComponent(position: Vector2(600, size.y - 90)));

    // Garis Finish
    add(
      FinishComponent(
        position: Vector2(800, size.y - 60 - 200), // tepat di atas ground
        groundY: size.y - 60,
      ),
    );
  }

  @override
  void onTapDown(TapDownEvent event) {
    player.jump();
    super.onTapDown(event);
  }

  void triggerGameOver() {
    pauseEngine();
    onGameOver?.call();
  }

  void triggerFinish() {
    pauseEngine();
    onFinish?.call();
  }
}
