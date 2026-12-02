// David Madden, Amani Liu, Jayden Liu, Dylan Cheng

float gravity = 0.6;
float groundLevel = 500;
int level = 1; 

Player player;
Enemy enemy;
Boss boss;
Attack bossProjectile;
Platform[] platforms = new Platform[4];

int gameState = 0;
Button startBtn;
Button creditsBtn;
Button backBtn;
Button[] levelBtns = new Button[10];

void setup() {
  size(1000, 600);
  frameRate(60);

  player = new Player();
  enemy = new Enemy(700, groundLevel - 80);
  boss = new Boss();
  bossProjectile = new Attack(boss.x + boss.w / 2, boss.y + boss.h, -5);

  for (int i = 0; i < platforms.length; i++) {
    platforms[i] = new Platform();
  }
  
  startBtn = new Button(width/2 - 100, 250, 200, 50, "START", color(141, 153, 183), color(93, 101, 120));
  creditsBtn = new Button(width/2 - 100, 320, 200, 50, "CREDITS", color(141, 153, 183), color(93, 101, 120));
  backBtn = new Button(20, 20, 100, 40, "BACK", color(184, 171, 141), color(99, 90, 69));
  
  int startX = 150;
  int startY = 200;
  for(int i = 0; i < 10; i++) {
    int col = i % 5; 
    int row = i / 5; 
    levelBtns[i] = new Button(startX + (col * 150), startY + (row * 100), 100, 50, "Level " + (i+1), color(141, 153, 183), color(93, 101, 120));
    
    if (i > 0) {
      levelBtns[i].active = false; 
    }
  }
}

void draw() {
  if (gameState == 0) {
    drawStartScreen();
  } else if (gameState == 1) {
    drawCreditsScreen();
  } else if (gameState == 2) {
    drawLevelSelect();
  } else if (gameState == 3) {
    drawGame();
  }
}

void drawGame() {
  background(#D3D3D3); 

  if (player.health <= 0) {
    fill(0);
    textSize(50);
    textAlign(CENTER);
    fill(#FF0000); 
    text("GAME OVER", width / 2, height / 2);
    return;
  }

  fill(#A9A9A9); 
  noStroke();
  rect(0, groundLevel, width, height - groundLevel);

  fill(0);
  textSize(24);
  textAlign(LEFT, BASELINE);
  text("Level: " + level, 20, 40);
  textAlign(RIGHT, BASELINE);
  text("Health: " + player.health, width - 20, 40);

  player.ground = false;
  player.move();
  player.display();

  for (int i = 0; i < platforms.length; i++) {
    platforms[i].display();
    platforms[i].checkLanding(player);
  }

  if (level < 10) {
    enemy.display();
    enemy.shoot(player);
  }

  if (level == 10) {
    boss.display();
    boss.shoot(player);
  }
}

void mouseReleased() {
  if (gameState == 0) {
    if (startBtn.hover) gameState = 2; 
    if (creditsBtn.hover) gameState = 1; 
  } 
  else if (gameState == 1) {
    if (backBtn.hover) gameState = 0; 
  } 
  else if (gameState == 2) {
    if (backBtn.hover) gameState = 0; 
    
    for(int i = 0; i < 10; i++) {
      if (levelBtns[i].hover && levelBtns[i].active) {
        level = i + 1;
        gameState = 3; 
      }
    }
  }
}

void keyPressed() {
  if (gameState == 3) { 
    if (key == 'a') player.leftPressed = true;
    if (key == 'd') player.rightPressed = true;
    if (key == 'w') player.jump();
  }
}

void keyReleased() {
  if (gameState == 3) {
    if (key == 'a') player.leftPressed = false;
    if (key == 'd') player.rightPressed = false;
  }
}
