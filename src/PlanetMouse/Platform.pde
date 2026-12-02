//Dylan
 class Platform {
  float x, y, w, h;

  Platform() {
    w = 150;
    h = 20;
    x = random(50, width - w - 50);
    y = random(220, groundLevel - 80);
  }

  void display() {
    fill(#36454F); // Charcoal color for platforms but we can change it
    noStroke();
    rect(x, y, w, h);
  }

  void checkLanding(Player p) {
    float playerBottom = p.y + p.radius * 1.8;

    // Code for player/platform collision
    if (p.velocityY >= 0 && p.x > x && p.x < x + w) {
      if (playerBottom >= y && playerBottom <= y + h) {
        p.y = y - p.radius * 1.8;
        p.velocityY = 0;
        p.ground = true;
        p.Djump = 0;
      }
    }
  }
}
