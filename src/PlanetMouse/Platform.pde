class Platform {
  float x, y;
  float w, h;
  float leftLimit, rightLimit;   // the platform turns around at these x positions
  float speed;

  Platform(float x, float y, float w, float leftLimit, float rightLimit, float speed) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = 20;
    this.leftLimit = leftLimit;
    this.rightLimit = rightLimit;
    this.speed = speed;
  }

  void update() {
    x = x + speed;
    if (x <= leftLimit || x >= rightLimit) {
      speed = speed * -1;   // turn around
    }
  }

  void display() {
    fill(#5F0FA2);
    noStroke();
    rect(x, y, w, h, 4);
  }

 
  boolean playerIsOnTop() {
  
    if (velocityY < 0) {
      return false;
    }

    float playerLeft = playerX - playerRadius;
    float playerRight = playerX + playerRadius;
    float playerFeet = playerY + playerRadius;

    
    boolean lineUp = playerRight > x && playerLeft < x + w;

    
    boolean feetTouching = playerFeet >= y && playerFeet <= y + h;

   
    return lineUp && feetTouching;
  }
}
