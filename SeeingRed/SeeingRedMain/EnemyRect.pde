// Rectangle type enemy object
// Rectangle enemes are big and slow

class eRectangle {
  PVector position;
  PVector size;
  float speed;
  
  color enemyCol;
  
  eRectangle() {
    position = new PVector(-60,random(450));
    size = new PVector(50,random(330));
    speed = 1;
    
    enemyCol = color(255,0,0);
  }
  
  void drawRectangle(){
    rectMode(CENTER);
    fill(enemyCol);
    rect(position.x,position.y,size.x,size.y);
  }
  
  void moveRectangle(){
    position.x+=speed;
  }
  
  // Checks if player hit enemy, reduces returns true if so
  boolean hitPlayer(float plR){
    if ((mouseX-(plR/2)) <= (position.x+(size.x/2)) && (mouseX+(plR/2)) >= (position.x-(size.x/2)) && (mouseY-(plR/2)) <= (position.y+(size.y/2)) && (mouseY+(plR/2)) >= (position.y-(size.y/2))) {
      return true;
    }
    return false;
  }
}
  
