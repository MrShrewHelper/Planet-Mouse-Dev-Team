// David Madden
class Boss {
  int x, y, w, h, health, damage;
  PImage Juan;

  Boss() {
    x = 50;
    y = 50;
    w = 150;
    h = 150;
    health = 100000000;
    damage = 25;
    Juan = loadImage("Juan.png");
  }

  void display() {
    imageMode(CORNER);
    image(Juan, x, y, w, h);
  }

  void shoot(Player p) {
    bossProjectile.move();
    bossProjectile.display();

    // Check if the projectile hits the player
    float distance = dist(p.x, p.y, bossProjectile.x, bossProjectile.y);
    if (distance < 40) {
      p.health = p.health - damage;
      bossProjectile.x = x + w / 2;
      bossProjectile.y = y + h;
    }

    // Reset the projectile if it goes off the bottom of the screen
    if (bossProjectile.isOffScreen() == true) {
      bossProjectile.x = 1000;
      bossProjectile.y = 1000;
    }
  }
}
