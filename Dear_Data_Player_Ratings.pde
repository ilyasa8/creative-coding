// Dear Data: 100 Football Player Ratings
// Processing 4 - Java mode
// Click any star to inspect that player.

import java.util.Collections;
import java.util.Comparator;

ArrayList<Player> players = new ArrayList<Player>();
Player selectedPlayer;
float gridLeft = 50;
float gridTop = 155;
float cellW = 100;
float cellH = 43;

void settings() {
  size(1100, 800);
}

void setup() {
  smooth(8);
  textFont(createFont("Arial", 14));
  addPlayers();

  // Sort from the highest rating to the lowest rating.
  Collections.sort(players, new Comparator<Player>() {
    public int compare(Player a, Player b) {
      return Float.compare(b.rating, a.rating);
    }
  });

  if (players.size() > 0) {
    selectedPlayer = players.get(0);
  }
}

void draw() {
  background(255);
  drawHeader();

  // Each object updates and draws its own star.
  for (int i = 0; i < players.size(); i++) {
    Player p = players.get(i);
    p.update();
    p.display(i);
  }

  drawInformationPanel();
  drawFooter();
}

void drawHeader() {
  fill(28, 35, 48);
  textAlign(LEFT, BASELINE);
  textSize(25);
  text("PLAYER RATINGS", 55, 48);

  fill(110);
  textSize(12);
  text("100 FOOTBALLERS  /  RANKED BY AVERAGE RATING", 57, 72);

  stroke(225);
  line(55, 91, 1045, 91);

  fill(90);
  textSize(11);
  text("HIGHEST RATED", 55, 119);
  textAlign(RIGHT);
  text("LOWEST RATED", 1045, 119);
  textAlign(LEFT);
}

void drawInformationPanel() {
  // A simple information card keeps the selected player's data readable.
  noStroke();
  fill(247, 248, 250);
  rect(55, 610, 990, 135, 12);

  fill(120);
  textSize(10);
  textAlign(LEFT);
  text("SELECTED PLAYER  /  CLICK ANOTHER STAR TO EXPLORE", 78, 635);

  if (selectedPlayer == null) {
    fill(40);
    textSize(16);
    text("Select a star to view a player.", 78, 680);
    return;
  }

  fill(30, 38, 52);
  textSize(23);
  text(selectedPlayer.name, 78, 674);

  fill(85);
  textSize(13);
  text(selectedPlayer.club + "    |    " + selectedPlayer.position +
       "    |    Age " + selectedPlayer.age, 78, 704);

  fill(190, 135, 25);
  textSize(19);
  text("★  " + nf(selectedPlayer.rating, 1, 2), 78, 730);

  // Rank is calculated from the already sorted list.
  int rank = players.indexOf(selectedPlayer) + 1;
  fill(100);
  textSize(11);
  textAlign(RIGHT);
  text("RANK  " + rank + " / 100", 1018, 704);
  textAlign(LEFT);
}

void drawFooter() {
  fill(145);
  textSize(10);
  textAlign(LEFT);
  text("SCAMPER: MODIFY  •  COMBINE  •  REARRANGE", 56, 777);
  textAlign(RIGHT);
  text("Animated data stars  /  Click to discover", 1044, 777);
  textAlign(LEFT);
}

void mousePressed() {
  // Check each player's star to see whether it was clicked.
  for (int i = 0; i < players.size(); i++) {
    Player p = players.get(i);
    if (p.isMouseOver()) {
      selectedPlayer = p;
      break;
    }
  }
}

void addPlayers() {
  // The 100 player records from DATA.docx.
  players.add(new Player("L. Karl", 7.12f, "Bayern Munich", "AM/RW", 18));
  players.add(new Player("J. Kimmich", 7.87f, "Bayern Munich", "DM/RB", 31));
  players.add(new Player("A. Pavlovic", 7.82f, "Bayern Munich", "DM/CM", 22));
  players.add(new Player("N. Brown", 7.07f, "Bayern Munich", "LB/LW/AM", 23));
  players.add(new Player("J. Tah", 7.44f, "Bayern Munich", "CB", 30));
  players.add(new Player("M. Neuer", 7.01f, "Bayern Munich", "GK", 40));
  players.add(new Player("J. Urbig", 6.87f, "Bayern Munich", "GK", 23));
  players.add(new Player("T. Bischof", 7.38f, "Bayern Munich", "DM/CM", 21));
  players.add(new Player("M. Beier", 6.88f, "Borussia Dortmund", "AM/ST/LW", 24));
  players.add(new Player("N. Schlotterbeck", 7.43f, "Borussia Dortmund", "CB", 27));
  players.add(new Player("W. Anton", 7.38f, "Borussia Dortmund", "CB", 30));
  players.add(new Player("F. Nmecha", 7.47f, "Borussia Dortmund", "DM/CM", 26));
  players.add(new Player("D. Raum", 7.49f, "RB Leipzig", "LB", 28));
  players.add(new Player("B. Henrichs", 6.75f, "RB Leipzig", "RB", 29));
  players.add(new Player("R. Baku", 7.06f, "RB Leipzig", "RB", 28));
  players.add(new Player("B. Gruda", 7.57f, "RB Leipzig", "RW/AM", 22));
  players.add(new Player("J. Burkardt", 7.64f, "Eintracht Frankfurt", "ST", 26));
  players.add(new Player("Y. Ebnoutalib", 7.59f, "Eintracht Frankfurt", "ST", 23));
  players.add(new Player("R. Reitz", 6.79f, "RB Leipzig", "DM/CM/AM", 24));
  players.add(new Player("E. Baum", 6.91f, "Eintracht Frankfurt", "RB/LB", 21));
  players.add(new Player("N. Atubolu", 7.05f, "Eintracht Frankfurt", "GK", 24));
  players.add(new Player("R. Koch", 7.31f, "Eintracht Frankfurt", "CB", 30));
  players.add(new Player("M. Götze", 7.17f, "Eintracht Frankfurt", "AM", 34));
  players.add(new Player("D. Seimen", 6.78f, "VfB Stuttgart", "GK", 21));
  players.add(new Player("A. Stiller", 7.24f, "VfB Stuttgart", "DM/CM", 25));
  players.add(new Player("J. Leweling", 6.72f, "VfB Stuttgart", "RW", 25));
  players.add(new Player("C. Fuhrich", 7.27f, "VfB Stuttgart", "LW", 28));
  players.add(new Player("G. Promel", 6.94f, "VfB Stuttgart", "DM/CM", 31));
  players.add(new Player("M. Mittelstadt", 7.88f, "VfB Stuttgart", "LB", 29));
  players.add(new Player("J. Chabot", 7.34f, "VfB Stuttgart", "CB", 28));
  players.add(new Player("F. Jeltsch", 6.83f, "VfB Stuttgart", "CB", 20));
  players.add(new Player("N. Fullkrug", 7.86f, "Werder Bremen", "ST", 33));
  players.add(new Player("P. Tietz", 7.44f, "Mainz 05", "ST", 29));
  players.add(new Player("M. Krattenmacher", 6.93f, "Elversburg", "LW", 21));
  players.add(new Player("S. El-mala", 7.31f, "FC Koln", "LW/ST", 20));
  players.add(new Player("F. Neuhaus", 7.34f, "B. Monchengladbach", "DM/CM/AM", 29));
  players.add(new Player("H. Behrens", 7.62f, "Augsburg", "LB/LWB", 21));
  players.add(new Player("P. Treu", 6.84f, "Freiburg", "RB", 26));
  players.add(new Player("D. Scherhant", 7.12f, "Freiburg", "LW", 24));
  players.add(new Player("T. Scheller", 7.18f, "Paderborn", "CB", 24));
  players.add(new Player("F. Dahmen", 7.25f, "Augsburg", "GK", 28));
  players.add(new Player("F. Keidel", 7.20f, "Elversberg", "DM/RB", 23));
  players.add(new Player("W. Mohya", 7.07f, "B. Monchengladbach", "AM", 17));
  players.add(new Player("N. Amiri", 7.39f, "Mainz 05", "CM/AM", 30));
  players.add(new Player("M. Rosenfelder", 6.75f, "Freiburg", "CB", 23));
  players.add(new Player("B. Conte", 6.93f, "Hoffenheim", "AM", 23));
  players.add(new Player("O. Baumann", 6.75f, "Hoffenheim", "GK", 36));
  players.add(new Player("K. Havertz", 7.00f, "Arsenal", "ST/AM", 27));
  players.add(new Player("P. Gross", 7.50f, "Brighton", "DM/CM", 35));
  players.add(new Player("V. Janelt", 7.39f, "Brentford", "DM/CM", 28));
  players.add(new Player("K. Schade", 6.75f, "Brentford", "LW", 25));
  players.add(new Player("B. Leno", 6.74f, "Fulham", "GK", 34));
  players.add(new Player("M. Rohl", 6.94f, "Everton", "RB/RW", 24));
  players.add(new Player("F. Wirtz", 7.64f, "Liverpool", "AM/LW", 23));
  players.add(new Player("A. Stach", 6.99f, "Leeds United", "CM/AM", 28));
  players.add(new Player("M. Thiaw", 7.01f, "Newcastle United", "CB", 25));
  players.add(new Player("L. Goretzka", 6.67f, "Aston Villa", "DM/AM", 31));
  players.add(new Player("Y. Bisseck", 7.22f, "Inter Milan", "CB", 26));
  players.add(new Player("M. Kempf", 6.99f, "Como", "CB", 31));
  players.add(new Player("R. Gosens", 6.78f, "Schalke", "LB/LWB", 32));
  players.add(new Player("L. Karius", 6.96f, "Schalke", "GK", 33));
  players.add(new Player("N. Woltemade", 7.04f, "Juventus", "ST/AM", 24));
  players.add(new Player("K. Adeyemi", 7.24f, "Barcelona", "RW/LW/ST", 24));
  players.add(new Player("A. Rudiger", 7.18f, "Real Madrid", "CB", 33));
  players.add(new Player("K. Trapp", 7.08f, "Paris FC", "GK", 36));
  players.add(new Player("P. Brunner", 7.20f, "Monaco", "ST", 20));
  players.add(new Player("T. Kehrer", 7.55f, "Ajax", "CB", 30));
  players.add(new Player("J. Brandt", 7.39f, "Ajax", "AM/CM", 30));
  players.add(new Player("M. ter Stegen", 7.25f, "Ajax", "GK", 34));
  players.add(new Player("A. Nubel", 6.48f, "Beşiktaş", "GK", 30));
  players.add(new Player("K. Demirbay", 7.26f, "Kasimpasa", "DM", 33));
  players.add(new Player("L. Sane", 6.49f, "Galatasaray", "RW", 30));
  players.add(new Player("I. Gundogan", 6.35f, "Galatasaray", "DM/CM/AM", 36));
  players.add(new Player("Y. Moukoko", 6.40f, "Corum FK", "ST", 22));
  players.add(new Player("N. Tresoldi", 7.67f, "Club Brugge", "ST", 22));
  players.add(new Player("M. Reus", 7.31f, "LA Galaxy", "AM", 37));
  players.add(new Player("T. Muller", 7.31f, "Vancouver Whitecaps", "AM", 37));
  players.add(new Player("T. Werner", 7.01f, "San Jose Earthquakes", "LW/ST", 30));
  players.add(new Player("J. Draxler", 7.52f, "Al-Ahli", "LW/AM", 33));
  players.add(new Player("M. Ginter", 7.40f, "Freiburg", "CB", 32));
  players.add(new Player("N. Noll", 7.46f, "Paderborn", "GK", 23));
  players.add(new Player("L. Curda", 7.27f, "Paderborn", "RWB/RM", 25));
  players.add(new Player("M. Eggestein", 7.28f, "Freiburg", "DM", 30));
  players.add(new Player("M. Schwabe", 7.35f, "FC Koln", "GK", 31));
  players.add(new Player("M. Wolf", 7.32f, "Augsburg", "RWB", 31));
  players.add(new Player("J. Beste", 7.05f, "Freiburg", "RW", 27));
  players.add(new Player("T. Krauss", 7.25f, "FC Koln", "CM/DM", 25));
  players.add(new Player("M. Backhaus", 6.80f, "Freiburg", "GK", 22));
  players.add(new Player("A. Knauff", 7.39f, "Eintracht Frankfurt", "RB", 24));
  players.add(new Player("Y. Engelhardt", 7.04f, "Freiburg", "DM", 25));
  players.add(new Player("T. Becker", 7.10f, "Schalke", "RB", 29));
  players.add(new Player("J. Vagnoman", 7.15f, "VfB Stuttgart", "RB", 25));
  players.add(new Player("M. Hannes", 7.15f, "Paderborn", "CB", 22));
  players.add(new Player("M. Bulter", 7.14f, "FC Koln", "ST", 33));
  players.add(new Player("J. Horst", 7.12f, "Paderborn", "RB/CB", 24));
  players.add(new Player("A. Kade", 7.16f, "Augsburg", "AM", 22));
  players.add(new Player("F. Reese", 7.92f, "Wolfsburg", "LW", 29));
  players.add(new Player("J. Krahl", 7.93f, "Kaiserslautern", "GK", 26));
  players.add(new Player("R. Fellhauer", 7.18f, "Augsburg", "RWB/DM/AM", 28));
  players.add(new Player("A. Pieper", 6.99f, "Werder Bremen", "CB", 28));
}

class Player {
  String name;
  float rating;
  String club;
  String position;
  int age;
  float angle;
  float spinSpeed;
  float x, y;

  Player(String playerName, float playerRating, String playerClub,
         String playerPosition, int playerAge) {
    name = playerName;
    rating = playerRating;
    club = playerClub;
    position = playerPosition;
    age = playerAge;
    angle = random(TWO_PI);
    spinSpeed = random(0.008, 0.025);
  }

  void update() {
    // Every star has its own rotation speed.
    angle += spinSpeed;
  }

  void display(int rank) {
    int column = rank % 10;
    int row = rank / 10;
    x = gridLeft + column * cellW + cellW / 2;
    y = gridTop + row * cellH;

    boolean hovering = isMouseOver();
    boolean selected = (this == selectedPlayer);

    pushMatrix();
    translate(x, y);
    rotate(angle);

    float outerRadius = map(rating, 6.3, 8.0, 12, 16);
    if (selected || hovering) {
      outerRadius += 3;
    }

    if (rating >= 7.7) {
      fill(224, 166, 48);
    } else if (rating >= 7.2) {
      fill(91, 145, 190);
    } else {
      fill(170, 178, 188);
    }

    if (selected) {
      fill(226, 145, 35);
    }

    noStroke();
    drawStar(0, 0, outerRadius * 0.48, outerRadius, 5);
    popMatrix();

    // The rating underneath each star makes the ranking meaningful.
    fill(75);
    textAlign(CENTER);
    textSize(9);
    text(nf(rating, 1, 2), x, y + 23);

    if (selected || hovering) {
      noFill();
      stroke(226, 145, 35);
      strokeWeight(1);
      ellipse(x, y, 35, 35);
      noStroke();
    }
  }

  void drawStar(float cx, float cy, float innerRadius,
                float outerRadius, int points) {
    beginShape();
    for (int i = 0; i < points * 2; i++) {
      float angle = -HALF_PI + i * PI / points;
      float radius;
      if (i % 2 == 0) {
        radius = outerRadius;
      } else {
        radius = innerRadius;
      }
      float sx = cx + cos(angle) * radius;
      float sy = cy + sin(angle) * radius;
      vertex(sx, sy);
    }
    endShape(CLOSE);
  }

  boolean isMouseOver() {
    int column = players.indexOf(this) % 10;
    int row = players.indexOf(this) / 10;
    float starX = gridLeft + column * cellW + cellW / 2;
    float starY = gridTop + row * cellH;
    return dist(mouseX, mouseY, starX, starY) < 20;
  }
}
