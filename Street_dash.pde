import processing.sound.*;

GameManager game;
RoadManager road;
SoundManager soundManager;

Player player;
ArrayList<Obstacle> obstacles = new ArrayList<Obstacle>();

// images
PImage player1Img, player2Img, player3Img;
PImage bushImg, dumpsterFireImg, fireHydrantImg;

// home button
float homeBtnX, homeBtnY, homeBtnW = 200, homeBtnH = 70;

// scenery
float sceneryOffsetY = 0;

//game setup
void setup() {
  size(600, 800);

  road = new RoadManager(width);
  game = new GameManager();
  soundManager = new SoundManager(this);

  // images
  player1Img = loadImage("runningman.png");
  player2Img = loadImage("f1car.png");
  player3Img = loadImage("semitruck.png");

  bushImg = loadImage("bush.png");
  dumpsterFireImg = loadImage("dumpsterfire.png");
  fireHydrantImg = loadImage("firehydrant.png");

  textAlign(CENTER, CENTER);
}

//draw
void draw() {

  // RESET RENDER STATE
  rectMode(CORNER);
  imageMode(CORNER);
  textAlign(CENTER, CENTER);

  background(50, 150, 50);

  if (!game.started) {
    drawStartScreen();
    return;
  }

  drawRoad();
  drawSidewalks();
  drawLaneMarkers();

  player.show();
  player.move();

  if (!game.over) {
    handleObstacles();
    game.addScore();
    game.updateLevel();
  }

  // WIN CONDITION
  if (game.level == 3 && millis() - game.startTime > game.levelDuration * 3) {
    game.win = true;
    game.over = true;
  }

  drawHUD();

  if (game.over) {
    soundManager.stop();

    textAlign(CENTER, CENTER);
    rectMode(CENTER);

    if (game.win) drawWinScreen();
    else drawGameOverScreen();
  }
}

void drawHUD() {

  textAlign(LEFT, TOP);
  fill(255);
  textSize(24);
  text("Score: " + game.score, 10, 10);

  textAlign(RIGHT, TOP);
  text("Level: " + game.level, width - 10, 10);
}

//interactive
void mousePressed() {

  if (!game.started) {
    if (dist(mouseX, mouseY, width/2 - 150, height/2) < 60) startGame(1);
    else if (dist(mouseX, mouseY, width/2, height/2) < 60) startGame(2);
    else if (dist(mouseX, mouseY, width/2 + 150, height/2) < 60) startGame(3);
  }

  if (game.over) {
    if (mouseX > homeBtnX - homeBtnW/2 &&
        mouseX < homeBtnX + homeBtnW/2 &&
        mouseY > homeBtnY - homeBtnH/2 &&
        mouseY < homeBtnY + homeBtnH/2) {
      resetGame();
    }
  }
}

//start game
void startGame(int type) {

  game.start();
  obstacles.clear();

  player = new Player(type);

  soundManager.playForCharacter(type);
}

//reset game
void resetGame() {

  game = new GameManager();
  obstacles.clear();
  soundManager.stop();

  rectMode(CORNER);
  textAlign(CENTER, CENTER);
}

//draw the road
void drawRoad() {
  fill(100);
  noStroke();
  rect(road.roadX, 0, road.roadW, height);
}

//draw the sidewalk on either side of the road
void drawSidewalks() {

  sceneryOffsetY += game.obstacleSpeed;

  drawSidewalk(road.roadX - 25);
  drawSidewalk(road.roadX + road.roadW);
}

void drawSidewalk(float x) {

  float w = 25;

  fill(180);
  rect(x, 0, w, height);

  stroke(150);
  float tile = 40;
  float offset = sceneryOffsetY % tile;

  for (float y = -tile + offset; y < height; y += tile) {
    line(x, y, x + w, y);
  }

  noStroke();
}

//draw the lane markers on the road
void drawLaneMarkers() {

  stroke(255);
  strokeWeight(4);

  float markerH = 40;
  float gap = 20;

  for (int i = 1; i <= 2; i++) {

    float x = road.laneLine(i); // ✅ FIXED (boundary, not center)

    for (float y = game.laneOffset % (markerH + gap) - (markerH + gap);
         y < height;
         y += markerH + gap) {

      line(x, y, x, y + markerH);
    }
  }

  game.laneOffset += game.obstacleSpeed;
}

//start screen
void drawStartScreen() {

  fill(255);
  textSize(48);
  text("Select Your Car", width/2, height/4);

  imageMode(CENTER);

  image(player1Img, width/2 - 150, height/2, 80, 120);
  image(player2Img, width/2, height/2, 80, 120);
  image(player3Img, width/2 + 150, height/2, 80, 120);
}

//game over/lose screen
void drawGameOverScreen() {

  fill(0, 180);
  rect(width/2, height/2, width, height);

  fill(255, 0, 0);
  textSize(64);
  text("GAME OVER", width/2, height/2 - 140);

  fill(255);
  textSize(32);
  text("Final Score: " + game.score, width/2, height/2 - 60);

  homeBtnX = width/2;
  homeBtnY = height/2 + 80;

  fill(50, 100, 255);
  rect(homeBtnX, homeBtnY, homeBtnW, homeBtnH, 15);

  fill(255);
  textSize(28);
  text("HOME", homeBtnX, homeBtnY);
}

//game win screen
void drawWinScreen() {

  fill(0, 200);
  rect(width/2, height/2, width, height);

  fill(0, 255, 0);
  textSize(64);
  text("WINNER!", width/2, height/2 - 140);

  fill(255);
  textSize(32);
  text("Final Score: " + game.score, width/2, height/2 - 60);

  homeBtnX = width/2;
  homeBtnY = height/2 + 80;

  fill(50, 100, 255);
  rect(homeBtnX, homeBtnY, homeBtnW, homeBtnH, 15);

  fill(255);
  textSize(28);
  text("HOME", homeBtnX, homeBtnY);
}

//obstacles
void handleObstacles() {

  if (frameCount % 60 == 0) {
    obstacles.add(new Obstacle());
  }

  for (int i = obstacles.size() - 1; i >= 0; i--) {

    Obstacle o = obstacles.get(i);

    o.show();
    o.move();

    if (o.hits(player)) game.over = true;
    if (o.y > height) obstacles.remove(i);
  }
}
