//Dylan Cheng,

void drawStartScreen() {
  background(#D3D3D3);
  
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(60);
  text("PLANETMOUSE", width/2, 150);
  
  startBtn.mouseOver(mouseX, mouseY);
  startBtn.display();
  
  creditsBtn.mouseOver(mouseX, mouseY);
  creditsBtn.display();
}

void drawCreditsScreen() {
  background(#D3D3D3);
  
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(30);
  text("Planet mouse is created by\nDavid Madden, Jayden Liu,\nAmani Liu, and Dylan Cheng.", width/2, height/2);
  
  backBtn.mouseOver(mouseX, mouseY);
  backBtn.display();
}

void drawLevelSelect() {
  background(#D3D3D3);
  
  fill(0);
  textAlign(CENTER, CENTER);
  textSize(50);
  text("SELECT LEVEL", width/2, 100);
  
  for(int i = 0; i < 10; i++) {
    levelBtns[i].mouseOver(mouseX, mouseY);
    levelBtns[i].display();
  }
  
  backBtn.mouseOver(mouseX, mouseY);
  backBtn.display();
}

class Button {
  float x, y, w, h;
  String label;
  color baseCol, hoverCol;
  boolean hover;
  boolean active; 
  
  Button(float x, float y, float w, float h, String label, color baseCol, color hoverCol) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.label = label;
    this.baseCol = baseCol;
    this.hoverCol = hoverCol;
    this.active = true;
    this.hover = false;
  }
  
  void mouseOver(float mx, float my) {
    if (active && mx > x && mx < x + w && my > y && my < y + h) {
      hover = true;
    } else {
      hover = false;
    }
  }
  
  void display() {
    rectMode(CORNER);
    noStroke();
    
    if (!active) {
      fill(170); 
    } else if (hover) {
      fill(hoverCol); 
    } else {
      fill(baseCol); 
    }
    
    rect(x, y, w, h, 10); 
    
    if (!active) fill(100); else fill(255); 
    textAlign(CENTER, CENTER);
    textSize(20);
    text(label, x + w/2, y + h/2);
  }
}

