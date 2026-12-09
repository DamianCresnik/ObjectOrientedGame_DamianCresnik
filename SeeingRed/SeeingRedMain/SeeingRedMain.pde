// Main file for the seeing red game


Player player;
eCircle tempCircle; // placeholder until enemy manager is made

void setup(){
  size(1300,450);
  player = new Player();
  tempCircle = new eCircle();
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
  
}
