//Amani & David
class Attack {
  float x, y, speedX, speedY;
  int w, h;
  PImage b1;

  Attack(float startX, float startY, float startSpeed) {
    x = startX;
    y = startY;
    w = 40;
    h = 40;
    speedX = 6;
    speedY = startSpeed;
    b1 = loadImage("vikyBomb.png");
  }

  void display() {
    imageMode(CENTER);
    image(b1, x, y,w,h);
  }

  void move() {
    x = x + speedX;
    y = y - speedY;
  }

  boolean isOffScreen() {
    if (y > height + 10 || y < -10 || x < -10 || x > width + 10) {
      return true;
    } else {
      return false;
    }
  }
}
