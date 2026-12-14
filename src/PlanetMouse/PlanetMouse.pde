// David Madden, Amani Liu, Jayden Liu, Dylan Cheng

float gravity = 0.6;
float groundLevel = 500;
int gameState = 0; // 0 is start screen Dylan
Button startBtn;
int level = 1; // You can change the level here to test boss, but we havent made levels work yet

Player player;
ArrayList<playerAttack> bullets; // Stores all active cheeseball projectiles
Enemy virks1, virks2, virks3;
Boss boss;
Attack bossProjectile;
Platform[] platforms = new Platform[4];
Timer dash,c;

void setup() {
  size(1000, 600);
  frameRate(60);
   c = new Timer(500);
    c.start();
  player = new Player();
  bullets = new ArrayList<playerAttack>(); // Initialize the bullet list
  
  virks1 = new Enemy(700, groundLevel - 80);
  virks2 = new Enemy(500, groundLevel - 80);
  virks3 = new Enemy(300, groundLevel - 80);
  dash = new Timer(2000);

  boss = new Boss(700, groundLevel - 80);
  bossProjectile = new Attack(boss.x + boss.w / 2, boss.y + boss.h, -5);

  // This code creates 4 random platforms or calls them into existence
  for (int i = 0; i < platforms.length; i++) {
    platforms[i] = new Platform();
  }
  
  // Start button
  startBtn = new Button(width/2 - 100, 300, 200, 50, "START", color(141, 153, 183), color(93, 101, 120));
}

void draw() {
  if (gameState == 0) {
    background(200);
    fill(0);
    textSize(50);
    textAlign(CENTER, CENTER);
    text("MENU for now", width/2, 150);
    
    startBtn.mouseOver(mouseX, mouseY);
    startBtn.display();
    dash.start();
    
  } else if (gameState == 3) {
    background(#D3D3D3);

    // Code for game over
    if (player.health <= 0) {
      textSize(50);
      textAlign(CENTER, CENTER);
      fill(#FF0000); // red game over text
      text("GAME OVER", width / 2, height / 2);
      return;
    }

    // Draw the ground
    fill(#696969); 
    noStroke();
    rect(0, groundLevel, width, height - groundLevel);

    // Code for UI (Player Hp, Level, and Dash status)
    fill(0);
    textSize(24);
    textAlign(LEFT);
    text("Level: " + level, 20, 40);
    textSize(18);
    text(dash.isFinished() ? "Dash: READY (Q)" : "Dash: Recharging...", 20, 70);
    
    textSize(24);
    textAlign(RIGHT);
    text("Health: " + player.health, width - 20, 40);

    // Resets ground check so player falls when walking off a platform
    player.ground = false;

    player.move();
    player.display();

    // Update, display, and clean up player projectiles
    for (int i = bullets.size() - 1; i >= 0; i--) {
      playerAttack b = bullets.get(i);
      b.move();
      b.display();
      
      // Remove bullet if it leaves the screen
      if (b.isOffScreen()) {
        bullets.remove(i);
      }
    }

    // Calls the platforms into existence and checks if the player lands on them
    for (int i = 0; i < platforms.length; i++) {
      platforms[i].display();
      platforms[i].checkLanding(player);
    }

    // Makes regular enemies appear before level 10
    if (level < 10) {
      if (level > 0) {
        virks1.display();
        virks1.shoot(player);
      }
      if (level > 3) {
        virks2.display();
        virks2.shoot(player);
      }
      if (level > 5) {
        virks3.display();
        virks3.shoot(player);
      }
    }

    // Makes the boss appear on level 10
    if (level == 10) {
      boss.display();
      boss.shoot(player);
    }

    // Advance to the next level when walking off the right edge
    if (player.x >= width && level < 10) {
      player.x = 50; // Reset player to the left side of the screen
      level = level + 1;
      bullets.clear(); // Clear old bullets from previous level
      
      // Generate new platforms for the new level
      for (int i = 0; i < platforms.length; i++) {
        platforms[i] = new Platform();
      }
    }

    // Keep player inside the arena during the Level 10 boss fight
    if (level == 10) {
      if (player.x > width) {
        player.x = width;
      } else if (player.x < 0) {
        player.x = 0;
      }
    }

    // Victory screen when boss is defeated
    if (boss.health <= 0) {
      rectMode(CORNER);
      fill(#1399BC);
      rect(0, 0, width, height); // Covers the whole screen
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
    // Fixed dash so both left and right directions respect the cooldown timer
    if ((key == 'q' || key == 'Q') && dash.isFinished()) {
      if (player.velocityX > 0) {
        player.x = constrain(player.x + 200, 0, width);
        dash.start();
      } else if (player.velocityX < 0) {
        player.x = constrain(player.x - 200, 0, width);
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
    playerAttack newBullet = new playerAttack(player.x, player.y,40,40);
    float dx = mouseX - player.x;
    float dy = mouseY - player.y;
    float totalDist = dist(player.x, player.y, mouseX, mouseY);
    
    if (totalDist > 0) {
      newBullet.speedX = (dx / totalDist) * 12; // Bullet speed of 12
      newBullet.speedY = (dy / totalDist) * 12;
    }
    bullets.add(newBullet);
    c.start();
  }
}
void mouseReleased() {
  if (gameState == 0) {
    if (startBtn.hover == true) {
      gameState = 3;
    }
  }
}
