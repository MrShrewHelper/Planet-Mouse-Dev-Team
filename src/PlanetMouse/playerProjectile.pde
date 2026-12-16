//David + Jayden
class playerAttack {
  float speedX, speedY; // Added X and Y speeds so it can aim in any direction
  PImage c1;
  float x, y, w, h;

  playerAttack(float x, float y, float w, float h) {
    this.x = x;
    this.y = y;
    this.speedX = 0;
    this.speedY = 0;
    this.w=40;
    this.h=40;
    c1 = loadImage("cheeseball.png");
  }

  void display() {
    imageMode(CENTER);
    image(c1, x, y, w, h);
  }

  void move() {
    // Move smoothly using the velocity calculated in aimAt() in Player class
    x = x + speedX;
    y = y + speedY;
  }

  boolean isOffScreen() {
    // Check all four edges of the screen, not just the top
    if (x < -10 || x > width + 10 || y < -10 || y > height + 10) {
      return true;
    } else {
      return false;
    }
  }
}
