import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class FinishComponent extends PositionComponent with HasGameRef {
  final double groundY;

  FinishComponent({required Vector2 position, required this.groundY})
    : super(position: position, size: Vector2(24, 220), priority: 9);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Tiang finish
    add(
      RectangleComponent(
        position: Vector2(10, 0),
        size: Vector2(5, 220),
        paint: Paint()..color = Colors.white,
        priority: 1,
      ),
    );

    // Papan checkered (kotak-kotak hitam putih)
    const int cols = 3;
    const int rows = 6;
    const double cellW = 22;
    const double cellH = 14;

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final bool isBlack = (r + c) % 2 == 0;
        add(
          RectangleComponent(
            position: Vector2(c * cellW, r * cellH),
            size: Vector2(cellW, cellH),
            paint: Paint()..color = isBlack ? Colors.black : Colors.white,
            priority: 2,
          ),
        );
      }
    }

    // Hitbox hanya di area tiang
    add(RectangleHitbox(position: Vector2(8, 0), size: Vector2(10, 220)));
  }
}
