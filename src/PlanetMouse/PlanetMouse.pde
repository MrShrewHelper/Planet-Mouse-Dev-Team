// David Madden, Amani Liu, Jayden Liu, Dylan Cheng

float gravity = 0.6;
float groundLevel = 500;
int gameState = 0; // 0 is start screen Dylan
Button startBtn;
int level = 1; // You can change the level here to test boss, but we havent made levels work yet

Player player;
Enemy virks1, virks2, virks3;
Boss boss;
Attack bossProjectile;
Platform[] platforms = new Platform[4];
Timer dash;
void setup() {
  size(1000, 600);
  frameRate(60);

  player = new Player();
  virks1 = new Enemy(700, groundLevel - 80);
  virks2 = new Enemy(500, groundLevel - 80);
  virks3 = new Enemy(300, groundLevel - 80);
  dash=new Timer(1000);

    boss = new Boss(700, groundLevel - 80);
  bossProjectile = new Attack(boss.x + boss.w / 2, boss.y + boss.h, -5);

  // This code creates 4 random platforms or calls them into existence
  for (int i = 0; i < platforms.length; i++) {
    platforms[i] = new Platform();
  }
  //start button
  startBtn = new Button(width/2 - 100, 300, 200, 50, "START", color(141, 153, 183), color(93, 101, 120));
}

void draw() {
  if (gameState == 0) {
    background(200);
    fill(0);
    textSize(50);
    textAlign(CENTER, CENTER);
    text("MENU for now", width/2, 150);
    //gamestate was dylan basically how it works gamestate = 0 is menu 3 is the actual game im thinking of making it like 1 is the level selector and 2 is the credits or something we can change it later
    startBtn.mouseOver(mouseX, mouseY);
    startBtn.display();
    dash.start();
  } else if (gameState == 3) {
    //gamestate = 3 is the actual game like you guys made
    background(#D3D3D3);

    // Code for game over
    if (player.health <= 0) {
      fill(0);
      textSize(50);
      textAlign(CENTER);
      fill(#FF0000); // red game over text
      text("GAME OVER", width / 2, height / 2);
      return;
    }

    // Draw the ground
    fill(#696969); // Dark Grey, but we have options for the color like this color //#A9A9A9
    noStroke();
    rect(0, groundLevel, width, height - groundLevel);

    // Code for UI (Player Hp and the level they are on)
    fill(0);
    textSize(24);
    textAlign(LEFT);
    text("Level: " + level, 20, 40);
    textAlign(RIGHT);
    text("Health: " + player.health, width - 20, 40);

    // code which resets ground check so player falls when walking off a platform, part of platform collision
    player.ground = false;

    player.move();
    player.display();

    // Part of our code which calls the platforms into existence and check if the player lands on them
    for (int i = 0; i < platforms.length; i++) {
      platforms[i].display();
      platforms[i].checkLanding(player);
    }

    // Makes regular enemy appears before level 10
    if (level<10) {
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

    // Makes the boss appears on level 10
    if (level == 10) {
      boss.display();
      boss.shoot(player);
    }
  }

  if (player.x >= width && level<10) {
    player.x=player.x-950;
    level=level+1;
  }
  if (level==10) {
    if (player.x >1000) {
      player.x = 1000;
    } else if (player.x < 0) {
      player.x = 0;
    }
  }
  if (boss.health<0) {
    fill(#1399BC);
    rect(500, 300, 1000, 600);
    fill(#FFE817);
    text("You Win", 500, 300);
    noLoop();
  }
}

void keyPressed() {
  if (gameState == 3) {
    if (key == 'a') {
      player.leftPressed = true;
    }
    if (key == 'd') {
      player.rightPressed = true;
    }
    if (key == 'w') {
      player.jump();
    }
    if (key == 'q' && player.velocityX > 0 && dash.isFinished()) {
      player.x=player.x+200;
      dash.start();
    } else if (key == 'q' && player.velocityX < 0) {
      player.x=player.x-200;
    }
  }
}

void keyReleased() {
  if (key == 'a') {
    player.leftPressed = false;
  }
  if (key == 'd') {
    player.rightPressed = false;
  }
}

void mouseReleased() {
  if (gameState == 0) {
    if (startBtn.hover == true) {
      gameState = 3;
    }
  }
}
