// David Madden
class Boss {
  float x, y, speed;
  int w, h, health, damage;
  boolean alive; // checks if the enemy is alive if the player has defeated it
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






    // creates the new projectile
    bp = new Timer(1000);
    bp.start();
      bossProjectile = new bAttack(x + w / 2, y + h / 2, 0);
      
  }

  void display() {
    if (alive == true) {

      // makes the enemy
      imageMode(CENTER);
      image(Juan, x, y, w, h);
    }
  }

  void aimAt(Player p) {
    // projectile starts at the cneter of the enemy
    bossProjectile.x = x + w / 2;
    bossProjectile.y = y + h / 2;

    // enemy fires at player
    float dx = p.x - bossProjectile.x;
    float dy = p.y - bossProjectile.y;
    float totalDist = dist(bossProjectile.x, bossProjectile.y, p.x, p.y);

    // enemy projectiles fire art speed of 6
    if (totalDist > 0) {
      bossProjectile.speedX = (dx / totalDist) * 15;
      bossProjectile.speedY = -(dy / totalDist) * 15;
    }
  }




  void shoot(Player p) {
    if (alive == true) {
      bossProjectile.move();
      bossProjectile.display();

      // Collision for projectile and player
      float distance = dist(p.x, p.y, bossProjectile.x, bossProjectile.y);
      if (distance < 40) {
        p.health = p.health - damage;
        bossProjectile.x = -1000;
      }
      if (bp.isFinished()) {
        x=random(50,900);
        y=random(-50,300);
        aimAt(p);
        bp.start();
      }
    }
  }
}
