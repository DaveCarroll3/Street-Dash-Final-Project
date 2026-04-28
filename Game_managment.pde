class GameManager {

  int score = 0;
  int level = 1;

  boolean started = false;
  boolean over = false;
  boolean win = false;

  int startTime;
  int levelDuration = 20000;

  int obstacleSpeed = 7;
  float laneOffset = 0;

  void start() {
    started = true;
    over = false;
    win = false;

    score = 0;
    level = 1;
    obstacleSpeed = 7;

    startTime = millis();
  }

  void addScore() {
    score++;
  }

  void updateLevel() {

    int elapsed = millis() - startTime;

    if (elapsed > levelDuration && level == 1) {
      level = 2;
      obstacleSpeed = 9;
    }

    if (elapsed > levelDuration * 2 && level == 2) {
      level = 3;
      obstacleSpeed = 11;
    }
  }
}
