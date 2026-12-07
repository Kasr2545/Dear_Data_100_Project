//=================================================
// PLANETS CLASS
// One Planets object makes one plaent on a star's planet page. A planet is one unique combination of location, reason, people and method for the clicked circle. It Stores:
//     - How the planets orbit: (orbital_distance, angle speed)
//     - How it looks (diameter, colour, pattern colour, pattern type)
//     - What the data values represent includes: (the four data values, how many times that combination  occured and the two percentage values)
//     - Where the planet is on screen (planetX, planetY)
// Main creates them in buildPlanets() and stores them in planetList
//=================================================
class Planets {
  // ---------- Orbit ----------
  float orbital_distance; // gap between planets centre and stars centre
  float angle; //where the planet is on its orbital circle
  float speed; // how much the angle grows each frame to mak eplanet move
  
  // ---------- Design ----------
  float diameter; // the width of the planet
  color col; // the planets colour
  color patternColour;// stores the opposite colour of planets colour
  int patternType; //will stor pattern type int val
  
  // ---------- Data the planets represent ----------
  String location; // stores planets location value
  String reason;
  String people;
  String method;
  int count;  // will act as a count
  float localPct; // this will store the  pct the number of tiems the planets have the same data for the chosen star, if you have 2 rows the exact same tht get shown as one planet
  float globalPct;
  
  // ---------- Current positions of planets on screen ----------
  float planetX, planetY;// planets x an y locations
  
  // -----------------------------------------------------
  // The constructor method runs once each time a planet is created with new Planets() in main's buildPlanets(), it takes in:
  // orbital_distance, diameter, angle, speed  : The orbital route and plaent size
  // col, patternColour, patternType           : the colour of the planet andpattern, as well as th epattern design
  // location, reason, people, method          : the four data values that are displayed on the plaents info box
  // count, localPct, globalPct                : the tally and percentages
  // -----------------------------------------------------
  Planets(float orbital_distance, float diameter,float angle, float speed, color col, color patternColour, int patternType, String location, String reason, String people, String method,int count, float localPct, float globalPct)
  {
    // 'this.' makes it so all the varibles below refers to the current Planets instance
    this.orbital_distance=orbital_distance;
    this.diameter=diameter;
    this.angle=angle;
    this.speed=speed;
    this.col=col;
    this.patternColour=patternColour;
    this.patternType=patternType;
    
    this.location=location;
    this.reason=reason;
    this.people=people;
    this.method=method;
    this.count=count;
    this.localPct=localPct;
    this.globalPct=globalPct;
  }
  
  // -----------------------------------------------------
  // update()
  // This moved the planet on its orbit. it adds the planets speed to the angle. Main calls this every frame, but only when the sketch is not paused.
  // This is how the pause button works if pause is pressed the 'update()' is not run and when play is pressed it calls 'update()'to update th epalents angle to move it in its order
  // -----------------------------------------------------
  void update()
  {
    angle=angle+speed; 
  }
  
  // -----------------------------------------------------
  // display(float centreX, float centreY)
  // Draws the planet. Takes the x and y of the star it orbits:
  //     - Works out the new coordiantes of th eplanet using the clicked stars centre x and y coordinates plus the orbital_distance multiplies my cos and sing of the angle then saves them
  //       in planetX and planetY, so isHovered() knows where the planet is at each frame
  //     - Draws the planet as a filled circle with no outline, with its colour and diameter
  //     - Calls the planetpattern() to draw theh pattern on top of the planet
  // -----------------------------------------------------
  void display(float centreX, float centreY)
  {
    planetX=centreX+orbital_distance*cos(angle);// planetX changes as angle updates changing overval of cos(angle)
    planetY=centreY+orbital_distance*sin(angle);// planetY changes as angle updates changing overval of sin(angle)
    noStroke();//removes any outline
    fill(col);//sets the planet base colour
    circle(planetX, planetY, diameter); // planet is renderd
    planetPattern(planetX, planetY); // 
    //
  }
  
  // -----------------------------------------------------
  // planetPattern(float pX, float pY)
  // Draws the pattern on top of the planet, centred at (pX, pY), in th epattern colour. The pattern depends patternType(Set by the people code in main's planetPatternTypes()):
  // 1) Three horizontal stripes    2) Three vertical stripes    3) a dot in the centre of circle 
  // 4) a ring    5) a plus sign    6) for dots 
  // 7) left half filled in withthe opposite colour    8) A trinagle    9) A diamond    10) an X
  // 0 or anything else draws no pattern. Every pattern is scaled using the radius (r), so it can grow and shrink with the planet and stay within the circle. the stripe patterns measure width height of each circle so stripes reach edge but do not poke out.
  // 'pushStyle/popStyle()' make sure the pattern's colour and line thickness do not effect anything drawn after
  // -----------------------------------------------------
  void planetPattern(float pX, float pY)
  {
    float r = diameter/2; //sets the radisu for patters to use
    pushStyle();
    noStroke();
    fill(patternColour);// fills the pattern design with the pattern colour
    
    switch(patternType)
    {
    case 1: // 3 horizontal lines
      float h = diameter/7;   // splits the height of planet into 7 bits 
      for( int i=0; i<3; i++) //draws the three stipes
      {
        float top= pY-r + h*(1+i*2);// this calculates the top edge for each stripe
        float dy= max(abs(top-pY),abs(top+h-pY));//finds the top and bottom height of the stripes edge and pickes the alrger edge size
        float w= 2*sqrt(max(0, r*r-dy*dy)); // finds cricel width at that particular distance, so stripe is withing circle
        rect(pX-w/2,top,w,h); // draws the stripe horizontally
      }
      break;
    
    case 2: // 3 vertical lines
      float v = diameter/7;
      for(int i =0;i<3;i++)
      {
      float left= pX-r+v*(1+i*2); // x val of the stripes left endge
      float dx= max(abs(left-pX),abs(left+v-pX)); // distance from centre to furthest edge
      float tall=2*sqrt(max(0, r*r - dx*dx)); // find circle height at thta distance, so it stays inside
      rect(left, pY-tall/2,v,tall); // dray stripe centered vertically
      }
      break;
      
    case 3: // dot at centre
    circle(pX,pY,r); // makes circle in centre
      break;
      
    case 4: // ring
    noFill();  // ring is outline so 
    stroke(patternColour); // set the outline colour
    strokeWeight(max(1,r*0.2)); // lines thickness scales with the radius of planet but not smller than one
    circle(pX, pY, r*1.3); //
      break;
      
    case 5: // pluss sign
      float t = r*0.35;                         // the thickness of each arm of the plus
      rect(pX - r*0.8, pY - t/2, r*1.6, t);     // the horizontal rectangle at centre
      rect(pX - t/2, pY - r*0.8, t, r*1.6);     // the vertical rectangle at centre
      // all are scaled to fit within the circle
      break;
      
    case 6: // four dots
      float dotDistance = r*0.4;  // the distance that the dots will sit from centre both/down/left/right
      float d = r*0.4;  // the diameter of each dot
      circle(pX-dotDistance, pY-dotDistance, d); // Top left dot
      circle(pX+dotDistance, pY-dotDistance, d); // top right dot
      circle(pX-dotDistance, pY+dotDistance, d); // Bottom left dot
      circle(pX+dotDistance, pY+dotDistance, d); // bottom right dot
      break;
      
    case 7: // 50% left
    arc(pX, pY, diameter, diameter, HALF_PI, HALF_PI+PI); // goes from centre to bottom, colockwist untill it reaches top 
      break;
      
    case 8: //triangle
    triangle(pX, pY - r*0.6,            // Sets the top point
             pX - r*0.55, pY + r*0.4,   // Sets bottom left point
             pX + r*0.55, pY + r*0.4);  // Sets bottom right point
             // all are scaled so they are within shape
      break;
      
    case 9: //diamond
    quad(pX, pY - r * 0.5,  // Top Left
         pX + r * 0.5, pY,  // Top Right
         pX , pY + r * 0.5, // Bottom Right
         pX - r * 0.5, pY); // Bottom Left
         // all are scaled to fit in the circle
      break;
      
    case 10: //X shape
      stroke(patternColour);
      strokeWeight(max(1, r*0.25));
      line(pX - r * 0.5, pY - r * 0.5, pX + r * 0.5, pY + r * 0.5); // Top left to Bottom right
      line(pX - r * 0.5, pY + r * 0.5, pX + r * 0.5, pY - r * 0.5); // Bottom left to Top Right
      //Scalled to fit it within the circle
      break;
    }
    popStyle(); // restores settings saved above
  }
  
  // -----------------------------------------------------
  // isHovered()
  // Measures distance frome mouses x and y coordinates to the planet's centre (planetX, planetY) and returns true if the distance is less equal to the radisu of the planet
  // if it is gretaer than radius it returns false. It uses the x and y position in display() saved in the current fram, so the check is always current. Then main's drawPlanetPage() calls thsi on each planet to decide which planet's info boc to come.
  // -----------------------------------------------------
  boolean isHovered()
  {
    return dist(mouseX, mouseY, planetX, planetY)<= diameter/2; //finds the distance of mosue for planets cnetre and checks if ti si withing the palents radius
  }
}