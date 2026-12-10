// Main file for the seeing red game


Player player;
eCircle tempCircle; // placeholder until enemy manager is made
eTriangle tempTriangle; // placeholder until manager is made
eRectangle tempRect; // placeholder until manager is made
eStar tempStar; // placeholder until manager is made

void setup(){
  size(1300,450);
  player = new Player();
  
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
    player.healthPoints -= 1;
  }
  
  tempTriangle.drawTriangle();
  tempTriangle.moveTriangle();
  if (tempTriangle.hitPlayer(player.position.x,player.position.y,player.size)) {
    player.healthPoints -= 1;
  }
  
  tempRect.drawRectangle();
  tempRect.moveRectangle();
  if (tempRect.hitPlayer(player.size)) {
    player.healthPoints -= 1;
  }
  
  tempStar.changeColor();
  tempStar.drawStar();
  tempStar.moveStar();
  tempStar.explodeCheck();
  if (tempStar.hitPlayer(player.position.x,player.position.y,player.size)) {
    player.healthPoints -= 1;
  }
}
