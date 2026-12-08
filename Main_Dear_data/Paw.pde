class Paw {
  int week;
  String day;
  String time;
  int interactions;
  float x, y;
  float vx, vy;
  float gridX, gridY;
  float[] toeX = {-100, -35, 35, 100};
  float[] toeY = {-100, -140, -140, -100};

  Paw(int week, String day, String time, int interactions) {
    this.week = week;
    this.day = day;
    this.time = time;
    this.interactions = interactions;
    x = random(30, width - 30);
    y = random(30, height - 30);
    vx = random(-2, 2);
    vy = random(-2, 2);
  }

  void move() {
    if (gridMode) {
      x = lerp(x, gridX, 0.1);
      y = lerp(y, gridY, 0.1);
    } else {
      x = x + vx;
      y = y + vy;
      if (x < 30 || x > width - 30) {
        vx = vx * -1;
      }
      if (y < 30 || y > height - 30) {
        vy = vy * -1;
      }
    }
  }

  void display() {
    pushMatrix();
    translate(x, y);
    scale(0.25);
    noStroke();

    fill(70, 70, 70);
    ellipse(0, 0, 170, 100);
    fill(216, 133, 133);
    ellipse(0, 0, 110, 60);

    float claw = map(interactions, 1, 10, 20, 120);

    for (int i = 0; i < 4; i++) {
      fill(70, 70, 70);
      ellipse(toeX[i], toeY[i], 60, 100);
      fill(216, 133, 133);
      ellipse(toeX[i], toeY[i], 30, 50);
      fill(70, 70, 70);
      triangle(toeX[i] - 10, toeY[i] - 40, toeX[i], toeY[i] - 40 - claw, toeX[i] + 10, toeY[i] - 40);
    }
    popMatrix();

    if (dist(mouseX, mouseY, x, y) < 30) {
      fill(0);
      rect(10, 10, 200, 90, 10);
      fill(255);
      textSize(18);
      text("Week " + week, 25, 40);
      text(day, 25, 65);
      text(time, 25, 90);
    }
  }
}
