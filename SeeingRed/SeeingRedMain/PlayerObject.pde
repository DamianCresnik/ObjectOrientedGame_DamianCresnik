// The player Object
<<<<<<< HEAD
class Player {
  PVector position;
  float size;
  
  color playerCol;
  
  int healthPoints;
  boolean isDead;
  
  Player(){
    position = new PVector(1300,0);
    position.x = constrain(mouseX,0,1300);
    position.y = constrain(mouseY,0,450);
    size = 20;
    
    playerCol = color(255);
    
    healthPoints = 3;
    isDead = false;
  }
  
  void drawPlayer(){
    fill(playerCol);
    ellipse(position.x,position.y,size,size);
  }
  
  void movePlayer(){
    position.x = mouseX;
    position.y = mouseY;
  }
}
=======
>>>>>>> 9e1c6eebeb0b0646b0789dfff6d500097ee90f68
