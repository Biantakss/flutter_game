import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class BoxComponent extends RectangleComponent with HasGameRef {
  BoxComponent({required Vector2 position})
      : super(
          position: position,
          size: Vector2(55, 55),
          priority: 9,
        );

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Badan kotak
    paint = Paint()..color = const Color(0xFF8B4513);

    // Border kotak
    add(
      RectangleComponent(
        size: Vector2(55, 55),
        paint: Paint()
          ..color = Colors.transparent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = const Color(0xFF5C2D0A),
        priority: 1,
      ),
    );

    // Highlight atas (biar keliatan 3D)
    add(
      RectangleComponent(
        position: Vector2(3, 3),
        size: Vector2(49, 10),
        paint: Paint()..color = Colors.white.withOpacity(0.18),
        priority: 2,
      ),
    );

    add(RectangleHitbox());
  }
}