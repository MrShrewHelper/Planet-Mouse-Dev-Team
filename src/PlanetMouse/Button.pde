//Dylan
class Button {
  float x, y, w, h;
  String label;
  color baseCol, hoverCol;
  boolean hover;
  boolean active; 
  
  Button(float tempX, float tempY, float tempW, float tempH, String tempLabel, color tempBase, color tempHover) {
    x = tempX;
    y = tempY;
    w = tempW;
    h = tempH;
    label = tempLabel;
    baseCol = tempBase;
    hoverCol = tempHover;
    active = true;
    hover = false;
  }
  
  void mouseOver(float mx, float my) {
    if (active == true && mx > x && mx < x + w && my > y && my < y + h) {
      hover = true;
    } else {
      hover = false;
    }
  }
  

  void display() {
    rectMode(CORNER);
    noStroke();
    
    if (hover == true) {
      fill(hoverCol); 
    } else {
      fill(baseCol); 
    }
    
    rect(x, y, w, h, 0); 
    
    fill(255); 
    textAlign(CENTER, CENTER);
    textSize(20);
    text(label, x + w/2, y + h/2);
  }
}
