// David Madden, Amani Liu, Jayden Liu, Dylan Cheng

float gravity = 0.6;
float groundLevel = 500;
int gameState = 0; // 0 = start screen, 3 = gameplay
Button startBtn;
int level = 1; // Change to 10 to test the boss fight directly
int bulletDamage = 10;

Player player;
ArrayList<playerAttack> bullets; // Stores all active cheeseball projectiles
Enemy virks1, virks2, virks3;
Boss boss;
Platform[] platforms = new Platform[4];
Timer dash, c;

void setup() {
  size(1000, 600);
  frameRate(60);

  c = new Timer(400);
  c.start();

  dash = new Timer(2000);
  dash.start();

  player = new Player();
  bullets = new ArrayList<playerAttack>();

  virks1 = new Enemy(700, groundLevel - 80);
  virks2 = new Enemy(500, groundLevel - 80);
  virks3 = new Enemy(300, groundLevel - 80);
  // Boss uses imageMode(CENTER) with h = 250, so y = groundLevel - 125 rests on the ground
  boss = new Boss(750, groundLevel - 125);

  for (int i = 0; i < platforms.length; i++) {
    platforms[i] = new Platform();
  }

  startBtn = new Button(width / 2 - 100, 300, 200, 50, "START", color(141, 153, 183), color(93, 101, 120));
}

void draw() {
  if (gameState == 0) {
    background(200);
    fill(0);
    textSize(50);
    textAlign(CENTER, CENTER);
    text("MENU for now", width / 2, 150);

    startBtn.mouseOver(mouseX, mouseY);
    startBtn.display();
  } else if (gameState == 3) {
    background(#D3D3D3);

    // Game over check
    if (player.health <= 0) {
      textSize(50);
      textAlign(CENTER, CENTER);
      fill(#FF0000);
      text("GAME OVER", width / 2, height / 2);
      return;
    }

    // Draw ground
    fill(#696969);
    noStroke();
    rect(0, groundLevel, width, height - groundLevel);

    // UI (Level, Dash status, Health)
    fill(0);
    textSize(24);
    textAlign(LEFT);
    text("Level: " + level, 20, 40);

    textSize(18);
    text(dash.isFinished() ? "Dash: READY (SHIFT)" : "Dash: Recharging...", 20, 70);

    textSize(24);
    textAlign(RIGHT);
    text("Health: " + player.health, width - 20, 40);

    // Reset ground check so player falls off platforms
    player.ground = false;

    player.move();
    player.display();
    for (int i = bullets.size() - 1; i >= 0; i--) {
      playerAttack b = bullets.get(i);
      b.move();
      b.display();

      boolean bulletUsed = b.isOffScreen();

      // Check regular enemies before Level 10
      if (!bulletUsed && level < 10) {
        if (level > 0 && virks1.alive && virks1.hits(b.x, b.y, b.w, b.h)) {
          virks1.takeDamage(bulletDamage);
          bulletUsed = true;
        } else if (level > 3 && virks2.alive && virks2.hits(b.x, b.y, b.w, b.h)) {
          virks2.takeDamage(bulletDamage);
          bulletUsed = true;
        } else if (level > 5 && virks3.alive && virks3.hits(b.x, b.y, b.w, b.h)) {
          virks3.takeDamage(bulletDamage);
          bulletUsed = true;
        }
      }

      // Check boss on Level 10
      if (!bulletUsed && level == 10 && boss.alive) {
        if (boss.hits(b.x, b.y, b.w, b.h)) {
          boss.takeDamage(bulletDamage);
          bulletUsed = true;
        }
      }

      if (bulletUsed) {
        bullets.remove(i);
      }
    }

    // Platforms and landing detection
    for (int i = 0; i < platforms.length; i++) {
      platforms[i].display();
      platforms[i].checkLanding(player);
    }

    // Regular enemies before Level 10
    if (level < 10) {
      if (level > 0 && virks1.alive) {
        virks1.display();
        virks1.shoot(player);
      }
      if (level > 3 && virks2.alive) {
        virks2.display();
        virks2.shoot(player);
      }
      if (level > 5 && virks3.alive) {
        virks3.display();
        virks3.shoot(player);
      }
    }

    // Boss fight on Level 10
    if (level == 10 && boss.alive) {
      boss.display();
      boss.shoot(player);
    }
//level
    if (player.x >= width && level < 10) {
      player.x = 50;
      player.velocityY = 0;
      level++;
      bullets.clear();

      // Respawn enemies for the new level
      virks1 = new Enemy(700, groundLevel - 80);
      virks2 = new Enemy(500, groundLevel - 80);
      virks3 = new Enemy(300, groundLevel - 80);

      for (int i = 0; i < platforms.length; i++) {
        platforms[i] = new Platform();
      }
    }

    // Keep player inside arena on Level 10
    if (level == 10) {
      player.x = constrain(player.x, 0, width);
    }

    // Victory screen when boss is defeated on Level 10
    if (level == 10 && (!boss.alive || boss.health <= 0)) {
      rectMode(CORNER);
      fill(#1399BC);
      rect(0, 0, width, height);
      fill(#FFE817);
      textSize(60);
      textAlign(CENTER, CENTER);
      text("You Win!", width / 2, height / 2);
      noLoop();
    }
  }
}

void keyPressed() {
  if (gameState == 3) {
    if (key == 'a' || key == 'A') {
      player.leftPressed = true;
    }
    if (key == 'd' || key == 'D') {
      player.rightPressed = true;
    }
    if (key == 'w' || key == 'W') {
      player.jump();
    }
    if ((key == CODED && keyCode == SHIFT) && dash.isFinished()) {
      int dashDir = 0;
      if (player.velocityX > 0 || player.rightPressed) {
        dashDir = 1;
      } else if (player.velocityX < 0 || player.leftPressed) {
        dashDir = -1;
      }

      if (dashDir != 0) {
        player.x = constrain(player.x + (200 * dashDir), 0, width);
        dash.start();
      }
    }
  }
}

void keyReleased() {
  if (key == 'a' || key == 'A') {
    player.leftPressed = false;
  }
  if (key == 'd' || key == 'D') {
    player.rightPressed = false;
  }
}

void mousePressed() {
  // Fire a new cheeseball toward the mouse cursor during gameplay
  if (gameState == 3 && c.isFinished()) {
    playerAttack newBullet = new playerAttack(player.x, player.y, 40, 40);
    float dx = mouseX - player.x;
    float dy = mouseY - player.y;
    float totalDist = dist(player.x, player.y, mouseX, mouseY);

    if (totalDist > 0) {
      newBullet.speedX = (dx / totalDist) * 12;
      newBullet.speedY = (dy / totalDist) * 12;
    }
    bullets.add(newBullet);
    c.start();
  }
}

void mouseReleased() {
  if (gameState == 0 && startBtn.hover) {
    dash.start();
    c.start();
    gameState = 3;
  }
}
