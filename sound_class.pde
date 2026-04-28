class SoundManager {

  SoundFile s1, s2, s3;
  SoundFile current;

  SoundManager(PApplet app) {
    s1 = new SoundFile(app, "sound1.wav");
    s2 = new SoundFile(app, "sound2.wav");
    s3 = new SoundFile(app, "sound3.wav");
  }

  void playForCharacter(int type) {

    stop();

    if (type == 1) current = s1;
    if (type == 2) current = s2;
    if (type == 3) current = s3;

    if (current != null) current.loop();
  }

  void stop() {
    if (current != null && current.isPlaying()) {
      current.stop();
    }
  }
}
