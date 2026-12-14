// David Madden

class Boss {
  float x, y, speed;
  int w, h, health, damage;
  boolean alive; 
  PImage Juan;
  bAttack bossProjectile;
  Timer bp;

  Boss(float startX, float startY) {
    x = startX;
    y = startY;
    w = 250;
    h = 250;
    speed = -2;
    health = 500;
    damage = 30;
    alive = true;
    Juan = loadImage("Juan.png");

    bp = new Timer(1000);
    bp.start();
    bossProjectile = new bAttack(x, y, 0);
  }

  void takeDamage(int amount) {
    health -= amount;
    if (health <= 0) {
      health = 0;
      alive = false;
    }
  }

  boolean hits(float bx, float by, float bw, float bh) {
    if (!alive || health <= 0) return false;
    float left = x - w / 2.0;
    float right = x + w / 2.0;
    float top = y - h / 2.0;
    float bottom = y + h / 2.0;

    return bx + bw > left && bx < right && by + bh > top && by < bottom;
  }

  void display() {
    if (health <= 0) {
      alive = false;
    }

    if (alive) {
      imageMode(CENTER);
      if (Juan != null) {
        image(Juan, x, y, w, h);
      } else {
        fill(#6A2C91);
        rect(x - w / 2.0, y - h / 2.0, w, h);
      }
    }
  }

  void aimAt(Player p) {
    bossProjectile.x = x;
    bossProjectile.y = y;

    // Aim directly toward the player's position
    float dx = p.x - bossProjectile.x;
    float dy = p.y - bossProjectile.y;
    float totalDist = dist(bossProjectile.x, bossProjectile.y, p.x, p.y);

    if (totalDist > 0) {
      bossProjectile.speedX = (dx / totalDist) * +15;
      bossProjectile.speedY = (dy / totalDist) * -15;
    }
  }

  void shoot(Player p) {
    if (health <= 0) {
      alive = false;
    }

    if (alive) {
      bossProjectile.move();
      bossProjectile.display();
      float distance = dist(p.x, p.y, bossProjectile.x, bossProjectile.y);
      if (distance < 40) {
        p.health = p.health - damage;
        bossProjectile.x = -1000;
        bossProjectile.y = -1000;
      }

      if (bp.isFinished()) {
        x = random(120, width - 120);
        y = random(80, 300);
        aimAt(p);
        bp.start();
      }
    }
  }
}
