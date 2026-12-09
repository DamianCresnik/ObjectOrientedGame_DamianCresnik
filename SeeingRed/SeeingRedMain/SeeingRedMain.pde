// Main file for the seeing red game


Player player;

void setup(){
  size(1300,450);
  player = new Player();
}

void draw(){
  background(0);
  
  player.movePlayer();
  player.drawPlayer();
  player.drawPlayerHP();
  player.isPlayerDead();
}
