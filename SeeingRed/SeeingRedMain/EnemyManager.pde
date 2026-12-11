// File that stores information and controls the spawning behaviour of all enemies

class EnemyManager {
  
  
  Object[] enemyTracker;
  
  float gameStartCountdown;
  float shapeTimer;
  
  EnemyManager() {

    enemyTracker = new Object[100];
    
    gameStartCountdown = 300;
    shapeTimer = 0;
  }
  
  void gameplay(){
    if (gameStartCountdown<=0) {
      spawnShape();
    }
    else {
      gameStartCountdown-=frameCount/10;
    }
  }
  
  void spawnShape(){}
  
  void rollShapes() {
    int roll = 0;
    for (int i = 0; i>enemyTracker.length; i++) {
      roll = int(random(1,5));
      if (roll == 1) {
        enemyTracker[i] = new eCircle();
      }
      else if (roll == 2) {
        enemyTracker[i] = new eRectangle();
      }
      else if (roll == 3) {
        enemyTracker[i] = new eTriangle();
      }
      else if (roll == 4) {
        enemyTracker[i] = new eStar();
      }
      else {
        println("huh?");
      }
    }
  }
}
