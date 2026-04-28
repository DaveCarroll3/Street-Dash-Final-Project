class Player {

  float x, y, w = 50, h = 80;
  PImage img;

  Player(int type) {

    int lane = 1;

    x = road.laneCenter(lane) - w/2;
    y = height - h - 20;

    if (type == 1) img = player1Img;
    if (type == 2) img = player2Img;
    if (type == 3) img = player3Img;
  }

  void show() {
    image(img, x, y, w, h);
  }

  void move() {

    if (!game.over && keyPressed) {
      if (keyCode == LEFT) x -= 8;
      if (keyCode == RIGHT) x += 8;
    }

    x = constrain(x, road.roadX, road.roadX + road.roadW - w);
  }
}
