Table table;
ArrayList<Paw> paws = new ArrayList<Paw>();
boolean gridMode = false;
String[] days = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"};

void setup() {
  size(1500, 900);
  table = loadTable("cat-interactions.csv", "header");
  for (TableRow row : table.rows()) {
    paws.add(new Paw(row.getInt(0), row.getString("Day"), row.getString("Time"), row.getInt("Interactions")));
  }

  // give every paw its own seat in the grid
  int[][] count = new int[7][7];
  for (Paw p : paws) {
    int d = 0;
    for (int i = 0; i < 7; i++) {
      if (p.day.equals(days[i])) {
        d = i;
      }
    }
    int slot = count[p.week][d];
    count[p.week][d]++;
    p.gridX = 230 + d * 185 + slot * 45 - 65;
    p.gridY = 130 + (p.week - 1) * 130;
  }
}

void draw() {
  background(255);

  if (gridMode) {
    fill(0);
    textSize(18);
    for (int i = 0; i < 7; i++) {
      text(days[i], 170 + i * 185, 50);
    }
    for (int w = 1; w <= 6; w++) {
      text("Week " + w, 20, 135 + (w - 1) * 130);
    }
  }

  for (Paw p : paws) {
    p.move();
    p.display();
  }
}

void keyPressed() {
  if (key == 'g' || key == 'G') {
    gridMode = !gridMode;
  }
}
