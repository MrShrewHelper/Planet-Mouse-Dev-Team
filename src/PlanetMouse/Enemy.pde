// Amani Liu

class Enemy {
  float x, y, speed, health, damage;
  int w, h;
  boolean alive; // checks if the enemy is alive or defeated
  PImage vikyImg;
  Attack enemyProjectile;
  Timer objDist;

  Enemy(float startX, float startY) {
    x = startX;
    y = startY;
    w = 80;
    h = 80;
    speed = 5;
    health = 50;
    damage = 10;
    alive = true;
    vikyImg = loadImage("normalvicky.png");

    // Creates the projectile and cooldown timer
    objDist = new Timer(2000);
    objDist.start();
    enemyProjectile = new Attack(x + w / 2, y + h / 2, 0);
  }

  void takeDamage(float amount) {
    health -= amount;
    if (health <= 0) {
      health = 0;
      alive = false;
    }
  }

  boolean hits(float bx, float by, float bw, float bh) {
    if (!alive || health <= 0) return false;
    return bx + bw > x && bx < x + w && by + bh > y && by < y + h;
  }

  void display() {
    if (health <= 0) {
      alive = false;
    }

    if (alive) {
      // Move enemy left and right
      x = x + speed;

      // Turn around when hitting screen edges
      if (x < 0 || x > width - w) {
        speed = speed * -1;
      }

      // Draw enemy sprite
      imageMode(CORNER);
      if (vikyImg != null) {
        image(vikyImg, x, y, w, h);
      } else {
        fill(#C94A4A);
        rect(x, y, w, h);
      }
    }
  }

  void aimAt(Player p) {
    // Projectile starts at the center of the enemy
    enemyProjectile.x = x + w / 2;
    enemyProjectile.y = y + h / 2;

    // Aim directly toward the player's position
    float dx = p.x - enemyProjectile.x;
    float dy = p.y - enemyProjectile.y;
    float totalDist = dist(enemyProjectile.x, enemyProjectile.y, p.x, p.y);

    if (totalDist > 0) {
      enemyProjectile.speedX = (dx / totalDist) * 10;
      enemyProjectile.speedY = -(dy / totalDist) * 10;
    }
  }

  void shoot(Player p) {
    if (health <= 0) {
      alive = false;
    }

    if (alive) {
      enemyProjectile.move();
      enemyProjectile.display();

      // Collision between enemy projectile and player
      float distance = dist(p.x, p.y, enemyProjectile.x, enemyProjectile.y);
      if (distance < 35) {
        p.health = p.health - damage;
        enemyProjectile.x = -1000;
        enemyProjectile.y = -1000;
      }

      if (objDist.isFinished()) {
        aimAt(p);
        objDist.start();
      }
    }
  }
}
