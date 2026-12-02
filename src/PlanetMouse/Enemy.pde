// Amani Liu
  class Enemy {
  float x, y, speed;
  int w, h, health, damage;
  boolean alive; // checks if the enemy is alive if the player has defeated it
  PImage vikyImg;
  Attack enemyProjectile;

  Enemy(float startX, float startY) {
    x = startX;
    y = startY;
    w = 80;
    h = 80;
    speed = -2;
    health = 50;
    damage = 10;
    alive = true;
    vikyImg = loadImage("normalvicky.png");

    // Code which creates the enemy's projectile
    enemyProjectile = new Attack(x + w / 2, y + h / 2, 0);
  }

  void display() {
    if (alive == true) {
      // Code which moves the enemy left and right
      x = x + speed;

      // Turn around when hitting the left or right edge of the screen
      if (x < 0 || x > width - w) {
        speed = speed * -1;
      }

      // Code to draw the enemy
      imageMode(CORNER);
      image(vikyImg, x, y, w, h);
    }
  }

  void aimAt(Player p) {
    // Code which puts the projectile at the center of the enemy
    enemyProjectile.x = x + w / 2;
    enemyProjectile.y = y + h / 2;

    // Code to make the enemy’s fire at the player
    float dx = p.x - enemyProjectile.x;
    float dy = p.y - enemyProjectile.y;
    float totalDist = dist(enemyProjectile.x, enemyProjectile.y, p.x, p.y);

    // Makes enemy aim projectile toward the player at a speed of 6
    if (totalDist > 0) {
      enemyProjectile.speedX = (dx / totalDist) * 6;
      enemyProjectile.speedY = -(dy / totalDist) * 6;
    }
  }

  void shoot(Player p) {
    if (alive == true) {
      enemyProjectile.move();
      enemyProjectile.display();

      // Collision for projectile and player
      float distance = dist(p.x, p.y, enemyProjectile.x, enemyProjectile.y);
      if (distance < 35) {
        p.health = p.health - damage;
        aimAt(p);
      }

      // makes the projectile delete itself and then fires a new one if it goes off the screen (so a computer's Ram doesn’t get) fried
      if (enemyProjectile.isOffScreen() == true) {
        aimAt(p);
      }
    }
  }
}
