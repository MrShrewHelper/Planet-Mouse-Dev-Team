// David Madden, Amani Liu, Jayden Liu, Dylan Cheng


float playerX = 100;
float playerY = 100;
float velocityX = 0;
float velocityY = 0;
float gravity = 0.25;
float playerRadius = 25;
int jumpsUsed = 0;            
boolean onGround = false;
boolean leftPressed = false;
boolean rightPressed = false;
int facing = -1;              


float groundLevel = 500;
float levelWidth = 2500;
float cameraX = 0;
int currentLevel = 1;
int maxLevels = 10;

// The x position where each ground piece starts.
float[] groundStarts = {0, 800, 1500, 2100};

// The height of each of the platforms in a level
float[] platformHeights = {380, 300, 220, 340, 260, 320, 230};


PImage playerImg;
PImage vickyImg;
Platform standingPlatform = null;   

ArrayList<Platform> platforms = new ArrayList<Platform>();
ArrayList<Enemy> enemies = new ArrayList<Enemy>();
ArrayList<Vicky> vickys = new ArrayList<Vicky>();
ArrayList<Projectile> projectiles = new ArrayList<Projectile>();


void setup() {
  size(1000, 600);
  frameRate(140);
  imageMode(CENTER);   // images are drawn from their middle

  playerImg = loadImage("UMP.png");
  vickyImg = loadImage("normalvicky.png");

  loadLevel(currentLevel);
}



void loadLevel(int level) {
  // Remove everything from past level
  platforms.clear();
  enemies.clear();
  vickys.clear();
  projectiles.clear();

  playerX = 100;
  playerY = 100;
  velocityX = 0;
  velocityY = 0;
  jumpsUsed = 0;

  float platformWidth = 150 - level * 8;
  if (platformWidth < 90) {
    platformWidth = 90;   
  }
  float platformSpeed = 0.4 + level * 0.2;

  // Make 7 platforms generate
  for (int i = 0; i < 7; i++) {
    float platformX = 300 + i * 300;
    float platformY = platformHeights[i];

    platforms.add(new Platform(platformX, platformY, platformWidth, platformX - 50, platformX + 150, platformSpeed));

   
    if (i == 1 || i == 3 || i == 5) {
      enemies.add(new Enemy(platformX + 35, platformY - 10, platformX + 15, platformX + 115));
    }
  }

  // How many Vickys?
  int vickyCount = 1;
  if (level >= 4) {
    vickyCount = 2;
  }
  if (level >= 7) {
    vickyCount = 3;
  }

  for (int i = 0; i < vickyCount; i++) {
    float vickyX = groundStarts[i + 1] + 200;
    int startDelay = i * 1500;  
    vickys.add(new Vicky(vickyX, startDelay));
  }
}


void draw() {
  background(#B2B0B0);

  cameraX = constrain(playerX - width / 3, 0, levelWidth - width);

  drawHUD();   

  pushMatrix();
  translate(-cameraX, 0); 

  drawGround();
  movePlayer();
  checkLanding();
  updateEverything();
  drawPlayer();

  popMatrix();
}


void drawHUD() {
  fill(0);
  textSize(24);
  text("Level: " + currentLevel + " / " + maxLevels, 40, 50);

  if (currentLevel == maxLevels) {
    fill(180, 0, 0);
    textSize(20);
    text(" BOSS ARENA ", 40, 80);
  }
}

void drawGround() {
  fill(#555555);
  noStroke();
  for (int i = 0; i < groundStarts.length; i++) {
    rect(groundStarts[i], groundLevel, 400, height - groundLevel);
  }
}

void movePlayer() {
  
  if (leftPressed) {
    velocityX = -3;
    facing = -1;
  } else if (rightPressed) {
    velocityX = 3;
    facing = 1;
  } else {
    velocityX = velocityX * 0.75;   
  }

  playerX = playerX + velocityX;
  playerY = playerY + velocityY;

  
  if (playerX >= levelWidth - 30) {
    currentLevel++;
    if (currentLevel > maxLevels) {
      currentLevel = maxLevels;
    }
    loadLevel(currentLevel);
  }

  
  if (playerX - playerRadius < 0) {
    playerX = playerRadius;
    velocityX = 0;
  }

  
  if (playerY - playerRadius > height) {
    loadLevel(currentLevel);
  }
}

void checkLanding() {
  onGround = false;
  standingPlatform = null;


  boolean overGround = false;
  for (int i = 0; i < groundStarts.length; i++) {
    if (playerX >= groundStarts[i] && playerX <= groundStarts[i] + 400) {
      overGround = true;
    }
  }

  float feetY = playerY + playerRadius;
  float headY = playerY - playerRadius;
  if (overGround && feetY >= groundLevel && headY < groundLevel) {
    playerY = groundLevel - playerRadius;
    onGround = true;
  }


  for (Platform p : platforms) {
    if (p.playerIsOnTop()) {
      playerY = p.y - playerRadius;
      onGround = true;
      standingPlatform = p;
    }
  }

  if (onGround) {
    velocityY = 0;
    jumpsUsed = 0;            
  } else {
    velocityY = velocityY + gravity;  
  }

 
  if (standingPlatform != null) {
    playerX = playerX + standingPlatform.speed;
  }
}

void updateEverything() {
 
  boolean playerHit = false;

  // Platforms
  for (Platform p : platforms) {
    p.update();
    p.display();
  }

  // Red enemies
  for (Enemy e : enemies) {
    e.update();
    e.display();
    float distanceToPlayer = dist(playerX, playerY, e.x, e.y);
    if (distanceToPlayer < playerRadius + 12) {
      playerHit = true;
    }
  }

  // Vickys
  for (Vicky v : vickys) {
    v.update();
    v.display();
  }

  
  for (int i = projectiles.size() - 1; i >= 0; i--) {
    Projectile p = projectiles.get(i);
    p.update();
    p.display();

    float distanceToPlayer = dist(playerX, playerY, p.x, p.y);
    if (distanceToPlayer < playerRadius + p.r) {
      playerHit = true;
    } else if (p.isOffscreen()) {
      projectiles.remove(i);
    }
  }

  if (playerHit) {
    loadLevel(currentLevel);
  }
}

void drawPlayer() {
  pushMatrix();
  translate(playerX, playerY);
  scale(facing, 1); 
  image(playerImg, 0, -20, playerRadius * 3.6, playerRadius * 3.6);
  popMatrix();
}



void keyPressed() {
  if (key == 'a' || key == 'A') {
    leftPressed = true;
  }
  if (key == 'd' || key == 'D') {
    rightPressed = true;
  }

  // Jump and double jump
  if (key == 'w' || key == 'W') {
    if (onGround || jumpsUsed < 2) {
      onGround = false;
      velocityY = -8;
      jumpsUsed++;
    }
  }
}

void keyReleased() {
  if (key == 'a' || key == 'A') {
    leftPressed = false;
  }
  if (key == 'd' || key == 'D') {
    rightPressed = false;
  }
}
