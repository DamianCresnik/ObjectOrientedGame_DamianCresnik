// Star type enemy object 
// Star enemies explod after reaching a certain point, the player must avoid the blast                                                                                                                                                                                                                                                                                                                                                                                                                  

class eStar {
  PVector position;
  float sizeMod;
  float speed;
  
  float explodeDistance;
  float explodeTimer;
  boolean isExploding;
  color enemyCol;
  float colorMod;
  float opacityMod;
  
  boolean canExplodeDamage;
  
  eStar() {
    position = new PVector(-50,random(450));
    sizeMod = 10;
    speed = random(2)+2;
    
    // The star enemy picks a random distance on the board past 600 pixels, once it reaches that location it explodes
    explodeDistance = random(600) + 600;
    explodeTimer = 1000;
    isExploding = false;
    enemyCol = color(100,0,0);
    colorMod = map(position.x,0,explodeDistance,100,255);
    opacityMod = map(explodeTimer,0,1000,0,255);
    
    canExplodeDamage = true;
  }
  
  // the star about to explode is visually communicated to the player by color
  void changeColor(){
    colorMod = map(position.x,0,explodeDistance,100,255);
    enemyCol = color(colorMod,0,0);
  }
  
  void moveStar(){
    position.x+=speed;
  }
  
  void drawStar(){
    //Draw explosion
    if (isExploding == true) {
      noFill();
      opacityMod = map(explodeTimer,0,1000,0,255);
      stroke(enemyCol,opacityMod);
      strokeWeight(25);
      ellipse(position.x,position.y,sizeMod,sizeMod);
      sizeMod+=10;
      explodeTimer-=frameCount/15;
      noStroke();
      
      //This bit of code with canExplodeDamage being disabled earlier than isExploding
      //Is necissary to give the player leniency with the less visible explosion being non-damaging
      if (explodeTimer <= 150) {
        canExplodeDamage = false;
      }
      if (explodeTimer <= 0) {
        isExploding = false;
      }
    }
    
    // draw regular star
    else {
    noStroke();
    fill(enemyCol);
    triangle(position.x+sizeMod,position.y-5,position.x-sizeMod,position.y-5,position.x,position.y-sizeMod*2);
    triangle(position.x+5,position.y+sizeMod,position.x+5,position.y-sizeMod,position.x+sizeMod*2,position.y);
    triangle(position.x-sizeMod,position.y+5,position.x+sizeMod,position.y+5,position.x,position.y+sizeMod*2);
    triangle(position.x-5,position.y+sizeMod,position.x-5,position.y-sizeMod,position.x-sizeMod*2,position.y);
    }
  }
  
  void explodeCheck() {
    if (position.x >= explodeDistance) {
      isExploding = true;
      speed = 0;
    }
  }
  
  // Checks if player hit enemy, reduces returns true if so, this one is harder, as it needs to keep track of both the exploding phase and non-exploding phase
  boolean hitPlayer(float plX, float plY, float plR){
    if (isExploding == false) {
      float distance = dist(position.x,position.y,plX,plY);
      return distance < ((sizeMod*2) + (plR/2));
    }
    else {
      if (canExplodeDamage == true) {
        float distance = dist(position.x,position.y,plX,plY);
        return distance < ((sizeMod/2) + (plR/2));
      }
      return false;
    }
    
  }
}
