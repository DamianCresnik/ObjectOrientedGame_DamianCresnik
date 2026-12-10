// The player Object

class Player {
  PVector position;
  float size;
  
  color playerCol;
  
  int maxHp;
  int curHp;
  boolean isDead;
  boolean iFrames;
  float iFrameTimer;
  
  Player(){
    // Constrains the player to have their object be within the play area.
    position = new PVector(1300,0);
    position.x = constrain(mouseX,0,1300);
    position.y = constrain(mouseY,0,450);
    size = 20;
    
    playerCol = color(255);
    
    //Player has 3 hp, game will constanly check if they are dead.
    // iFrames gives the player a chance to be not damaged after being hit, preventing the player from being hit every frame
    maxHp = 3;
    curHp = maxHp;
    isDead = false;
    iFrames = false;
    iFrameTimer = 650;
  }
  
  void drawPlayer(){
    if (iFrames == true) {
      fill(playerCol,random(200));
      noStroke();
      ellipse(position.x,position.y,size,size);
    }
    else {
      fill(playerCol);
      noStroke();
      ellipse(position.x,position.y,size,size);
    } 
  }
  
  void movePlayer(){
    position.x = mouseX;
    position.y = mouseY;
    iFrameTimer-=(frameCount/20);
  }
  
  void drawPlayerHP(){
    // HP is purposefully placed near enemy spawns so that the player can see both at once when checking
    if (curHp == 3) {
      fill(0,255,0);
      ellipse(30,30,30,30);
      ellipse(60,30,30,30);
      ellipse(90,30,30,30);
    }
    else if (curHp == 2) {
      fill(0,255,0);
      ellipse(30,30,30,30);
      ellipse(60,30,30,30);
      fill(100,0,0);
      ellipse(90,30,30,30);
    }
    else if (curHp == 1) {
      fill(0,255,0);
      ellipse(30,30,30,30);
      fill(100,0,0);
      ellipse(60,30,30,30);
      ellipse(90,30,30,30);
    }
    
  }
  
  // Check players hp, if they take damage give them invincibility frames
  void checkHp(){
    if (curHp < maxHp) {
      iFrameTimer = 650;
      iFrames = true;
      maxHp-=1;
    }
    
    
    if (iFrameTimer <= 0) {
      iFrames = false;
    }
  }
  
  // used by enemies to check if they are allowed to damage player
  boolean canBeDamaged(){
    if (iFrames == true) {
      return false;
    }
    return true;
  }
  
  void isPlayerDead(){
    if (curHp <= 0){
        isDead = true;
    }
    
    if (isDead == true) {
      exit();
    }
  }
}
