//Jayden
// Player Class
class Player {
  float x, y, velocityX, velocityY, radius; // Jayden’s original physics code
  int Djump, health, facing;
  boolean ground, leftPressed, rightPressed;
  PImage playerImgLeft;
  PImage playerImgRight;

  Player() {
    x = 200;
    y = 100;
    velocityX = 0;
    velocityY = 0;
    radius = 25;
    Djump = 0;
    health = 100;
    facing = -1; // -1 is left, 1 is right
    ground = false;
    leftPressed = false;
    rightPressed = false;

    // Code for each way the player is facing
    playerImgLeft = loadImage("UMP.png");
    playerImgRight = createImage(playerImgLeft.width, playerImgLeft.height, ARGB); 
// note: ARGB just makes it so the image’s background stays transparent
    for (int px = 0; px < playerImgLeft.width; px++) {
      for (int py = 0; py < playerImgLeft.height; py++) {
        playerImgRight.set(playerImgLeft.width - 1 - px, py, playerImgLeft.get(px, py));
      }
    }
  }

  void display() {
    imageMode(CENTER);
    if (facing == -1) {
      image(playerImgLeft, x, y, radius * 3.6, radius * 3.6);
    } else {
      image(playerImgRight, x, y, radius * 3.6, radius * 3.6);
    }
  }
// Jayden Liu
  void move() {
    // Apply gravity when in the air
    if (ground == false) {
      velocityY = velocityY + gravity;
    }

    // Left and right movement
    if (leftPressed == true) {
      velocityX = -5;
      facing = 1;
    } else if (rightPressed == true) {
      velocityX = 5;
      facing = -1;
    } else {
      velocityX = velocityX * 0.7; // friction
    }

    // Update position
    x = x + velocityX;
    y = y + velocityY;

    // Keep player on the screen
    if (x < 0) {
      x = 0;
    }
    if (x > width) {
      x = width;
    }

    // Stops player from falling through the ground
    float playerBottom = y + radius * 1.8;


    if (playerBottom>= groundLevel) {
      y = groundLevel - radius * 1.8;
      velocityY = 0;
      ground = true;
      Djump = 0;
    }
  }

  void jump() {
    if (ground == true || Djump < 2) {
      ground = false;
      velocityY = -12;
      Djump = Djump + 1;
    }
  }
}
