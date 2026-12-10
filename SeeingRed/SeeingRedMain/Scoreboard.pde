// Scoreboard class, brings up menu when player dies asking if the player wants to retry.

class ScoreBoard {
  String cont;
  String quit;
  PVector contPos;
  PVector quitPos;
  
  boolean scoreOn;
  
  color contCol;
  color quitCol;
  
  ScoreBoard() {
    cont = "Retry? (Press R)";
    quit = "Quit? (Press Q)";
    contPos = new PVector(510,225);
    quitPos = new PVector(790,225);
    
    contCol = color(34,242,56);
    quitCol = color(240,56,56);
  }
  
  //Displays board
  void drawScoreboard(){
    fill(contCol);
    rectMode(CENTER);
    rect(contPos.x,contPos.y,100,60);
    fill(0);
    text(cont,contPos.x-35,contPos.y);
    
    fill(quitCol);
    rect(quitPos.x,quitPos.y,100,60);
    fill(0);
    text(quit,quitPos.x-35,quitPos.y);
  }
  
  // quit or restary program
  void quitProgram(){
    exit();
  }
}
