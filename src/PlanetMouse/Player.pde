//Jayden
// Player Class
class Player {
  float x, y, velocityX, velocityY, radius, w, h, damage, health; // Jaydens original physics code
  int Djump, facing;
  boolean ground, leftPressed, rightPressed;
  PImage playerImgLeft;
  PImage playerImgRight;
  int dashFrames = 0;
  playerAttack pP;
  Enemy e;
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
    damage=10;

    // Code for each way the player is facing
    playerImgLeft = loadImage("UMP.png");
    playerImgRight = createImage(playerImgLeft.width, playerImgLeft.height, ARGB);
    for (int px = 0; px < playerImgLeft.width; px++) {
      for (int py = 0; py < playerImgLeft.height; py++) {
        playerImgRight.set(playerImgLeft.width - 1 - px, py, playerImgLeft.get(px, py));
      }
    }
  }

  void display() {
    imageMode(CENTER);
    if (facing == 1) {
      image(playerImgLeft, x, y, radius * 3.6, radius * 3.6);
    } else {
      image(playerImgRight, x, y, radius * 3.6, radius * 3.6);
    }
  }

  // Jayden Liu
  void move() {
    // Apply gravity when in the air (ensure 'gravity' is defined globally)
    if (ground == false) {
      velocityY = velocityY + gravity;
    }


    if (dashFrames > 0) {
      if (facing == 1) velocityX = 20;
      if (facing == -1) velocityX = -20;
      dashFrames = dashFrames - 1;
    } else {
      if (leftPressed == true) {
        velocityX = -5;
        facing = -1;
      } else if (rightPressed == true) {
        velocityX = 5;
        facing = 1;
      } else {
        velocityX = velocityX * 0.7;
      }
    }

    // Update position
    x = x + velocityX;
    y = y + velocityY;

    // Keeps player on the screen
    if (x < 0) {
      x = 0;
    }
    if (x > width) {
      x = width;
    }


    float playerBottom = y + radius * 1.8;
    if (playerBottom >= groundLevel) {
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

  void aimAt() {
    // Projectile starts at the center of the player
    pP.x = x;
    pP.y = y;

    // Aim toward the mouse cursor
    float dx = mouseX - x;
    float dy = mouseY - y;
    float totalDist = dist(pP.x, pP.y, mouseX, mouseY);

    if (totalDist > 0) {
      pP.speedX = (dx / totalDist) * 10;
      pP.speedY = (dy / totalDist) * 10;
    }

    float distance = dist(e.x, e.y, pP.x, pP.y);
    if (distance-e.x < 35 && distance-e.y < 35) {
      e.health = e.health - damage;
      pP.x = -1000;
    }
  }

  void shoot() {

    if (mousePressed == true && c.isFinished()) {
      pP.move();
      pP.display();
      c.start();
    }
  }
}
