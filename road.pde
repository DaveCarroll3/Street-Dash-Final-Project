class RoadManager {

  float roadX, roadW, laneWidth;

  RoadManager(float screenW) {

    roadW = screenW * 0.6;
    roadX = (screenW - roadW) / 2;
    laneWidth = roadW / 3;
  }

  float laneCenter(int lane) {
    return roadX + laneWidth * (lane + 0.5);
  }

  float laneLine(int index) {
    return roadX + laneWidth * index;
  }
}
