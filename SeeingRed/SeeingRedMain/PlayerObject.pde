// The player Object

class Player {
  PVector position;
  float size;
  
  color playerCol;
  
  int healthPoints;
  boolean isDead;
  boolean iFrames;
  
  Player(){
    // Constrains the player to have their object be within the play area.
    position = new PVector(1300,0);
    position.x = constrain(mouseX,0,1300);
    position.y = constrain(mouseY,0,450);
    size = 20;
    
    playerCol = color(255);
    
    //Player has 3 hp, game will constanly check if they are dead.
    // iFrames gives the player a chance to be not damaged after being hit, preventing the player from being hit every frame
    healthPoints = 3;
    isDead = false;
    iFrames = false;
  }
  
  void drawPlayer(){
    fill(playerCol);
    ellipse(position.x,position.y,size,size);
  }
  
  void movePlayer(){
    position.x = mouseX;
    position.y = mouseY;
  }
  
  void drawPlayerHP(){
    // HP is purposefully placed near enemy spawns so that the player can see both at once when checking
    fill(0,255,0);
    ellipse(30,30,30,30);
    ellipse(60,30,30,30);
    ellipse(90,30,30,30);
  }
  
  void isPlayerDead(){
    if (healthPoints <= 0){
        isDead = true;
    }
    
    if (isDead == true) {
      exit();
    }
  }
}
