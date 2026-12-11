// Main file for the seeing red game
ScoreBoard scoreboard;

Player player;
EnemyManager enemyManager;

// commit test
void setup(){
  size(1300,450);
  player = new Player();
  scoreboard = new ScoreBoard();
  
  enemyManager = new EnemyManager();
}

void draw(){
  background(0);
  
  player.movePlayer();
  player.drawPlayer();
  player.drawPlayerHP();
  player.isPlayerDead();
  
  
  player.checkHp();
  
  if (player.isPlayerDead()) {
    scoreboard.scoreOn = true;
    scoreboard.drawScoreboard();
  }
}

void keyPressed(){
    if (key == 'q' && scoreboard.scoreOn == true) {
      scoreboard.quitProgram();
    }
  }
