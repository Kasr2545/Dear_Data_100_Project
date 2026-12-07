//====================================================
// 1. GLOBAL VARIABLES
// Everything variables that needs to be initialised
//====================================================

// ------------ Data ------------
Table table; // This is where all my data in CSV file is stored

// ------------ Stting up Star Background ------------
int farStarCount=1000;
float[] farStarX = new float[farStarCount]; // store random numbers to be used as x-axis Values.
float[] farStarY = new float[farStarCount]; // store random numbers to be used as y-axis Values.

// ------------ Star Counts (how many types of initiators their are in first column) ------------
int FriCount;
int LecCount;
int TutCount;
int MeCount;
int FamCount;
int CWCount;
int LSCount;
int Total_Count; // The total count of the number of initiators in column one

// ------------ Star Percentages (decimal value from 0-1, take Star Counts to finde the percentage of each frequency) ------------
float FriPct;
float LecPct;
float TutPct;
float MePct;
float FamPct;
float CWPct;
float LSPct;

// ------------ Star Objects ( Declares their is a type of Stars object whci is an instance of the class Stars) ------------
Stars FriStar;
Stars LecStar;
Stars TutStar;
Stars MeStar;
Stars FamStar;
Stars CWStar;
Stars LSStar;

// ------------ Planets Count (Count for the number of planets for the star that was clicked) ------------

int Planets_Total_Count; // How many rows within column one belonging to the clicked stars



// ------------ Array stores objects called Palents in an array called planetList ------------
ArrayList <Planets> planetList = new ArrayList<Planets>();

// ------------ Screen State (used to switch screens) ------------
boolean screenView=false;   // which screen i am on, false= StarPage, true=planet detail
Stars hoveredStar=null;     // the star the mouse is hovering on
Stars selectedStar=null;    // the star that was clicked on
Stars newPageStar=null;     // copy of the clicked star is drawn in the midle of the planet page
String selectedStarName=""; // name of star clicked on, shown on planet page
String StarName;            // name of star the the mouse is hovering on
float StarPct;              // stores a temporary copy of star percentage of the star hovered on
boolean paused = false;     // This is so the planets speed can be paused// by default it is not paused

// ------------ Button positions and sizes ------------
float buttonXPos=10, buttonYPos=10;     // Back button start position
float Xwidth=135, Yheight=50;           // Back button size
float pauseXPos = 10, pauseYPos=70;     // Pause/Play button start position
float pauseWidth = 135, pauseHeight=50; // Pause/Play button size

//====================================================
// 2. PROGRAM FLOW
//====================================================

// ---------------------------------------------------
// Runs once at start up
// 1. Loads the csv table and stores it into 'table'.
// 2. Creates 1500x900 window with black background
// 3. Gives each of the 1000 white background starst a random x and y position stored in farStarX/Y
// 4. Calls calculateStarPercentages() so the percentage value fo stars is calculated
// 5. creates 7 star objects passing stars percentage value, x and y coordiantes, and its initiator code used to link planets
// ---------------------------------------------------
void setup()
{
  table = loadTable("Dear Data Project.csv", "header"); // this is the data being loaded into a varibale called table
  if (table != null) {
    println("CSV loaded successfully!");
    println("Number of rows: " + table.getRowCount());
    println("Number of columns: " + table.getColumnCount());
  } else {
    println("Failed to load CSV!");
  }

  size(1500, 900); // sets screen size
  noStroke(); // removes all outlines
  background(0); //makes background black for 'SPACE'

  for (int i =0; i< farStarCount; i++) // goes from 0-999
  {
    farStarX[i]=random(width); //generates random Y position for farStarX[i]
    farStarY[i]=random(height); //generates random Y position for farStarY[i]
  }

  calculateStarPercentages();// This method is called so it can perform the calculations

  // This calls the constructor method for Star and stored it in a Star object.
  MeStar  = new Stars(MePct, 250, 400, "Me");
  FamStar = new Stars(FamPct, 650, 400, "Fam");
  FriStar = new Stars(FriPct, 850, 400, "Fri");
  LecStar = new Stars(LecPct, 1000, 400, "Lec");
  TutStar = new Stars(TutPct, 1160, 400, "Tut");
  CWStar  = new Stars(CWPct, 1300, 400, "CW");
  LSStar  = new Stars(LSPct, 1400, 400, "LS");
}

// ---------------------------------------------------
// Runs 60 times every second and redraws whole screen
// 1. Wipes screen to balck and redraws the 1000 whit background stars
// 2. Sets hoveredStar to null so star only counts as hovered if mouse is on star in the current frame
// 3. If screenView is true then it calls drawPlanetPage() to switch screen, if not then the it calls displayHoverStar to display main page
// ---------------------------------------------------
void draw()
{
  background(0);
  for (int i=0; i<farStarCount; i++) //goes through every farStarCount value
  {
    fill(255); //makes star white
    ellipse(farStarX[i], farStarY[i], 1.5, 1.5); // creates the star using the random x and y values, with a size of 0.1 hight and width
  }
  hoveredStar=null; //Sets it so that hoveredStar is null but can be changed
  if (screenView)
  {
    drawPlanetPage();
  } 
  else
  {
    displayHoverStar();
  }
}

//====================================================
// 3. INPUT
//====================================================
// ---------------------------------------------------
// Runs once each time the left mouse button is pressed, does different things based on what screen the windo is displaying
//   STAR PAGE
//       - stores selected star and its name
//       - switches the screenView to true so planet page can be displayed
//       - creates copy of star is stored in 'newPageStar' and draws it on centre of page
//       - calls calculatePlanetPercentages(selectedStar.tableCode) 
//       - calls buidlPlanets() to create all planets
//   PLANET PAGE ( back button )
//       - return back to star page, clears selected star and new page star
//       - un-pauses, so the next star clicked on, the planets are not frozen
//   PLANET PAGE
//       - switches between tru and false to pause or unpause the screen
// Each button has a check to see if mouses x and y coordiantes are within the top, bottom, left and right of the box
// ---------------------------------------------------

// this method will check to see if the star has been clicked on
void mousePressed()
{
  if (mouseButton==LEFT && screenView==false && hoveredStar!=null)
  {
    selectedStar=hoveredStar; // This makes it so the stored star s, is the selected Star
    selectedStarName=StarName;// sotres star name
    screenView=true; // Makes screenView true so the drawPlaentPage can be called if if staement
    newPageStar= new Stars(selectedStar.decimal, width/2, height/2, selectedStar.tableCode); // using the constructor method We can create the star for the new page
    calculatePlanetPercentages(selectedStar.tableCode);// this calls the percentages for plaents to be clicked
    buildPlanets(selectedStar.tableCode, newPageStar.StarDiameter);// Passes the stars tabel code and its star diamter
  } else if (mouseButton==LEFT && screenView==true && mouseX>=buttonXPos && mouseX<=buttonXPos+Xwidth && mouseY>=buttonYPos && mouseY<=buttonYPos+Yheight)//Checks to see if mouse x is within the back button
  {
    screenView=false; // this makes it so it switches back to displayHoverStar
    selectedStar= null; // sets it to nothign
    newPageStar = null; // sets it to nothing
    selectedStarName=""; // makes it empty
    planetList.clear();
    paused = false; // So when a star is opened  the planets are not frozen,
  } else if (mouseButton==LEFT && screenView==true && mouseX>=pauseXPos && mouseX<=pauseXPos+Xwidth && mouseY>=pauseYPos && mouseY<=pauseYPos+pauseHeight)//Checks to see if mouse x is within the back button
  {
    paused=!paused;  // flips between true and false each click
  }
}

//====================================================
// 4. Data calculations
// CSV file has two rows of data at top ( a title row, then a row of the column names, so loop starts on one by purpose)
//====================================================

// ---------------------------------------------------
// calculateStarPercentages()
// Works out how big each star should be, loops through each row looking at column 0 and increaces the initiators count.
// Also collects the total number of initiators to calculate the pct value for each initiator from a value of 0-1. These 
// decimal values are passed into stars constructor method and also prints each count and pct value in console as a check.
// ---------------------------------------------------
void calculateStarPercentages()
{
  //looks through each row
  for (int i = 1; i < table.getRowCount(); i++)
  {
    TableRow row = table.getRow(i); //this retrieves the data from the whole row
    //println(row.getString(0)) // this prints the data we want from that row

    String initiator = row.getString(0); //this will store the data from the column row into initator for each loop

    // this if loop, compares to see what data appears and adds it to its corresponding count value and adds to total
    if (initiator.equals("Fri"))
    {
      FriCount++;
      Total_Count++;
    } else if (initiator.equals("Lec"))
    {
      LecCount++;
      Total_Count++;
    } else if (initiator.equals("Tut"))
    {
      TutCount++;
      Total_Count++;
    } else if (initiator.equals("Me"))
    {
      MeCount++;
      Total_Count++;
    } else if (initiator.equals("Fam"))
    {
      FamCount++;
      Total_Count++;
    } else if (initiator.equals("CW"))
    {
      CWCount++;
      Total_Count++;
    } else if (initiator.equals("LS"))
    {
      LSCount++;
      Total_Count++;
    }
  }
  // This prints the amount of each data point
  println("Friends: " + FriCount);
  println("Lecturers: " + LecCount);
  println("Tutorials: " + TutCount);
  println("Me: " + MeCount);
  println("Family: " + FamCount);
  println("Co-workers: " + CWCount);
  println("Lunch Staff: " + LSCount);
  println("Total Data Items: " + Total_Count);

  // Calculates the percentage value in decimal format between 0-1
  FriPct = (float) FriCount / Total_Count;
  LecPct = (float) LecCount / Total_Count;
  TutPct = (float) TutCount / Total_Count;
  MePct = (float) MeCount/ Total_Count;
  FamPct = (float) FamCount / Total_Count;
  CWPct = (float) CWCount / Total_Count;
  LSPct = (float) LSCount / Total_Count;

  // Prints the full percentage value
  println("Friends: " + FriPct*100 + "%");
  println("Lecturers: " + LecPct*100 + "%");
  println("Tutorials: " + TutPct*100 + "%");
  println("Me: " + MePct*100 + "%");
  println("Family: " + FamPct*100 + "%");
  println("Co-workers: " + CWPct*100 + "%");
  println("Lunch Staff: " + LSPct*100 + "%");
}

// ---------------------------------------------------
// calculatePlanetPercentages(String selectedInitiator)
// Called when a star is clicked. Resets Planets_Total_Count to 0 so the previous star's count doesn't carry over, then adds 1 for every row whose initiator matches
// the clicked star. buildPlanets() uses it for each planet's "percentage of star".
// ---------------------------------------------------
void calculatePlanetPercentages(String selectedInitiator)
{
  // to prevent prevoius star counts carrying over
  Planets_Total_Count = 0;
  // for loop to retrieve the data
  for (int i=1; i < table.getRowCount(); i++)
  {
    TableRow row = table.getRow(i); // this access all the rows in data file
    String initiator = row.getString(0); // stores all data for column 1
    //checks to see if the data in second column belongs to the rigth star
    if (initiator.equals(selectedInitiator))
    {
      Planets_Total_Count++; // increaces the count for planet if the the the initiator belongs to the star
    }
  }
}

// ---------------------------------------------------
// buildPlanets(String starCode, float diameter)
// Creates every planet for the clicked star. Takes in the star code from the CSV file (e.g. "Me") and the diameter of the star drawn in the centre.
// 1. Creates a tally by looping through the data. For each row that matches the star code, it joins columns 1-4 (location, reason, people, method) into one key such as "H|GCC|Fam|V". The IntDict counts how many times each key occurs. Rows that have an identical key become ONE planet.
// 2. Sorts the keys to create an orbit order and spaces the planets between the inner and outer radius. The inner radius is just outside the edge of the star, the outer radius is 420px, and the maximum gap between orbits is 40px.
// 3. For each key it splits the text back into its 4 parts, then works out the orbit distance, size, start angle, colour, pattern colour, pattern, speed, count, "percentage of star" and "percentage of all" (see the lines inside the loop below).
// 4. Each planet is made with the constructor 'new Planets(14 arguments)' and added to planetList.
// ---------------------------------------------------
void buildPlanets(String starCode, float diameter)
{
  planetList.clear();// so planets from previous clicks which are stored are removed
  IntDict tally= new IntDict();
  for (int i =1; i<table.getRowCount(); i++)
  {
    TableRow row =table.getRow(i); // referneces the table row
    if (row.getString(0).equals(starCode))
    {
      String key = row.getString(1).trim() + "|" + row.getString(2).trim() + "|" +row.getString(3).trim() + "|" + row.getString(4).trim();
      tally.increment(key);
    }
  }

  tally.sortKeys();
  String[] keys = tally.keyArray();
  float innerRadius= diameter/2  + 40;
  float outerRadius=420;
  float spacing=(outerRadius-innerRadius)/max(1, keys.length-1);
  spacing=min(spacing,40);
    
  for (int i=0; i<keys.length; i++)
  {
    String key=keys[i];                                  // Takes keys[i] and stores it in as a string into key
    String[] parts= split(key, '|');                     // Splits the 'key' into parts
    float orbitalDistance=innerRadius+i*spacing;         // Calculates the distance of pleant form star
    float planetSize = 12 + sqrt(tally.get(key))*4;      // Calculates planet size, larger the tally the larger the planet will be
    float startAngle = random(TWO_PI);                   // Generates random number between 0-2 pi to place planet on at starting point
    color planetColour = reasonColour(parts[1]);         // Calls the reasonColour(0 method and passes 'parts[1]) as argument to decide the colour fo the palent
    color patternColour = oppositeColour(planetColour);  // This colour is found by taking colour from plaentcolour and finding its opposeit by oppositeClour(planetColour) method
    int pattern = planetPatternType(parts[2]);           // Uses people column in planetPatternType(parts[2]) method to return a number from 1-10 to decide the pattern
    float speed = planetSpeed(parts[3]);                 // uses the method column to decide the speed using planetSpeed(parts[3])
    int count =tally.get(key);                           // Stores the tally for this key into count
    float pct= (float)count/Planets_Total_Count;         // Calculates how many times this key appears within this star, 'percentage of star'
    float globalPct= (float) count/Total_Count;          // Calculates how many times this key appears within the whole dataset 'percentage of all'
    planetList.add(new Planets(orbitalDistance, planetSize, startAngle, speed, planetColour, patternColour, pattern, parts[0], parts[1], parts[2], parts[3],count, pct, globalPct));
  }
}

//====================================================
// 5. STAR PAGE
// This is the first screen: Contains all 7 stars, with info box for the one the mouse is hovering over which is handled by displayHoverStar. The clicking on star is handled by mousePressed().
//====================================================
// ---------------------------------------------------
// displayHoverStar()
// Draws all stars onto the page. Every fram it does 2 things:
//   1. Calls the 'display()' method on all 7 star objects. This draws the star and its glow effect using the size of the star as well as tis clour and position
//   2. Calls checkHoverOnStar for each star, passing the star object, readable name and its percentage so the mouse can be checked if it hovers on the star
// The stars are drawn first so the hover info box is drawn on top
// ---------------------------------------------------
void displayHoverStar()
{
  // calls the display() method for each Star object
  // each object executes the same method using its own instance variables
  // such as its percentage and x/y coordinates.
  FriStar.display();
  LecStar.display();
  TutStar.display();
  MeStar.display();
  FamStar.display();
  CWStar.display();
  LSStar.display();

  // Checks whether the mouse is hovering over each Star object
  // Passes the Star object, its name and its percentage value
  // into the checkHoverOnStar() method.
  checkHoverOnStar(FriStar, "Friends", FriPct);
  checkHoverOnStar(LecStar, "Lecturers", LecPct);
  checkHoverOnStar(TutStar, "Tutorials", TutPct);
  checkHoverOnStar(MeStar, "Me", MePct);
  checkHoverOnStar(FamStar, "Family", FamPct);
  checkHoverOnStar(CWStar, "Co-workers", CWPct);
  checkHoverOnStar(LSStar, "Lunch Staff", LSPct);
}

// ---------------------------------------------------
// checkHoverOnStarStars s, String name, float pct()
// Chekcs if mouse is currently over star 's' in the frame. It measures distance from the mouse to stars centre and compares it to the star radius, whic is never smaller than 3px so smaller stars can be hovered on
// If mouse is inside the star:
//    - It saves the name of the star and its percentage in StrName/StarPct
//    - Draws the star info box using the method 'StarInfoBlock'
//    - Stores the star object 's' into 'hoveredStar' which is then used by 'mosurePressed()' to see which mosue has been clicked on
// If the mosue is not within the star nothign happens. 'draw()' just resets hoveredStar to null at the start of every frame
// ---------------------------------------------------
void checkHoverOnStar(Stars s, String name, float pct)
{
  float mx=mouseX; // Stores mouse x poistion
  float my=mouseY; // Stores mouse y position
  float x, y; // Stores the Star objects coordinates
  x= s.x; // Storing the x position of star s
  y= s.y; // Storing the y position of star s
  float d = dist(x, y, mx, my); // this calculates the distance between the Stars midpoint and mouse x,y
  float radius = max(s.StarDiameter/2, 3); // stores the star's radius, also makes it so the the Hover radius is never smaller than 3px wide
  if (d<=radius)
  {
    StarName = name;
    StarPct= pct;
    //passes on start s, the name of that star and the percentage value of that star.
    StarInfoBlock(s, StarName, StarPct);// Calling the Star infro block, so it shwos the correct info for each star when hovered on
    hoveredStar=s;// this makes it so s is stored in a global variable so it can be use dby othe rmehtods
  }
}

// ---------------------------------------------------
// StarinfoBlock(Stras s, String name, float pct)
// Draws a green info box at top right of the star page for the being hovered on. Draws a green outlined rectangle  with three lines of text in green
// This included: Stars name, its percentage value to 2 d.p and x/y coordiantes. It is wrapped in pushStyle()/popStyle() so other text settings do not change
// ---------------------------------------------------
void StarInfoBlock(Stars s, String name, float pct)
{
  float x, y; // store stars s x and y pos
  x=s.x; //Stores suns x pos
  y=s.y; // stoes suns y pos
  StarName= name; // stores name of star
  StarPct = pct;
  pushStyle();                                                 // this doen so the white stars in background do not have gree onlines only the box
  // draws rectange with green outline//
  noFill();                                                    //makes mbackground transparent
  stroke(0, 255, 0);                                           //Makes outlien green
  strokeWeight(4);                                             // creates outlien thinkness
  rect(1130, 20, 350, 150);                                    // Makes the rectangle
  // 2. Draw centered text inside it//
  fill(0, 255, 0);                                             // MUST call fill() because noFill() turns text invisible!
  textSize(24);                                                // Sets text
  textAlign(LEFT);                                             // Anchor text from its center
  text("Star Name: " + StarName, 1140, 50);                    
  text("Percentage: " + nf(StarPct*100, 0, 2) +"%", 1140, 80); 
  text("Coordiantes: " + "("+x+","+y+")", 1140, 110);
  popStyle();
}

//====================================================
// 6. PLANET PAGE
// This is the second screen: When star is clicked on it then redraws it in the centre with plaents orbiting it. Also has 'BACK' and 'PLAY/PAUSE' buttons and info box for the hovered planet  
//====================================================

// ---------------------------------------------------
// drawPlanetPage()
// This draws the plaent every frame.
// 1. A dashed line foe each palent to see its orbit more clearly
// 2. The clicked star then appears on the middle of the screen
// 3. Every planet is drawn at its current position. If the sketc is not paused then the 'ipdate()' method is called on the Planets object p to increase the angle, so the planet can orbit the sun
// 4. A box of the same colour as the star appears at top centre with the stars name in the same colour.
// 5. The back button top left.
// 6. 'PAUSE/PLAY' button underneath back button. Text changed based on if it is paused or not
// 7. The loop at end loops through planetList to findthe first planet the mouse is hovering over and draws its info box using 'PlanetInfoBlock(p)'. Done last so the box sits on top and 'break' stops loop as soon it has been found so overlapping planets don't draw 2 boxes
// Each box and button is wrapped in pushStyle()/popStyle()' so its colour and text settings do not affect other texts and colour settings
// ---------------------------------------------------
void drawPlanetPage()
{
  for(int i = 0; i< planetList.size();i++)
  {
   Planets p=planetList.get(i);
   drawOrbitLine(newPageStar.x,newPageStar.y, p.orbital_distance);
  }
  newPageStar.display();//this displayes the star

  // goes through the whoel lanetList array
  for (int i =0; i<planetList.size(); i++)
  {
    Planets p = planetList.get(i);   //Declares var that can refer to Planet object
    p.display(newPageStar.x, newPageStar.y);// passes in the stars x and y coordiantes
    if (!paused)
    {
      p.update();
    }
  }
  // displayes the name of the star
  pushStyle();
  // Box
  noFill();
  stroke(selectedStar.col);
  strokeWeight(4);
  rect(650, 15, 200, 60);

  // star name
  fill(selectedStar.col);
  textSize(40);
  textAlign(CENTER);
  text(selectedStarName, width/2, 60);
  popStyle();
  
  // creates the back button
  pushStyle();//Thsi allows us to create new style that effects everythign withing push and pop style
  //this makes the box
  noFill();
  stroke(0, 255, 0);
  strokeWeight(2);
  rect(buttonXPos, buttonYPos, Xwidth, Yheight);

  //thsi out puts text
  fill(0, 255, 0);            // MUST call fill() because noFill() turns text invisible!
  textSize(50);               // Sets text size
  textAlign(LEFT);  // Anchor text from left side
  text("BACK", 20, 50); // Centres from x=20 and y=50
  popStyle();
  
  // This creates the pause/play button
  pushStyle();//Thsi allows us to create new style that effects everythign withing push and pop style
  //this makes the box
  noFill();
  stroke(0, 255, 0);
  strokeWeight(2);
  rect(pauseXPos, pauseYPos, pauseWidth, pauseHeight);

  //thsi out puts text
  fill(0, 255, 0);            // MUST call fill() because noFill() turns text invisible!
  textSize(50);               // Sets text size
  textAlign(LEFT);  // Anchor text from left side
  text(paused ? "PLAY" : "PAUSE",10,110);
  popStyle();
  
  for(int i = 0; i< planetList.size(); i++)
  {
     Planets p=planetList.get(i);
     if (p.isHovered())
     {
       PlanetsInfoBlock(p);
       break;
     }
  }
}

// ---------------------------------------------------
// drawOrbitLine(float PlanetCentreX, float PlanetCentreY, float radius)
// Draws a dashed circle for around central star using 'PlaentCentreX/PlaentCentreY' usinf the radius to find the distance at which it shoudl be drawns at.
// The circle is split into dashed at equal steps and each arc is drawn at a distance of half a step. The number of dashes is the 'radius/d' with the lowest value being 20. This si so if the orbit is larger i has more dashed in that orbit.
// the line is white with low opacity so it stays faint and behinde th epalents. 
// ---------------------------------------------------
void drawOrbitLine(float PlanetCentreX, float PlanetCentreY, float radius)
{
  pushStyle(); //keeps the style from affecting anything else
  noFill();
  stroke(255,40); // white low transparency
  strokeWeight(1);
  
  int dashes=max(20, int(radius/3)); // makes it so larger orbits have more dashes
  float step = TWO_PI / dashes; // angle needed for each dash line
  
  for (int i =0; i<dashes; i++)
  {
   float a = i*step;
   arc(PlanetCentreX, PlanetCentreY, radius*2, radius*2, a, a+step*0.5);//
  }
  popStyle();
}

// ---------------------------------------------------
// PlanetsInfoBlock(Planets p)
// Draws green info box at top right corner fot the Planet 'p'. Draws a green outlined rectanglw whith greent text
// The text states: location, reason, people and method each (CSV code is truned into a readable word by the lookupsin section 7 below).
// Count stores how many rows that have the exact same cimbonation that appear in this star. Also two percentage counts, one for the number of times that combination apears within that star and one for how many times that combination apears in the wholde dataset
// Are in 'pushStyle()/popStyle()' So their settings are onyl for the info box and text
// ---------------------------------------------------

void PlanetsInfoBlock(Planets p)
{
   pushStyle();
   // this makes the box for all the info to go into
   noFill();
   stroke(0,255,0);
   strokeWeight(4);
   rect(1130, 20 , 350, 240);
   popStyle();
   
   // this displayes all the text for each plaent
   pushStyle();
   fill(0,255,0);
   text("Location: " + locationName(p.location), 1140,50 );
   text("Reason: " + reasonName(p.reason), 1140,80);
   text("People: " + peopleName(p.people), 1140, 110);
   text("Method: " + methodName(p.method), 1140, 140);
   text("Count: " + p.count, 1140,170);
   text("Percentage of Star: " + nf(p.localPct*100, 0,2) + "%", 1140, 200);
   text("Percentage of all: " + nf(p.globalPct*100, 0,2) + "%", 1140, 230);
   popStyle();
}

//====================================================
// 7.LOOKUPS
// They are mthods that take a code from the CSV and return a readble word for people to udnerstand
//====================================================

// ------------ Planet Look/Design ------------

// ---------------------------------------------------
// reasonColour(String reason)
// Takes the reason code from CSV (GCC, HE, H, L, GN, B, T, R, ESOC, M, Q, F, W), then returns the colour the palent will be filled with
// If the code="GCC", it sets planetColour to green and then planetColour is returned to 'buidlPlanet()'. If code is not rcognise turns whit so it is easy to spot
// ---------------------------------------------------

color reasonColour(String reason)
{
  color planetColour=color(255);
  {
    if (reason.equals("GCC"))
    {
      planetColour=color(60, 200, 90); //green
    } 
    else if (reason.equals("HE"))
    {
      planetColour=color(255, 140, 0); //orange
    } 
    else if (reason.equals("H"))
    {
      planetColour=color(230, 60, 60); //red
    } 
    else if (reason.equals("L"))
    {
      planetColour=color(70, 130, 255);//blue
    } 
    else if (reason.equals("GN"))
    {
      planetColour=color(170, 90, 230);//purple
    } 
    else if (reason.equals("B"))
    {
      planetColour=color(255, 220, 60);//yellow
    } 
    else if (reason.equals("T"))
    {
      planetColour=color(0, 200, 200);//teal
    } 
    else if (reason.equals("R"))
    {
      planetColour=color(255, 60, 160);//hot pink
    } 
    else if (reason.equals("ESOC"))
    {
      planetColour=color(140, 200, 40);//lime
    } 
    else if (reason.equals("M"))
    {
      planetColour=color(150, 100, 50);//brown
    } 
    else if (reason.equals("Q"))
    {
      planetColour=color(255, 170, 120);//peach
    } 
    else if (reason.equals("F"))
    {
      planetColour=color(90, 60, 200); //indigo
    } 
    else if (reason.equals("W"))
    {
      planetColour=color(220, 120, 160); // rose
    }
  } return planetColour;
}


// ---------------------------------------------------
// oppositeColour(color c)
// This takes in the colour and returns its constrastign colour which is used for the pattern drawn on top of the planet
// It splists 'c', into its RGB values storing them in their own variabels. Then it finds the max and min value between the three RGB values. Finds the sum of the max and min value. Then it subtracts the Each of the RGB values from the sum to get new RGB values.
// This keeps the colour a similar brightness as the planetColour
// ---------------------------------------------------
color oppositeColour(color c)
{
 float colourR=red(c);
 float colourG=green(c);
 float colourB=blue(c);
 float highestVal=max(colourR, colourG, colourB);
 float lowestVal=min(colourR, colourG, colourB);
 float sum=highestVal+lowestVal;
 float newColourR=sum-colourR;
 float newColourG=sum-colourG;
 float newColourB=sum-colourB;
 color newColour=color(newColourR, newColourG, newColourB);
 return newColour;
}

// ---------------------------------------------------
// planetPatternType(String people)
// Takes the people code code from CSV file and returns a number from 0-10. This states what pattern to draw on the planet (0= no pattern, if code is not recognised)
// The palnet class reads this number in planetPattern() to shoose the corresponding case and then print that patter onto the planet
// ---------------------------------------------------
// tunrs th epoepl column into a pattern number (0 means no pattern
int planetPatternType(String people)
{
  int type = 0;
  if (people.equals("Fam"))
  {
    type = 1;
  } else if (people.equals("Fri"))
  {
    type = 2;
  } else if (people.equals("Lec"))
  {
    type = 3;
  } else if (people.equals("Tut"))
  {
    type = 4;
  } else if (people.equals("CW"))
  {
    type = 5;
  } else if (people.equals("LS"))
  {
    type = 6;
  } else if (people.equals("S"))
  {
    type = 7;
  } else if (people.equals("M"))
  {
    type = 8;
  } else if (people.equals("DI"))
  {
    type = 9;
  } else if (people.equals("ESOC"))
  {
    type = 10;
  }
  return type;
}

// ---------------------------------------------------
// planetSpeed(String method)
// Takes code from method in CSV and returns how much the planets angle shoudl increase each frame. 
// V (verbal) = 0.01 Fastest, C (call) = 0.005, T (text) = 0.0025 slowest, speed=0 by default for any code not recognised
// ---------------------------------------------------

float planetSpeed(String method)
{
  float speed= 0.0;
  if (method.equals("V"))
  {
    speed=0.01; // fastest method of interaction
  }
  else if(method.equals("C"))
  {
     speed=0.005; 
  }
  else if (method.equals("T"))
  {
     speed=0.0025; 
  }
  return speed;
}

// ------------ Readble Names For the planet info box ------------

// ---------------------------------------------------
// locationName(String code)
// Takes location code from CSV (U, H, W, S, I) and returns the full word to be shown in info box
// ---------------------------------------------------
String locationName(String code)
{
 if (code.equals("U")) return "University"; 
 else if (code.equals("H")) return "Home";
 else if (code.equals("W")) return "Work";
 else if (code.equals("S")) return "Stratford";
 else if (code.equals("I")) return "Ilford";
 return code;
}
  
// ---------------------------------------------------
// reasonName(String code)
// Takes in reason code from CSV (GCC, HE, H, L, GN, B, T, R, ESOC, M, Q, F, W) and returns the full word to be shown in info box
// ---------------------------------------------------
String reasonName(String code)
{ 
 if(code.equals("GCC")) return "General Chit Chat";
 else if (code.equals("HE")) return "Help";
 else if (code.equals("H")) return "Hello";
 else if (code.equals("L")) return "Lecture";
 else if (code.equals("GN")) return "Good-Night";
 else if (code.equals("B")) return "Bye";
 else if (code.equals("T")) return "Tutorial";
 else if (code.equals("R")) return "Reminder";
 else if (code.equals("ESOC")) return "ESports Sociecety";
 else if (code.equals("M")) return "Movies";
 else if (code.equals("Q")) return "Question";
 else if (code.equals("F")) return "Food";
 else if (code.equals("W")) return "Work";   
 return code; 
}

// ---------------------------------------------------
// peopleName(String code)
// Takes people code from CSV (Fam, Fri, Lec, Tut, CW, LS, S, M, DI, ESOC) and returns the full word to be shown in info box
// ---------------------------------------------------
String peopleName(String code)
{
 if (code.equals("Fam")) return "Family";
 else if (code.equals("Fri")) return "Friend";
 else if (code.equals("Lec")) return "Lecturer";
 else if (code.equals("Tut")) return "Tutorial Lecturer";
 else if (code.equals("CW")) return "Co-Worker";
 else if (code.equals("LS")) return "Lunch Staff";
 else if (code.equals("S")) return "Students";
 else if (code.equals("M")) return "Me";
 else if (code.equals("DI")) return "Driving Instructor";
 else if (code.equals("ESOC")) return "ESports Society";
 return code;
}

// ---------------------------------------------------
// methodName(String code)
// Takes method code from CSV (V, C, T) and returns the full word to be shown in info box
// ---------------------------------------------------
String methodName(String code)
{
 if (code.equals("V")) return "Verbal";
 else if (code.equals("C")) return "Call";
 else if (code.equals("T")) return "Text";
 return code;
}