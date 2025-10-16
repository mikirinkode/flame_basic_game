import 'package:flame/components.dart';
import 'package:flame_basic_game/ant_fitness_game.dart';
import 'package:flame_basic_game/components/landable_ground.dart';
import 'package:flame_basic_game/components/platform.dart';
import 'package:flame_basic_game/constants.dart';
import 'package:flutter/material.dart';

typedef LandableComponent = PositionComponent;

enum AntDirection {
  leftToRight,
  rightToLeft,
}

class Ant extends SpriteAnimationComponent with HasGameRef<AntFitnessGame> {
  double velocityY = 0.0;
  final double gravity = 500; // adjust as needed
  late double _movementSpeed;
  late AntDirection _direction;
  late String _spritePath;
  double antYPosition = 0;

  late SpriteAnimation walkAnimation;
  late int id;

  // ⭐️ NEW: Field to track the component the ant is attached to
  LandableComponent? _currentPlatform;

  Ant({
    required this.id,
    required String spritePath,
    required AntDirection direction,
    required Vector2 startPosition,
    required Anchor anchor,
    double movementSpeed = 100,
  }) : super(position: startPosition, anchor: anchor) {
    _movementSpeed = movementSpeed;
    _direction = direction;
    antYPosition = startPosition.y;
    _spritePath = spritePath;
  }

  @override
  Future<void> onLoad() async {
    // return super.onLoad();
    final walkSheet = await gameRef.images.load(_spritePath);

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
    final antIsOnLeftGround = position.x >= 0 && (position.x >= gameRef.leftGround.left && position.x <= gameRef.leftGround.right + size.x / 2) && (position.y >= gameRef.leftGround.top + (GameConstants.groundHeightBuffer -10) && position.y <= gameRef.leftGround.top + GameConstants.groundHeightBuffer+ 5);
    final antIsOnMiddleGround = (position.x >= gameRef.middleGround.left && position.x <= gameRef.middleGround.right + size.x / 2) && (position.y >= gameRef.middleGround.top + (GameConstants.groundHeightBuffer -10) && position.y <= gameRef.middleGround.top + GameConstants.groundHeightBuffer+ 5);
    final antIsOnRightGround = (position.x >= gameRef.rightGround.left && position.x <= gameRef.rightGround.right + size.x / 2) && (position.y >= gameRef.rightGround.top + (GameConstants.groundHeightBuffer -10) && position.y <= gameRef.rightGround.top + GameConstants.groundHeightBuffer+ 5);

    final antIsOnLeftPlatform = (position.x >= gameRef.leftPlatform.left && position.x <= gameRef.leftPlatform.right) && (position.y >= gameRef.leftPlatform.top + (GameConstants.platformHeightBuffer -10) && position.y <= gameRef.leftPlatform.top + GameConstants.platformHeightBuffer +5 ); // +5 as tolerance
    final antIsOnRightPlatform = (position.x >= gameRef.rightPlatform.left && position.x <= gameRef.rightPlatform.right) && (position.y >= gameRef.rightPlatform.top + (GameConstants.platformHeightBuffer -10) && position.y <= gameRef.rightPlatform.top + GameConstants.platformHeightBuffer +5 );




    // --- 1️⃣ Move horizontally ---
    if (_direction == AntDirection.leftToRight) {
      position.x += _movementSpeed * dt;
    } else {
      position.x -= _movementSpeed * dt;
    }

    // --- 2️⃣ Check if ant is on any ground/platform ---
    bool onAnyGround = false;
    if (antIsOnLeftGround || antIsOnMiddleGround || antIsOnRightGround || antIsOnLeftPlatform || antIsOnRightPlatform) {
      onAnyGround = true;
      // position.y = gameRef.leftGround.y - height;
      if (antIsOnLeftGround) {
        position.y = gameRef.leftGround.y + GameConstants.groundHeightBuffer;
      } else if (antIsOnMiddleGround) {
        position.y = gameRef.middleGround.y + GameConstants.groundHeightBuffer;
      } else if (antIsOnRightGround) {
        position.y = gameRef.rightGround.y + GameConstants.groundHeightBuffer;
      } else if (antIsOnLeftPlatform) {
        position.y = gameRef.leftPlatform.y + GameConstants.platformHeightBuffer;
      } else if (antIsOnRightPlatform) {
        position.y = gameRef.rightPlatform.y + GameConstants.platformHeightBuffer;
      }
    }

    final antHouse = gameRef.antHouse;
  
    debugPrint("top ${antHouse.top}, bottom ${antHouse.bottom}, left ${antHouse.left}, right ${antHouse.right}, center point ${antHouse.centerPoint}, screen width ${gameRef.size.x /2}, screen height ${gameRef.size.y /2}");

    // final housePositionX = gameRef.antHouse.positionX;
    // final housePositionY = gameRef.antHouse.positionY;
    // final houseHighestY = gameRef.size.y / 2 - 20;
    // final houseLowestY = housePositionY + 50;
    bool isHouseReached = false;
    if (_direction == AntDirection.leftToRight) {
      isHouseReached = position.x >= antHouse.left + antHouse.width * 0.2  && (position.y >= antHouse.top && position.y <= antHouse.bottom);
    } else {
      isHouseReached = position.x <= antHouse.right - antHouse.width * 0.7 && (position.y >= antHouse.top && position.y <= antHouse.bottom);
    }

    // bool isHouseReached = false;
    // if (position.x >= housePositionX &&
    //     (position.y >= houseHighestY && position.y <= houseLowestY)) {
    //   isHouseReached = true;
    // }

    // final isHouseReached = position.x >= housePositionX &&
    //     (position.y >= houseHighestY && position.y <= houseLowestY);

    if (isHouseReached) {
      removeFromParent();
      gameRef.reduceAntCount();
    } 

    final seaYPosition = gameRef.seaBackground.seaTopY +
        100; // extra 100 to make ant looks enter middle of water

    if (position.y >= seaYPosition) {
      removeFromParent();
      gameRef.reduceAntCount();
    }

    // for (final ground in [
    //   gameRef.leftGround,
    //   gameRef.middleGround,
    //   gameRef.rightGround,
    //   gameRef.leftPlatform,
    //   gameRef.rightPlatform,
    // ]) {
    //   if (isAboveGround(ground)) {
    //     onAnyGround = true;

    //     // Snap ant on top of ground
    //     position.y = ground.y - height;

    //     break;
    //   }
    // }

    // --- 3️⃣ Apply gravity if not on ground ---
    if (!onAnyGround) {
      velocityY += gravity * dt;
      position.y += velocityY * dt;
    } else {
      velocityY = 0;
    }
  }

  bool isAboveGround(LandableGround ground) {
    final antBottom = y + height; // ant's bottom edge
    final groundTop = ground.y; // ground's top edge

    // Check if horizontally within the ground
    final horizontallyAligned =
        x + width > ground.x && x < ground.x + ground.width;

    // Check if ant is standing on top (close enough vertically)
    final verticallyAligned =
        (antBottom - groundTop).abs() < 5; // adjust tolerance

    return horizontallyAligned && verticallyAligned;
  }

// @override
//   void update(double dt) {
//     super.update(dt);

//     // --------------------------------------------------------
//     // ⭐️ STEP 1: Apply Platform Movement (if attached)
//     // --------------------------------------------------------
//     if (_currentPlatform != null) {
//       // Check if it's a dynamic platform (like PlatformComponent)
//       if (_currentPlatform is PlatformComponent) {
//         final dynamicPlatform = _currentPlatform as PlatformComponent;

//         // Calculate the movement delta of the platform since the last frame
//         final deltaX = dynamicPlatform.position.x - dynamicPlatform.lastPosition.x;
//         final deltaY = dynamicPlatform.position.y - dynamicPlatform.lastPosition.y;

//         // Move the ant by the same amount as the platform moved
//         position.x += deltaX;
//         position.y += deltaY;
//       }
//       // Note: If it's a GroundComponent, deltaX and deltaY will be 0, so no movement is applied.
//     }

//     // --------------------------------------------------------
//     // ⭐️ STEP 2: Collision Detection and Attachment
//     // --------------------------------------------------------

//     // The previous collision checks were good, but let's simplify them to look for a **landing surface**.
//     // We are checking if the ANT's bottom edge (position.y) is near the platform's top edge (platform.top).

//     // Ant's bottom edge Y position: position.y (since anchor is bottomRight)
//     final antBottomY = position.y;

//     // List all potential landable components
//     final potentialPlatforms = [
//       gameRef.leftGround, gameRef.middleGround, gameRef.rightGround,
//       gameRef.leftPlatform, gameRef.rightPlatform
//     ];

//     LandableComponent? newLandingSurface;
//     double landingYCorrection = 0.0;
//     bool isAntFalling = true;

//     for (var component in potentialPlatforms) {
//       // Check X-overlap
//       final isOverlappingX = position.x > component.left && position.x < component.right + size.x;

//       // Check Y-landing range (ant's foot is slightly above or right at the platform's top)
//       // We use a small buffer to account for the speed of the fall (dt)
//       final platformTop = component.top + GameConstants.platformHeightBuffer; // Use the component's top + buffer
//       final isNearTop = antBottomY < platformTop && antBottomY + (_movementSpeed * dt) >= platformTop;

//       if (isOverlappingX && isNearTop) {
//         newLandingSurface = component;
//         // The Y position the ant should be set to is the platform's top + its buffer
//         landingYCorrection = platformTop;
//         isAntFalling = false;
//         break;
//       }

//       // Also check if the ant is already attached to this component
//       if (_currentPlatform == component) {
//           isAntFalling = false;
//       }
//     }

//     // --------------------------------------------------------
//     // ⭐️ STEP 3: Apply Landing/Falling/Detaching
//     // --------------------------------------------------------

//     if (newLandingSurface != null) {
//       // Ant is landing on a NEW surface or reaffirms current static surface
//       _currentPlatform = newLandingSurface;
//       position.y = landingYCorrection; // Snap the Ant to the exact top Y

//       // If it's a platform, ensure we capture its current position for delta tracking
//       if (newLandingSurface is PlatformComponent) {
//         (newLandingSurface as PlatformComponent).lastPosition.setFrom(newLandingSurface.position);
//       }

//     } else if (isAntFalling) {
//         // Ant is not currently attached, or is moving off the edge. Apply gravity.
//         _currentPlatform = null; // Detach
//         position.y += _movementSpeed * dt;
//     }

//     // Ensure the ant stays on a moving platform if it was already attached
//     // This logic is mostly handled by STEP 1 and the `isAntFalling` check.
//     // If the ant is falling off, `isAntFalling` becomes true, and it detaches.

//     // --------------------------------------------------------
//     // ⭐️ STEP 4: Horizontal Movement and Debugging
//     // --------------------------------------------------------

//     // Ant moves horizontally regardless of its vertical state
//     position.x += _movementSpeed * dt;

//     // Your debug log (you might need to simplify the parameters here since we consolidated the checks)
//     _printDebugLog(
//       position.x,
//       position.y,
//       _currentPlatform == gameRef.leftGround,
//       _currentPlatform == gameRef.middleGround,
//       _currentPlatform == gameRef.rightGround,
//       _currentPlatform == gameRef.leftPlatform,
//       _currentPlatform == gameRef.rightPlatform,
//     );
//   }

  // @override
  // void update(double dt) {
  //   super.update(dt);
  //   // logic to check ant is on some components is:
  //   // check if x is >= 0 and (x is within the component's left and right + half of ant width) and y is on top of the component
  //   // debugPrint("position.x: ${position.x}, position.y: ${position.y}, leftGround.top: ${gameRef.leftGround.top}, leftPlatform.top: ${gameRef.leftPlatform.top}, middleGround.top: ${gameRef.middleGround.top}, rightPlatform.top: ${gameRef.rightPlatform.top}, rightGround.top: ${gameRef.rightGround.top}");

  //   final antIsOnLeftGround = position.x >= 0 && (position.x >= gameRef.leftGround.left && position.x <= gameRef.leftGround.right + size.x / 2) && (position.y <= gameRef.leftGround.top + GameConstants.groundHeightBuffer);
  //   final antIsOnMiddleGround = (position.x >= gameRef.middleGround.left && position.x <= gameRef.middleGround.right + size.x / 2) && (position.y <= gameRef.middleGround.top + GameConstants.groundHeightBuffer);
  //   final antIsOnRightGround = (position.x >= gameRef.rightGround.left && position.x <= gameRef.rightGround.right + size.x / 2) && (position.y <= gameRef.rightGround.top + GameConstants.groundHeightBuffer);

  //   final antIsOnLeftPlatform = (position.x >= gameRef.leftPlatform.left && position.x <= gameRef.leftPlatform.right) && (position.y >= gameRef.leftPlatform.top + (GameConstants.platformHeightBuffer /2) && position.y <= gameRef.leftPlatform.top + GameConstants.platformHeightBuffer);
  //   final antIsOnRightPlatform = (position.x >= gameRef.rightPlatform.left && position.x <= gameRef.rightPlatform.right) && (position.y >= gameRef.rightPlatform.top + (GameConstants.platformHeightBuffer /2) && position.y <= gameRef.rightPlatform.top + GameConstants.platformHeightBuffer);
  //   // final antIsFarFromLeftHeightPlatform = position.y

  //   final antIsFalling =  (!antIsOnLeftGround && !antIsOnMiddleGround && !antIsOnRightGround );
  //   // if (antIsOnLeftPlatform){
  //   //     position.y = gameRef.leftPlatform.top + GameConstants.platformHeightBuffer;
  //   //   } else if (antIsOnRightPlatform){
  //   //     position.y = gameRef.rightPlatform.top + GameConstants.platformHeightBuffer;
  //   //   } else if (antIsFalling) {
  //   //     position.y += _movementSpeed * dt;
  //   //   }
  //   _printDebugLog(
  //     position.x,
  //     position.y,
  //     antIsOnLeftGround,
  //     antIsOnMiddleGround,
  //     antIsOnRightGround,
  //     antIsOnLeftPlatform,
  //     antIsOnRightPlatform,
  //   );

  //   position.x += _movementSpeed * dt;

  // }

  void _printDebugLog(
    double antXPosition,
    double antYPosition,
    bool isOnLeftGround,
    bool isOnMiddleGround,
    bool isOnRightGround,
    bool isOnLeftPlatform,
    bool isOnRightPlatform,
  ) {
    debugPrint(
        "id: ${"z" * id}, antXPosition: $antXPosition, antYPosition: $antYPosition, isOnLeftGround: $isOnLeftGround, isOnMiddleGround: $isOnMiddleGround, isOnRightGround: $isOnRightGround, isOnLeftPlatform: $isOnLeftPlatform, isOnRightPlatform: $isOnRightPlatform");
    // if (isOnLeftGround) {
    //   debugPrint("antXPosition: $antXPosition, antYPosition: $antYPosition, isOnLeftGround: $isOnLeftGround");
    // }
    // if (isOnMiddleGround) {
    //   debugPrint("antXPosition: $antXPosition, antYPosition: $antYPosition, isOnMiddleGround: $isOnMiddleGround");
    // }
    // if (isOnRightGround) {
    //   debugPrint("antXPosition: $antXPosition, antYPosition: $antYPosition, isOnRightGround: $isOnRightGround");
    // }
    // if (isOnLeftPlatform) {
    //   debugPrint("antXPosition: $antXPosition, antYPosition: $antYPosition, isOnLeftPlatform: $isOnLeftPlatform");
    // }
    // if (isOnRightPlatform) {
    //   debugPrint("antXPosition: $antXPosition, antYPosition: $antYPosition, isOnRightPlatform: $isOnRightPlatform");
    // }
  }

  // @override
  // void update(double dt) {
  //   super.update(dt);
  //   // final minAcceptedY = (gameRef.size.y / 2);

  //   final antWidth = size.x;
  //   final leftGroundWidth = gameRef.leftGround.size.x +
  //       (antWidth /
  //           2); // extra ant width to make ant fall after reach the end of ground plus half of ant width
  //   final platformPositionY = gameRef.leftPlatform.positionY +
  //       50; // extra 50 to make ant looks enter middle grass of platform
  //   final platformEndPositionX = gameRef.leftPlatform.right +
  //       (antWidth /
  //           2); // extra ant width to make ant fall after reach the end of platform plus half of ant width
  //   final housePositionX = gameRef.antHouse.positionX;
  //   final housePositionY = gameRef.antHouse.positionY;
  //   final houseHighestY = gameRef.size.y / 2 - 20;
  //   final houseLowestY = housePositionY + 50;
  //   final seaYPosition = gameRef.seaBackground.seaTopY +
  //       100; // extra 100 to make ant looks enter middle of water

  //   final isHouseReached = position.x >= housePositionX &&
  //       (position.y >= houseHighestY && position.y <= houseLowestY);
  //   debugPrint(
  //       "posisition.y: ${position.y}, houseHighestY: $houseHighestY, houseLowestY: $houseLowestY");
  //   // debugPrint("position.x: ${position.x}, position.y: ${position.y}, groundWidth: ${groundWidth}, seaYPosition: ${seaYPosition}, platformPositionY: ${platformPositionY}, platformEndPositionX: ${platformEndPositionX}, houseXPosition: ${housePositionX}, houseYPosition: ${housePositionY}, houseHighestY: ${houseHighestY}, houseLowestY: ${houseLowestY}");

  //   // if ant position reach out end of ground, then it will fall to the top platform
  //   // if the platform is above the ant, then it will fall
  //   // also if the ant position reach out end of platform then it will fall
  //   final antIsOnLeftGround = position.x <= (leftGroundWidth);
  //   final antIsOnPlatfomWidthRange = position.x <= platformEndPositionX;
  //   final mideLane = gameRef.size.y / 2; // 400
  //   final isOnMinYTopRange =
  //       (position.y >= mideLane - 5) && (position.y <= mideLane + 25);
  //   final isOnPlatformTopRange = (position.y >= platformPositionY - 5 &&
  //       position.y <= platformPositionY + 10);
  //   // debugPrint("position.x: ${position.x}, position.y: ${position.y}, platformPositionY: ${platformPositionY}, platformEndPositionX: ${platformEndPositionX}, antIsBelowPlatform: $antIsBelowPlatform, antIsOnPlatfomWidthRange: $antIsOnPlatfomWidthRange, isOnPlatformTopRange: $isOnPlatformTopRange");

  //   if (!antIsOnLeftGround) {
  //     if (antIsOnPlatfomWidthRange) {
  //       // if ant is above the platform, then it will fall too,
  //       // but if ant is near the platform, then it will stop falling
  //       if (isOnPlatformTopRange) {
  //         position.y = platformPositionY; // make ant land on top of platform
  //       } else {
  //         position.y += _movementSpeed * dt;
  //       }
  //     } else {
  //       if (isOnMinYTopRange) {
  //         position.y = mideLane; // make ant land on middle lane
  //       } else {
  //         position.y += _movementSpeed * dt;
  //       }
  //     }
  //   }

  //   if (position.y >= seaYPosition) {
  //     removeFromParent();
  //     gameRef.reduceAntCount();
  //   }

  //   if (!isHouseReached) {
  //     // change position every second
  //     position.x += _movementSpeed * dt;
  //   } else {
  //     position.x += _movementSpeed * dt;
  //     // removeFromParent();
  //     // gameRef.reduceAntCount();
  //   }
  // }

  void changeAntYPosition(double y) {
    position.y = y;
  }
}
