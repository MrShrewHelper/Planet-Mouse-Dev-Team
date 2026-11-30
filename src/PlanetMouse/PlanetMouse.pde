// David Madden, Amani Liu, Jayden Liu, Dylan Cheng
// To run, you also have to put vicky and UMP image onto your processing document
// Also seperate each class


// ==========================================
// VARIABLES
// ==========================================

// ----- Player -----
float playerX = 100;
float playerY = 100;
float velocityX = 0;
float velocityY = 0;
float gravity = 0.25;
float playerRadius = 25;
int jumpsUsed = 0;            // 0, 1, or 2 (this is how the double jump works)
boolean onGround = false;
boolean leftPressed = false;
boolean rightPressed = false;
int facing = -1;              // 1 = facing right, -1 = facing left

// ----- World -----
float groundLevel = 500;
float levelWidth = 2500;
float cameraX = 0;
int currentLevel = 1;
int maxLevels = 10;

// The x position where each ground piece starts. Every piece is 400 wide.
float[] groundStarts = {0, 800, 1500, 2100};

// The height of each of the 7 platforms in a level
float[] platformHeights = {380, 300, 220, 340, 260, 320, 230};

// ----- Images and lists -----
PImage playerImg;
PImage vickyImg;
Platform standingPlatform = null;   // the platform the player is standing on (if any)

ArrayList<Platform> platforms = new ArrayList<Platform>();
ArrayList<Enemy> enemies = new ArrayList<Enemy>();
ArrayList<Vicky> vickys = new ArrayList<Vicky>();
ArrayList<Projectile> projectiles = new ArrayList<Projectile>();


// ==========================================
// SETUP
// ==========================================
void setup() {
  size(1000, 600);
  frameRate(140);
  imageMode(CENTER);   // images are drawn from their middle

  playerImg = loadImage("UMP.png");
  vickyImg = loadImage("normalvicky.png");

  loadLevel(currentLevel);
}


// ==========================================
// BUILD A LEVEL
// ==========================================
void loadLevel(int level) {
  // Remove everything from the old level
  platforms.clear();
  enemies.clear();
  vickys.clear();
  projectiles.clear();

  // Put the player back at the start
  playerX = 100;
  playerY = 100;
  velocityX = 0;
  velocityY = 0;
  jumpsUsed = 0;

  // Later levels have narrower and faster platforms
  float platformWidth = 150 - level * 8;
  if (platformWidth < 90) {
    platformWidth = 90;   // never go smaller than 90
  }
  float platformSpeed = 0.4 + level * 0.2;

  // Make 7 platforms, each one 300 pixels after the last
  for (int i = 0; i < 7; i++) {
    float platformX = 300 + i * 300;
    float platformY = platformHeights[i];

    // Platform(x, y, width, leftLimit, rightLimit, speed)
    platforms.add(new Platform(platformX, platformY, platformWidth, platformX - 50, platformX + 150, platformSpeed));

    // Put a red enemy above platforms number 1, 3 and 5
    if (i == 1 || i == 3 || i == 5) {
      enemies.add(new Enemy(platformX + 35, platformY - 10, platformX + 15, platformX + 115));
    }
  }

  // How many Vickys? 1 on levels 1-3, 2 on levels 4-6, 3 on levels 7-10
  int vickyCount = 1;
  if (level >= 4) {
    vickyCount = 2;
  }
  if (level >= 7) {
    vickyCount = 3;
  }

  // Put each Vicky in the middle of a ground piece (the first ground piece is where you spawn, so skip it)
  for (int i = 0; i < vickyCount; i++) {
    float vickyX = groundStarts[i + 1] + 200;
    int startDelay = i * 1500;   // so the Vickys don't all shoot at the same time
    vickys.add(new Vicky(vickyX, startDelay));
  }
}


// ==========================================
// MAIN GAME LOOP (runs every frame)
// ==========================================
void draw() {
  background(#B2B0B0);

  // Camera follows the player but stays inside the level
  cameraX = constrain(playerX - width / 3, 0, levelWidth - width);

  drawHUD();   // the level text stays on screen, so it's drawn before we move the camera

  pushMatrix();
  translate(-cameraX, 0);   // everything below moves with the camera

  drawGround();
  movePlayer();
  checkLanding();
  updateEverything();
  drawPlayer();

  popMatrix();
}


// ==========================================
// THE STEPS OF draw()
// ==========================================
void drawHUD() {
  fill(0);
  textSize(24);
  text("Level: " + currentLevel + " / " + maxLevels, 40, 50);

  if (currentLevel == maxLevels) {
    fill(180, 0, 0);
    textSize(20);
    text("⚠ BOSS ARENA ⚠", 40, 80);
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
  // Left/right movement
  if (leftPressed) {
    velocityX = -3;
    facing = -1;
  } else if (rightPressed) {
    velocityX = 3;
    facing = 1;
  } else {
    velocityX = velocityX * 0.75;   // slow down gradually
  }

  playerX = playerX + velocityX;
  playerY = playerY + velocityY;

  // Reached the end of the level, so go to the next one
  if (playerX >= levelWidth - 30) {
    currentLevel++;
    if (currentLevel > maxLevels) {
      currentLevel = maxLevels;
    }
    loadLevel(currentLevel);
  }

  // Don't let the player walk off the left side
  if (playerX - playerRadius < 0) {
    playerX = playerRadius;
    velocityX = 0;
  }

  // Fell into a gap, so restart the level
  if (playerY - playerRadius > height) {
    loadLevel(currentLevel);
  }
}

void checkLanding() {
  onGround = false;
  standingPlatform = null;

  // Is the player above one of the ground pieces?
  boolean overGround = false;
  for (int i = 0; i < groundStarts.length; i++) {
    if (playerX >= groundStarts[i] && playerX <= groundStarts[i] + 400) {
      overGround = true;
    }
  }

  // If so, and the player's feet are touching it, stand on it
  float feetY = playerY + playerRadius;
  float headY = playerY - playerRadius;
  if (overGround && feetY >= groundLevel && headY < groundLevel) {
    playerY = groundLevel - playerRadius;
    onGround = true;
  }

  // Check every platform too
  for (Platform p : platforms) {
    if (p.playerIsOnTop()) {
      playerY = p.y - playerRadius;
      onGround = true;
      standingPlatform = p;
    }
  }

  if (onGround) {
    velocityY = 0;
    jumpsUsed = 0;              // landing gives the jumps back
  } else {
    velocityY = velocityY + gravity;   // in the air, so fall
  }

  // A moving platform carries the player with it
  if (standingPlatform != null) {
    playerX = playerX + standingPlatform.speed;
  }
}

void updateEverything() {
  // We only note that the player got hit here. The level is reloaded at the very end,
  // because reloading clears the lists and that crashes if it happens in the middle of a loop.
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

  // Radiation projectiles. We count backwards so removing one doesn't skip the next.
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
  scale(facing, 1);   // facing = -1 flips the image left/right
  image(playerImg, 0, -20, playerRadius * 3.6, playerRadius * 3.6);
  popMatrix();
}


// ==========================================
// KEYBOARD
// ==========================================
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


// ==========================================
// PLATFORM CLASS (purple, moves left and right)
// ==========================================
class Platform {
  float x, y;
  float w, h;
  float leftLimit, rightLimit;   // the platform turns around at these x positions
  float speed;

  Platform(float x, float y, float w, float leftLimit, float rightLimit, float speed) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = 20;
    this.leftLimit = leftLimit;
    this.rightLimit = rightLimit;
    this.speed = speed;
  }

  void update() {
    x = x + speed;
    if (x <= leftLimit || x >= rightLimit) {
      speed = speed * -1;   // turn around
    }
  }

  void display() {
    fill(#5F0FA2);
    noStroke();
    rect(x, y, w, h, 4);
  }

  // Returns true if the player is landing on the top of this platform
  boolean playerIsOnTop() {
    // If the player is moving upward (jumping), they pass through the platform
    if (velocityY < 0) {
      return false;
    }

    float playerLeft = playerX - playerRadius;
    float playerRight = playerX + playerRadius;
    float playerFeet = playerY + playerRadius;

    // Step 1: is the player lined up with the platform from side to side?
    boolean lineUp = playerRight > x && playerLeft < x + w;

    // Step 2: are the player's feet at the height of the platform's top?
    boolean feetTouching = playerFeet >= y && playerFeet <= y + h;

    // Both must be true
    return lineUp && feetTouching;
  }
}


// ==========================================
// ENEMY CLASS (red circle, walks back and forth)
// ==========================================
class Enemy {
  float x, y;                  // the middle of the circle
  float leftLimit, rightLimit;
  float speed = 1.2;

  Enemy(float x, float y, float leftLimit, float rightLimit) {
    this.x = x;
    this.y = y;
    this.leftLimit = leftLimit;
    this.rightLimit = rightLimit;
  }

  void update() {
    x = x + speed;
    if (x <= leftLimit || x >= rightLimit) {
      speed = speed * -1;
    }
  }

  void display() {
    fill(200, 40, 40);
    noStroke();
    ellipse(x, y, 30, 30);
  }
}


// ==========================================
// VICKY CLASS (stands on the ground and shoots)
// ==========================================
class Vicky {
  float x;
  int lastShotTime;   // the time of her last shot, in milliseconds

  Vicky(float x, int startDelay) {
    this.x = x;
    lastShotTime = millis() + startDelay;
  }

  void update() {
    // millis() is how many milliseconds the game has been running.
    // So this asks: has it been 5 seconds (5000 ms) since the last shot?
    if (millis() - lastShotTime >= 5000) {
      lastShotTime = millis();   // restart the 5 second timer

      // Only shoot if the player is within 900 pixels, so we don't waste shots off screen
      float distanceToPlayer = abs(playerX - x);
      if (distanceToPlayer < 900) {
        shoot();
      }
    }
  }

  void shoot() {
    float startY = groundLevel - 45;   // shoots from around Vicky's middle

    // atan2 gives the angle that points from Vicky to the player
    float angle = atan2(playerY - startY, playerX - x);

    projectiles.add(new Projectile(x, startY, angle));
  }

  void display() {
    image(vickyImg, x, groundLevel - 45, 90, 90);
  }
}


// ==========================================
// PROJECTILE CLASS (green radiation blast)
// ==========================================
class Projectile {
  float x, y;
  float speedX, speedY;
  float r = 10;   // size

  Projectile(float x, float y, float angle) {
    this.x = x;
    this.y = y;

    // cos and sin turn the angle into "how far to move sideways and up/down each frame"
    float speed = 3.5;
    speedX = cos(angle) * speed;
    speedY = sin(angle) * speed;
  }

  void update() {
    x = x + speedX;
    y = y + speedY;
  }

  void display() {
    noStroke();
    fill(160, 255, 0, 100);       // see-through green glow
    ellipse(x, y, r * 3, r * 3);
    fill(230, 255, 100);          // bright center
    ellipse(x, y, r, r);
  }

  // True when the blast has left the level (so we can delete it)
  boolean isOffscreen() {
    return x < 0 || x > levelWidth || y < 0 || y > height;
  }
}
