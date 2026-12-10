// Main file for the seeing red game
ScoreBoard scoreboard;

Player player;
eCircle tempCircle; // placeholder until enemy manager is made
eTriangle tempTriangle; // placeholder until manager is made
eRectangle tempRect; // placeholder until manager is made
eStar tempStar; // placeholder until manager is made

// commit test
void setup(){
  size(1300,450);
  player = new Player();
  scoreboard = new ScoreBoard();
  
  tempCircle = new eCircle();
  tempTriangle = new eTriangle();
  tempRect = new eRectangle();
  tempStar = new eStar();
}

void draw(){
  background(0);
  
  player.movePlayer();
  player.drawPlayer();
  player.drawPlayerHP();
  player.isPlayerDead();
  
  // placeholder testing for enemies
  tempCircle.drawCircle();
  tempCircle.moveCircle();
  if (tempCircle.hitPlayer(player.position.x,player.position.y,player.size)) {
    if (player.canBeDamaged()){
      player.curHp -= 1;
    }
  }
  player.checkHp();
  
  tempTriangle.drawTriangle();
  tempTriangle.moveTriangle();
  if (tempTriangle.hitPlayer(player.position.x,player.position.y,player.size)) {
    if (player.canBeDamaged()){
      player.curHp -= 1;
    }
  }
  player.checkHp();
  
  tempRect.drawRectangle();
  tempRect.moveRectangle();
  if (tempRect.hitPlayer(player.size)) {
    if (player.canBeDamaged()){
      player.curHp -= 1;
    }
  }
  player.checkHp();
  
  tempStar.changeColor();
  tempStar.drawStar();
  tempStar.moveStar();
  tempStar.explodeCheck();
  if (tempStar.hitPlayer(player.position.x,player.position.y,player.size)) {
    if (player.canBeDamaged()){
      player.curHp -= 1;
    }
  }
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
