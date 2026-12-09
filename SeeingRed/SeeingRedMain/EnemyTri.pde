// Triangle type enemy object
// Triangle enemies start slow but rapidly accelerate towards the right side of the screen

class eTriangle {
  PVector position;
  PVector speed;
  PVector acceleration;
  
  float SizeModifier;
  
  color enemyCol;
  
  eTriangle() {
    position = new PVector(-30,random(450));
    speed = new PVector(0.5,0);
    acceleration = new PVector(0.01,0);
    
    SizeModifier = 10;
    
    enemyCol = color(255,0,0);
  }
  
  void drawTriangle(){
    fill(enemyCol);
    triangle(position.x-SizeModifier,position.y-SizeModifier,position.x-SizeModifier,position.y+SizeModifier,position.x+(SizeModifier*2),position.y);
  }
  
  void moveTriangle(){
    accelerateTri();
    position.x += speed.x;
  }
  
  void accelerateTri(){
    speed.x+=acceleration.x;
    acceleration.x+=0.002;
  }
  
  // Checks if player hit enemy, reduces returns true if so
  boolean hitPlayer(float plX, float plY, float plR){
    float distance = dist(position.x,position.y,plX,plY);
    return distance < ((SizeModifier*2) + (plR/2));
  }
}
