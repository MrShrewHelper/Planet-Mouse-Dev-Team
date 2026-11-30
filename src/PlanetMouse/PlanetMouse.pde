// David Madden, Amani Liu, Jayden Liu, Dylan Cheng
float x = 200;
float y = 100;
float velocityY = 0;
float accelerationX = 0;
float velocityX = 0;
float gravity = 0.195;
float radius = 25;
float groundLevel = 500;
float levelWidth = 2500;
float cameraX;
int Djump = 0;
boolean ground = false;
boolean jump = false;
boolean leftPressed = false;
boolean rightPressed = false;
int facing = -1;
PImage playerImg;



void setup() {
  size(1000, 600);
  frameRate (140);
  
  
  playerImg = loadImage("UMP.png");
}

void draw() {
  background(135, 206, 235); //sky blue
  nextStage();
  
  cameraX = constrain(x - width / 3, 0, levelWidth-width);


  fill(34, 139, 34); // Forest Green Ground
  noStroke();
  rect(0, groundLevel, width, height - groundLevel);


  if (!ground) {
    velocityY += gravity;
  }


  //movement code
  if (leftPressed) {
    velocityX = -3;
    facing = -1;
  } else if (rightPressed) {
    velocityX = 3;
    facing = 1;
  } else {
    velocityX *= 0.75; // air resistance or friction
  }
  // 2. Update vertical position by velocity
  x += velocityX;
  y += velocityY;


  // makes it so you don't phase through the ground
  if (y + radius * 1.8 >= groundLevel) {
    y = groundLevel - radius * 2.6;
    velocityY = 0;
    ground = true;
    Djump = 0;
  }

  // Render the object
  pushMatrix();
  translate(x,y);
  scale(facing, 1);
  imageMode(CENTER);
  image(playerImg, 0, 20, radius * 3.6, radius * 3.6);
 
  popMatrix();


}




void keyPressed() {
  if (key == 'a') leftPressed = true;
  if (key == 'd') rightPressed = true;

  // Jump and Double Jump
  if (key == 'w') {
    if (ground || Djump < 2) {
      ground = false;
      velocityY = -8;
      Djump += 1;
    }
  }
}

void keyReleased() {
  if (key == 'a') {
  leftPressed = false;
}
  if (key == 'd') {
    rightPressed = false;
  }
}
