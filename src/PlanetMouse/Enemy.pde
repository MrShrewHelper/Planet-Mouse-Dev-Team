//Amani
class Enemy {
  float x, y;                  
  float leftLimit, rightLimit;
  float speed = 1.2;

  Enemy(float x, float y, float leftLimit, float rightLimit) {
    this.x = x;
    this.y = y;
    this.leftLimit = leftLimit;
    this.rightLimit = rightLimit;
  }

  void update() {
    x = x + speed;
    if (x <= leftLimit || x >= rightLimit) {
      speed = speed * -1;
    }
  }

  void display() {
    fill(200, 40, 40);
    noStroke();
    ellipse(x, y, 30, 30);
  }
}
