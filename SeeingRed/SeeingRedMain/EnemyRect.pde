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
  boolean hitPlayer(float plX, float plY, float plR){
    float distance = dist(position.x,position.y,plX,plY);
    distance = constrain();
    return distance < (plX);
}
