class Planets{
    float orbital_distance; // gap between planets centre and stars centre
    float angle; //where the planet is on its orbital circle
    float speed; // how much the angle grows each frame to mak eplanet move
    float diameter; // the width of the planet
    color col; // the planets colour
    color patternColour; // the colour of the pattern on the planet
    int patternType; // the type of pattern on the planet, 0=none, 1=stripes, 2=spots

    // the following variables are used to store the data for each planet
    String location; // stores planets location value
    String reason;
    String people;
    String method;
    int count;  // will act as a count
    float localPct; // this will store the  pct the number of tiems the planets have the same data for the chosen star, if you have 2 rows the exact same tht get shown as one planet
    float globalPct;
    float planetX, planetY;// planets x an y locations

    //this is the constructor method for Planets
    //takes in 6 parameters
    Planets(float orbital_distance, float diameter,float angle, float speed, color col, color patternColour, int patternType, String location, String reason, String people, String method, int count, float localPct, float globalPct)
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

    // this updtaes the angle for the planet using its speed so planet can move
    void update()
    {
        angle=angle+speed; 
    }

    // it will take in parameters of the suns x and y pos to determine the planets position from sun
    void display(float centreX, float centreY)
    {
    planetX=centreX+orbital_distance*cos(angle);// planetX changes as angle updates changing overval of cos(angle)
    planetY=centreY+orbital_distance*sin(angle);// planetY changes as angle updates changing overval of sin(angle)
    noStroke();//removes any outline
    fill(col);//sets the planet base colour
    circle(planetX, planetY, diameter);// planet is renderd
    planetPattern(planetX, planetY);// calls the pattern method to draw the pattern on the planet
    }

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
    // returns these values if the mouse is hovered within this area
    boolean isHovered()
    {
      return dist(mouseX, mouseY, planetX, planetY)<= diameter/2; //finds the distance of mosue for planets cnetre and checks if ti si withing the palents radius
    }
}
