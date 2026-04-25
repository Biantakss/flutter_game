import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:stickman/features/game/engine/game_engine.dart';

import '../obstacles/box_component.dart';
import '../obstacles/finish_component.dart';
import '../obstacles/lava_component.dart';

class PlayerComponent extends SpriteComponent
    with HasGameRef<StickmanGame>, CollisionCallbacks {
  double speed = 170;
  double velocityY = 0;
  double gravity = 900;
  bool isJumping = false;
  bool isDead = false;

  final double groundY = 250;

  PlayerComponent()
    : super(size: Vector2(55, 80), position: Vector2(80, 250), priority: 10);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await Sprite.load('stickman.png');
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (isDead) return;

    position.x += speed * dt;

    if (position.x > 900) {
      position.x = -50;
    }

    velocityY += gravity * dt;
    position.y += velocityY * dt;

    if (position.y >= groundY) {
      position.y = groundY;
      velocityY = 0;
      isJumping = false;
    }
  }

  void jump() {
    if (!isJumping && !isDead) {
      velocityY = -420;
      isJumping = true;
    }
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    // Game over hanya jika kena lava
    if (other is LavaComponent) {
      isDead = true;
      gameRef.triggerGameOver();
    }

    // Kena box → tidak game over, player berhenti/loncat balik
    if (other is BoxComponent) {
      velocityY = -250; // mental ke atas sedikit
      isJumping = true;
    }

    if (other is FinishComponent) {
      isDead = true;
      gameRef.triggerFinish();
    }
  }
}
