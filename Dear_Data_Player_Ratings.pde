Player[] players = new Player[100];
int playerCount = 0;
Player selectedPlayer = null;

void setup() {
  size(1200, 900);
  smooth();
  textFont(createFont("Arial", 16));

  addPlayer("L. Karl", 7.12, "Bayern Munich", 18);
  addPlayer("J. Kimmich", 7.87, "Bayern Munich", 31);
  addPlayer("A. Pavlovic", 7.82, "Bayern Munich", 22);
  addPlayer("N. Brown", 7.07, "Bayern Munich", 23);
  addPlayer("J. Tah", 7.44, "Bayern Munich", 30);
  addPlayer("M. Neuer", 7.01, "Bayern Munich", 40);
  addPlayer("J. Urbig", 6.87, "Bayern Munich", 23);
  addPlayer("T. Bischof", 7.38, "Bayern Munich", 21);
  addPlayer("M. Beier", 6.88, "Borussia Dortmund", 24);
  addPlayer("N. Schlotterbeck", 7.43, "Borussia Dortmund", 27);
  addPlayer("W. Anton", 7.38, "Borussia Dortmund", 30);
  addPlayer("F. Nmecha", 7.47, "Borussia Dortmund", 26);
  addPlayer("D. Raum", 7.49, "RB Leipzig", 28);
  addPlayer("B. Henrichs", 6.75, "RB Leipzig", 29);
  addPlayer("R. Baku", 7.06, "RB Leipzig", 28);
  addPlayer("B. Gruda", 7.57, "RB Leipzig", 22);
  addPlayer("J. Burkardt", 7.64, "Eintracht Frankfurt", 26);
  addPlayer("Y. Ebnoutalib", 7.59, "Eintracht Frankfurt", 23);
  addPlayer("R. Reitz", 6.79, "RB Leipzig", 24);
  addPlayer("E. Baum", 6.91, "Eintracht Frankfurt", 21);
  addPlayer("N. Atubolu", 7.05, "Eintracht Frankfurt", 24);
  addPlayer("R. Koch", 7.31, "Eintracht Frankfurt", 30);
  addPlayer("M. Gotze", 7.17, "Eintracht Frankfurt", 34);
  addPlayer("D. Seimen", 6.78, "VfB Stuttgart", 21);
  addPlayer("A. Stiller", 7.24, "VfB Stuttgart", 25);
  addPlayer("J. Leweling", 6.72, "VfB Stuttgart", 25);
  addPlayer("C. Fuhrich", 7.27, "VfB Stuttgart", 28);
  addPlayer("G. Promel", 6.94, "VfB Stuttgart", 31);
  addPlayer("M. Mittelstadt", 7.88, "VfB Stuttgart", 29);
  addPlayer("J. Chabot", 7.34, "VfB Stuttgart", 28);
  addPlayer("F. Jeltsch", 6.83, "VfB Stuttgart", 20);
  addPlayer("N. Fullkrug", 7.86, "Werder Bremen", 33);
  addPlayer("P. Tietz", 7.44, "Mainz 05", 29);
  addPlayer("M. Krattenmacher", 6.93, "Elversburg", 21);
  addPlayer("S. El-mala", 7.31, "FC Koln", 20);
  addPlayer("F. Neuhaus", 7.34, "B. Monchengladbach", 29);
  addPlayer("H. Behrens", 7.62, "Augsburg", 21);
  addPlayer("P. Treu", 6.84, "Freiburg", 26);
  addPlayer("D. Scherhant", 7.12, "Freiburg", 24);
  addPlayer("T. Scheller", 7.18, "Paderborn", 24);
  addPlayer("F. Dahmen", 7.25, "Augsburg", 28);
  addPlayer("F. Keidel", 7.20, "Elversberg", 23);
  addPlayer("W. Mohya", 7.07, "B. Monchengladbach", 17);
  addPlayer("N. Amiri", 7.39, "Mainz 05", 30);
  addPlayer("M. Rosenfelder", 6.75, "Freiburg", 23);
  addPlayer("B. Conte", 6.93, "Hoffenheim", 23);
  addPlayer("O. Baumann", 6.75, "Hoffenheim", 36);
  addPlayer("K. Havertz", 7.00, "Arsenal", 27);
  addPlayer("P. Gross", 7.50, "Brighton", 35);
  addPlayer("V. Janelt", 7.39, "Brentford", 28);
  addPlayer("K. Schade", 6.75, "Brentford", 25);
  addPlayer("B. Leno", 6.74, "Fulham", 34);
  addPlayer("M. Rohl", 6.94, "Everton", 24);
  addPlayer("F. Wirtz", 7.64, "Liverpool", 23);
  addPlayer("A. Stach", 6.99, "Leeds United", 28);
  addPlayer("M. Thiaw", 7.01, "Newcastle United", 25);
  addPlayer("L. Goretzka", 6.67, "Aston Villa", 31);
  addPlayer("Y. Bisseck", 7.22, "Inter Milan", 26);
  addPlayer("M. Kempf", 6.99, "Como", 31);
  addPlayer("R. Gosens", 6.78, "Schalke", 32);
  addPlayer("L. Karius", 6.96, "Schalke", 33);
  addPlayer("N. Woltemade", 7.04, "Juventus", 24);
  addPlayer("K. Adeyemi", 7.24, "Barcelona", 24);
  addPlayer("A. Rudiger", 7.18, "Real Madrid", 33);
  addPlayer("K. Trapp", 7.08, "Paris FC", 36);
  addPlayer("P. Brunner", 7.20, "Monaco", 20);
  addPlayer("T. Kehrer", 7.55, "Ajax", 30);
  addPlayer("J. Brandt", 7.39, "Ajax", 30);
  addPlayer("M. ter Stegen", 7.25, "Ajax", 34);
  addPlayer("A. Nubel", 6.48, "Besiktas", 30);
  addPlayer("K. Demirbay", 7.26, "Kasimpasa", 33);
  addPlayer("L. Sane", 6.49, "Galatasaray", 30);
  addPlayer("I. Gundogan", 6.35, "Galatasaray", 36);
  addPlayer("Y. Moukoko", 6.40, "Corum FK", 22);
  addPlayer("N. Tresoldi", 7.67, "Club Brugge", 22);
  addPlayer("M. Reus", 7.31, "LA Galaxy", 37);
  addPlayer("T. Muller", 7.31, "Vancouver Whitecaps", 37);
  addPlayer("T. Werner", 7.01, "San Jose Earthquakes", 30);
  addPlayer("J. Draxler", 7.52, "Al-Ahli", 33);
  addPlayer("M. Ginter", 7.40, "Freiburg", 32);
  addPlayer("N. Noll", 7.46, "Paderborn", 23);
  addPlayer("L. Curda", 7.27, "Paderborn", 25);
  addPlayer("M. Eggestein", 7.28, "Freiburg", 30);
  addPlayer("M. Schwabe", 7.35, "FC Koln", 31);
  addPlayer("M. Wolf", 7.32, "Augsburg", 31);
  addPlayer("J. Beste", 7.05, "Freiburg", 27);
  addPlayer("T. Krauss", 7.25, "FC Koln", 25);
  addPlayer("M. Backhaus", 6.80, "Freiburg", 22);
  addPlayer("A. Knauff", 7.39, "Eintracht Frankfurt", 24);
  addPlayer("Y. Engelhardt", 7.04, "Freiburg", 25);
  addPlayer("T. Becker", 7.10, "Schalke", 29);
  addPlayer("J. Vagnoman", 7.15, "VfB Stuttgart", 25);
  addPlayer("M. Hannes", 7.15, "Paderborn", 22);
  addPlayer("M. Bulter", 7.14, "FC Koln", 33);
  addPlayer("J. Horst", 7.12, "Paderborn", 24);
  addPlayer("A. Kade", 7.16, "Augsburg", 22);
  addPlayer("F. Reese", 7.92, "Wolfsburg", 29);
  addPlayer("J. Krahl", 7.93, "Kaiserslautern", 26);
  addPlayer("R. Fellhauer", 7.18, "Augsburg", 28);
  addPlayer("A. Pieper", 6.99, "Werder Bremen", 28);

  sortPlayers();

  for (int i = 0; i < playerCount; i++) {
    int column = i % 10;
    int row = i / 10;

    players[i].x = 114 + column * 108;
    players[i].y = 158 + row * 57;
  }
}

void addPlayer(String name, float rating, String club, int age) {
  players[playerCount] = new Player(name, rating, club, age);
  playerCount++;
}

void sortPlayers() {
  for (int i = 0; i < playerCount - 1; i++) {
    for (int j = 0; j < playerCount - i - 1; j++) {

      if (players[j].rating < players[j + 1].rating) {
        Player temporary = players[j];
        players[j] = players[j + 1];
        players[j + 1] = temporary;
      }
    }
  }
}

void draw() {
  background(255);

  // Heading
  fill(25);
  textAlign(CENTER);
  textSize(27);
  text("GERMAN FOOTBALL PLAYER RATINGS", width / 2, 42);

  fill(120);
  textSize(13);
  text("", width / 2, 70);

  stroke(235);
  strokeWeight(1);
  line(55, 100, 1145, 100);

  for (int i = 0; i < playerCount; i++) {
    players[i].update();
    players[i].display();
  }

  drawInformationPanel();

  fill(150);
  textSize(11);
  textAlign(CENTER);
  text("CLICK A STAR TO DISCOVER A PLAYER", width / 2, 880);
}

void drawInformationPanel() {
  stroke(225);
  strokeWeight(1);
  fill(250);
  rect(55, 715, 1090, 135, 12);

  textAlign(CENTER);

  if (selectedPlayer == null) {
    fill(80);
    textSize(18);
    text("Select a player", width / 2, 765);

    fill(140);
    textSize(13);
    text("Click any spinning star to reveal their information",
      width / 2, 800);
  } else {
    fill(35);
    textSize(23);
    text(selectedPlayer.name, width / 2, 753);

    fill(190, 145, 35);
    textSize(20);
    text("Rating: " + nf(selectedPlayer.rating, 0, 2),
      width / 2, 786);

    fill(80);
    textSize(14);
    text("Club: " + selectedPlayer.club +
      "     |     Age: " + selectedPlayer.age,
      width / 2, 817);
  }
}

void mousePressed() {
  for (int i = 0; i < playerCount; i++) {
    if (players[i].isMouseOver(mouseX, mouseY)) {
      selectedPlayer = players[i];
      break;
    }
  }
}


class Player {

  String name;
  float rating;
  String club;
  int age;

  float x;
  float y;
  float rotation;
  float spinSpeed;

  Player(String playerName, float playerRating,
         String playerClub, int playerAge) {

    name = playerName;
    rating = playerRating;
    club = playerClub;
    age = playerAge;

    rotation = random(TWO_PI);
    spinSpeed = random(0.012, 0.035);
  }

  void update() {
    rotation += spinSpeed;
  }

  void display() {

    pushMatrix();
    translate(x, y);
    rotate(rotation);

    if (selectedPlayer == this) {
      fill(230, 160, 35);
      stroke(170, 110, 20);
      strokeWeight(2);
    } else {
      fill(245, 205, 95);
      stroke(205, 160, 45);
      strokeWeight(1.2);
    }

    beginShape();

    for (int i = 0; i < 10; i++) {
      float angle = -HALF_PI + i * TWO_PI / 10;

      float radius;

      if (i % 2 == 0) {
        radius = 21;
      } else {
        radius = 9;
      }

      float starX = cos(angle) * radius;
      float starY = sin(angle) * radius;

      vertex(starX, starY);
    }

    endShape(CLOSE);

    popMatrix();

    fill(110);
    textAlign(CENTER);
    textSize(10);

    int rank = getRank();
    text(rank, x, y + 34);
  }

  int getRank() {
    for (int i = 0; i < playerCount; i++) {
      if (players[i] == this) {
        return i + 1;
      }
    }
    return 0;
  }

  boolean isMouseOver(float mouseX, float mouseY) {
    return dist(mouseX, mouseY, x, y) < 25;
  }
}
