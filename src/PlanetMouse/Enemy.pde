// Amani Liu



class Enemy {
  float x, y, speed, health, damage;
  int w, h;
  boolean alive; // checks if the enemy is alive if the player has defeated it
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






    // creates teh new projectile
    objDist = new Timer(2000);
    objDist.start();
    enemyProjectile = new Attack(x + w / 2, y + h / 2, 0);
    
  }

  void display() {
    if (alive == true) {
      // code which makes enemy move left/right
      x = x + speed;

      // turns around when hitting the edge of the screen
      if (x < 0 || x > width - w) {
        speed = speed * -1;
      }

      // makes the enemy
      imageMode(CORNER);
      image(vikyImg, x, y, w, h);
    }else if(alive == false) {
    noLoop();
    }
  }

  void aimAt(Player p) {
    // projectile starts at the cneter of the enemy
    enemyProjectile.x = x + w / 2;
    enemyProjectile.y = y + h / 2;

    // enemy fires at player
    float dx = p.x - enemyProjectile.x;
    float dy = p.y - enemyProjectile.y;
    float totalDist = dist(enemyProjectile.x, enemyProjectile.y, p.x, p.y);

    // enemy projectiles fire art speed of 6
    if (totalDist > 0) {
      enemyProjectile.speedX = (dx / totalDist) * 10;
      enemyProjectile.speedY = -(dy / totalDist) * 10;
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
        enemyProjectile.x = -1000;
      }
      if (objDist.isFinished()) {
        aimAt(p);
        objDist.start();
      }
    }
    if(health<=0){
alive=false;
    }
  }
}
