import 'package:flame/components.dart';
import 'package:flame_basic_game/ant_fitness_game.dart';
import 'package:flutter/material.dart';

class Ant extends SpriteAnimationComponent with HasGameRef<AntFitnessGame> {
  double _movementSpeed = 100;
  double antYPosition = 0;

  late SpriteAnimation walkAnimation;

  Ant({
    required Vector2 startPosition,
    double movementSpeed = 100,
  }) : super(position: startPosition, anchor: Anchor.bottomRight) {
    _movementSpeed = movementSpeed;
    antYPosition = startPosition.y;
  }

  @override
  Future<void> onLoad() async {
    // return super.onLoad();
    final walkSheet = await gameRef.images.load("ant_walk_cropped.png");

    walkAnimation = SpriteAnimation.fromFrameData(
      walkSheet,
      SpriteAnimationData.sequenced(
        amount: 3,
        stepTime: 0.1,
        textureSize: Vector2(90, 50),
      ),
    );

    animation = walkAnimation;
  }

   @override
  void update(double dt) {
    super.update(dt);
    // final minAcceptedY = (gameRef.size.y / 2);
    
    final antWidth = size.x;
    final groundWidth = gameRef.leftGroundBackground.size.x  + (antWidth / 2); // extra ant width to make ant fall after reach the end of ground plus half of ant width
    final platformPositionY = gameRef.leftPlatformComponent.positionY + 50; // extra 50 to make ant looks enter middle grass of platform
    final platformEndPositionX = gameRef.leftPlatformComponent.endPositionX + (antWidth / 2); // extra ant width to make ant fall after reach the end of platform plus half of ant width
    final housePositionX = gameRef.antHouseComponent.positionX;
    final housePositionY = gameRef.antHouseComponent.positionY;
    final houseHighestY = gameRef.size.y / 2 - 20;
    final houseLowestY = housePositionY + 50;
    final seaYPosition = gameRef.seaBackground.seaTopY  + 100; // extra 100 to make ant looks enter middle of water

    final isHouseReached = position.x >= housePositionX && (position.y >= houseHighestY && position.y <= houseLowestY);
    debugPrint("posisition.y: ${position.y}, houseHighestY: $houseHighestY, houseLowestY: $houseLowestY");
    // debugPrint("position.x: ${position.x}, position.y: ${position.y}, groundWidth: ${groundWidth}, seaYPosition: ${seaYPosition}, platformPositionY: ${platformPositionY}, platformEndPositionX: ${platformEndPositionX}, houseXPosition: ${housePositionX}, houseYPosition: ${housePositionY}, houseHighestY: ${houseHighestY}, houseLowestY: ${houseLowestY}");

    // if ant position reach out end of ground, then it will fall to the top platform
    // if the platform is above the ant, then it will fall
    // also if the ant position reach out end of platform then it will fall
    final antIsOutsideGround = position.x >= (groundWidth);
    final antIsOnPlatfomWidthRange = position.x <= platformEndPositionX;
    final mideLane = gameRef.size.y / 2; // 400
    final isOnMinYTopRange = (position.y >= mideLane - 5) && (position.y <= mideLane + 25);
    final isOnPlatformTopRange = (position.y >= platformPositionY - 5 && position.y <= platformPositionY + 10) ; 
    // debugPrint("position.x: ${position.x}, position.y: ${position.y}, platformPositionY: ${platformPositionY}, platformEndPositionX: ${platformEndPositionX}, antIsBelowPlatform: $antIsBelowPlatform, antIsOnPlatfomWidthRange: $antIsOnPlatfomWidthRange, isOnPlatformTopRange: $isOnPlatformTopRange");

    if (antIsOutsideGround) {
      if (antIsOnPlatfomWidthRange){
          // if ant is above the platform, then it will fall too, 
          // but if ant is near the platform, then it will stop falling 
          if (isOnPlatformTopRange){
            position.y = platformPositionY;
          } else {
            position.y += _movementSpeed * dt;
          }

        // if (antIsBelowPlatform){
        //   position.y += _movementSpeed * dt; 
        // } else {
        // }
      } else{
        if (isOnMinYTopRange){
          position.y = mideLane;
        } else {
          position.y += _movementSpeed * dt;
        }
      }
      // if (position.y >= platformPositionY ) {
      //   // if (position.x <= platformEndPositionX) {
      //   //   position.y = platformPositionY;
      //   // } else {
      //   //   position.y += _movementSpeed * dt;
      //   // }
      // } else {
      //   position.y += _movementSpeed * dt;
      // }
    }

      if (position.y >= seaYPosition) {
        removeFromParent();
        gameRef.reduceAntCount();
      }

    if (!isHouseReached) {
      // change position every second
      position.x += _movementSpeed * dt;
    } else {
      removeFromParent();
      gameRef.reduceAntCount();
    }
  }

  void changeAntYPosition(double y){
    position.y = y;
  }
}