import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:spaceshooter/bullets.dart';
import 'package:spaceshooter/space_shooter_game.dart';

// class Player extends PositionComponent {
//   static final _paint = Paint()..color = Colors.white;
//
//   @override
//   void render(Canvas canvas) {
//     canvas.drawRect(size.toRect(), _paint);
//   }
//
//   void move(Vector2 delta) {
//     position.add(delta);
//   }
// }

class Player extends SpriteAnimationComponent
    with HasGameReference<SpaceShooterGame> {
  Player() : super(size: Vector2(100, 150), anchor: Anchor.center);

  late final SpawnComponent _bulletSpawner;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    _bulletSpawner = SpawnComponent(
      period: .2,
      selfPositioning: true,
      factory: (index) {
        return Bullets(position: position + Vector2(0, -height / 2));
      },
      autoStart: false,
    );

    game.add(_bulletSpawner);

    animation = await game.loadSpriteAnimation(
      'player.png',
      SpriteAnimationData.sequenced(
        amount: 4,
        stepTime: .2,
        textureSize: Vector2(32, 48),
      ),
    );

    position = game.size / 2;
  }

  void move(Vector2 delta) {
    position.add(delta);
  }

  void startShooting() {
    _bulletSpawner.timer.start();
  }

  void stopShooting() {
    _bulletSpawner.timer.stop();
  }
}
