//=================================================
// STARS CLASS
// One stars object creates one star on the screen and is used twice:
//     -on star page, one for each of the seven initiaors
//     -on the planet page, a copy of the clicked star is drawn in the middle
// The size and colour come from the stars pct value of (0-1), which main calculates in calculateStarPercentage()
//=================================================
class Stars {
  // ---------- Data the star is built from ----------
  float decimal;       // This is used to store the deimal calculation from main
  float maxDiameter=350;  // This sets the max diameter for all stars
  float x, y;          // This is x and y coordinates for the satr
  // ---------- Position and design of the star ----------
  color col;           // This is so a colour can be created and then stored
  float StarDiameter;  // This is where the real dimater of each star will be stored
  String tableCode; // Stars initiator code 
  
  // -----------------------------------------------------
  // tars(float decimal, float x, float y, String tableCode)
  // The constructor runs once each time a star is created uisng new Stars(...) and builds the star from the arguments passed into the parameters
  // decimal is the pct value from 0-1, (x, y) are the centre coordiantes of each star on the screen and tableCode is th einitiator code from the CSV file (e.g. "Me")
  // StarDiameter is the actual diameter size the star takes, so if diameter is larger then StarDiameter is larger as well
  // Based on decimal if it is less than equal to 0.1, then the colour is a crimson red, if it is greater than 0.1 less than or equal to 0.3 the sun is gold/yellow, if larger than 0.3 than it is a blue colour
  // -----------------------------------------------------
  Stars(float decimal, float x, float y, String tableCode) {
    // 'this.' makes it so it refers to the current object instance.
    this.decimal=decimal;
    this.x=x;
    this.y=y;
    this.tableCode=tableCode;

    // this will dictate colour of sun based on its size
    StarDiameter = (decimal * maxDiameter);
    
    //if statemnt to determine colour for Star object instance
    if (decimal <= 0.1)
    {
      // This is a crimson red to represent dwarf stars as they are small
      col = color(255, 25, 35);
    } else if (decimal>0.1 && decimal<=0.3)
    {
      // This colour is more of the standard Goldish/Yellow-Orange Sun
      col = color(255, 185, 0);
    } else
    {
      // This Colour is more of a azure blue
      col = color(0, 128, 255);
    }
  }
  
  // -----------------------------------------------------
  // glow()
  // Draws softer halo layers around the star. it draws three layers which are see through to create a glowing effect.
  // The glow have the same colour as the sun, they are on top of eachother and the bigger the layer the fainter the colour
  // The outer layer is 2.5x the star's diameter, but has opacity 35 (most transparent), middle is 1.6x the star's diameter, opacity 50, inner is 1.2x the star's diameter, but opacity is 70 (least transparent)
  // The layers create fading glow effect, are wrapped in 'pushStyle()/popStyle()' so ut does not effect anything else
  // -----------------------------------------------------
  void glow()
  {
    pushStyle();                               // Saves the current drawing settings
    // outer glow - It tkes the RGB values from 'col'
    fill(red(col), green(col), blue(col), 35);  // 5 makes high transparancy
    circle(x, y, StarDiameter * 2.5);            // makes it so radius is 2.5x larger than original

    // middle glow - It tkes the RGB values from 'col'
    fill(red(col), green(col), blue(col), 50);  // 15 makes it less transparant compared to 5
    circle(x, y, StarDiameter * 1.6);            // makes it so radius is 1.6x larger than original

    // inner glow - It tkes the RGB values from 'col'
    fill(red(col), green(col), blue(col), 70); // 35 makes it less transparant compared to 15
    circle(x, y, StarDiameter * 1.2);            // makes it so radius is 1.2x larger than original
    popStyle();                                // Restores any previous settings
  }
  
  // -----------------------------------------------------
  // display()
  // Draws the entire star onto the screen. This method is called in main in displayHoverStar() method for each planet.
  // Removes outlines, draws the glow first then fills the colour of the circle and draws the circle using the x,y coordinates and StarDiameter
  // -----------------------------------------------------
  void display() 
  {
    noStroke();               // Removes any outlines
    glow();                   // Calls on the glow method
    fill(col);                // It makes the Star the colour using col from if loop
    circle(x, y, StarDiameter); // This renders the image for The star
  }
}