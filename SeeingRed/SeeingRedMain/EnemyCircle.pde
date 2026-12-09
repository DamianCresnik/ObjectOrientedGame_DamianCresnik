// Circle type enemy object
// Circle enemies are very basic and move across the screen at a moderate speed

class eCircle {
  PVector position;
  float tempSize;
  PVector size;
  PVector speed;
  
  color enemyCol;
  
  eCircle() {
    position = new PVector(-50,random(450));
    tempSize = random(25)+20;
    size = new PVector(tempSize,tempSize);
    speed = new PVector(random(3)+2,0);
    
    enemyCol = color(255,0,0);
  }
  
  void drawCircle(){
    fill(enemyCol);
    ellipse(position.x,position.y,size.x,size.y);
  }
  
  void moveCircle(){
    position.x += speed.x;
  }
  
  // Checks if player hit enemy, reduces returns true if so
  boolean hitPlayer(float plX, float plY, float plR){
    float distance = dist(position.x,position.y,plX,plY);
    return distance < ((size.x/2) + (plR/2));
  }
}
