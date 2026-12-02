// David Madden, Amani Liu, Jayden Liu, Dylan Cheng

float gravity = 0.6;
float groundLevel = 500;
int level = 1; // You can change the level here to test boss, but we haven’t made levels work yet

Player player;
Enemy enemy;
Boss boss;
Attack bossProjectile;
Platform[] platforms = new Platform[4];

void setup() {
  size(1000, 600);
  frameRate(60);

  player = new Player();
  enemy = new Enemy(700, groundLevel - 80);
  boss = new Boss();
  bossProjectile = new Attack(boss.x + boss.w / 2, boss.y + boss.h, -5);

  // This code creates 4 random platforms or calls them into existence
  for (int i = 0; i < platforms.length; i++) {
    platforms[i] = new Platform();
  }
}

void draw() {
  background(#D3D3D3); // light grey for background

  // Code for game over
// Made By David Madden
  if (player.health <= 0) {
    fill(0);
    textSize(50);
    textAlign(CENTER);
    fill(#FF0000); // red game over text
    text("GAME OVER", width / 2, height / 2);
    return;
  }

  // Draw the ground
  fill(#A9A9A9); // Dark Grey, but we have options for the color like this color #696969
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
  if (level < 10) {
    enemy.display();
    enemy.shoot(player);
  }

  // Makes the boss appears on level 10
  if (level == 10) {
    boss.display();
    boss.shoot(player);
  }
}

void keyPressed() {
  if (key == 'a') {
    player.leftPressed = true;
  }
  if (key == 'd') {
    player.rightPressed = true;
  }
  if (key == 'w') {
    player.jump();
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
