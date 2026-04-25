import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class LavaComponent extends RectangleComponent with HasGameRef {
  LavaComponent({required Vector2 position})
    : super(
        position: position,
        size: Vector2(60, 28), // ← diperkecil dari 120x45
        priority: 9,
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    paint = Paint()..color = Colors.deepOrangeAccent;
    add(RectangleHitbox());

    // Efek glow dalam
    add(
      RectangleComponent(
        position: Vector2(4, 4),
        size: Vector2(52, 12), // ← disesuaikan
        paint: Paint()..color = Colors.orange.withOpacity(0.55),
        priority: 1,
      ),
    );
  }
}
