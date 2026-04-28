class Obstacle {

  float x, y, w, h;
  PImage img;

  Obstacle() {

    int type = int(random(3));

    if (type == 0) { img = bushImg; w = 80; h = 80; }
    else if (type == 1) { img = dumpsterFireImg; w = 90; h = 70; }
    else { img = fireHydrantImg; w = 50; h = 80; }

    int lane = int(random(3));

    x = road.laneCenter(lane) - w/2;
    y = -h;
  }

  void show() {
    image(img, x, y, w, h);
  }

  void move() {
    y += game.obstacleSpeed;
  }

  boolean hits(Player p) {
    return !(p.x + p.w < x || p.x > x + w || p.y + p.h < y || p.y > y + h);
  }
}
