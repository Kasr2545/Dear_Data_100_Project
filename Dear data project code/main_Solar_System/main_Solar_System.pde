//This is where the values in table is stored
Table table;

// creates variables for white stars in the back ground
int farStarCount=1000;
float[] farStarX = new float[farStarCount]; // store random numbers to be used as x-axis Values.
float[] farStarY = new float[farStarCount]; // store random numbers to be used as y-axis Values.

// these are all count variables for the different stars
int FriCount;
int LecCount;
int TutCount;
int MeCount;
int FamCount;
int CWCount;
int LSCount;
int Total_Count;

//this is where the percentage value is stored
float FriPct;
float LecPct;
float TutPct;
float MePct;
float FamPct;
float CWPct;
float LSPct;

// This declares that thier is a object 'XXXStar', and it is an object instance of the class Star.
Stars FriStar;
Stars LecStar;
Stars TutStar;
Stars MeStar;
Stars FamStar;
Stars CWStar;
Stars LSStar;

// these are variables for the different planets
int UCount;
int HCount;
int SCount;
int ICount;
int WCount;
int Planets_Total_Count;

//this is where the percentage value is stored
float UPct;
float HPct;
float SPct;
float IPct;
float WPct;

// This arrya stores objects called Planets in an array called planetList
ArrayList <Planets> planetList = new ArrayList<Planets>();



void setup()
{
  // this is the data being loaded into a varibale called table
  table = loadTable("Dear Data Project.csv", "header");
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

  calculateStarPercentages(); //calls on the method to calculate the percentage values for each data point

  // This calls the constructor method for Star and stored it in a Star object.
  MeStar  = new Stars(MePct, 250, 400, "Me");
  FamStar = new Stars(FamPct, 650, 400, "Fam");
  FriStar = new Stars(FriPct, 850, 400, "Fri");
  LecStar = new Stars(LecPct, 1000, 400, "Lec");
  TutStar = new Stars(TutPct, 1160, 400, "Tut");
  CWStar  = new Stars(CWPct, 1300, 400, "CW");
  LSStar  = new Stars(LSPct, 1400, 400, "LS");
}



//These variables are used to switch between screens
boolean screenView=false;// this variable holds the value of which screen i am on, false= StarPage, true=planet detail
Stars hoveredStar=null; //the star the mouse is hovering on
Stars selectedStar=null; //stores the star that was clicked on

void draw()
{
  background(0); //Sets background to black
  for (int i=0; i<farStarCount; i++) //goes through every farStarCount value
  {
    fill(255); //makes star white
    ellipse(farStarX[i], farStarY[i], 1.5, 1.5); // creates the star using the random x and y values, with a size of 0.1 hight and width
  }

  hoveredStar=null; // this resets the hoveredStar to null so it can be updated each frame
  if (screenView)
  {
   drawPlanetPage(); 
  }
  else
  {
    displayHoverStar();
  }
}



//This method is call methods for displating star on screen and check if the star is hoverd on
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




// this is a new object for stars which will be printed on the drawPlanet Page
Stars newPageStar=null; 


//Back button from drawPlanetPage to displayHoverStar
float buttonXPos=10, buttonYPos=10;//the position of the buttons
float Xwidth=135, Yheight=50;// stores the size of the button
String selectedStarName="";//thsi will store the name of star to be used on newPlanet Page

// This is so the planets speed can be paused
boolean paused = false; // by default it is not paused

// These variables are used to make th ebutton fot he pasue button
float pauseXPos = 10, pauseYPos=70; // the position of the pause button
float pauseWidth = 135, pauseHeight=50; // the size of the pause button


void drawPlanetPage()
{
    for (int i = 0; i < planetList.size(); i++)
  {
    Planets p = planetList.get(i);
    drawOrbitLine(newPageStar.x, newPageStar.y, p.orbital_distance);
  }
  newPageStar.display();//so the star can be displayed on the new page
  
  // goes through the whoel lanetList array
  for (int i =0; i<planetList.size(); i++)
  {
    Planets p = planetList.get(i);   //Declares var that can refer to Planet object
    p.display(newPageStar.x, newPageStar.y);// passes in the stars xa nd y coordiantes
    if (!paused) // cecks to see if the paused variable is false, if it is false then the planets will move
    {
      p.update(); // calls the update method for the planet to make it move
    }
  }

  pushStyle();//Thsi allows us to create new style that effects everythign withing push and pop style
  
    pushStyle();
  // Box
  noFill();
  stroke(selectedStar.col);
  strokeWeight(4);
  rect(650,15,200,60);
  
  // star name
  fill(selectedStar.col);
  textSize(40);
  textAlign(CENTER);
  text(selectedStarName, width/2, 60);
  
  popStyle();

  //this makes the box
  noFill();
  stroke(0,255,0);
  strokeWeight(2);
  rect(buttonXPos, buttonYPos, Xwidth, Yheight);
  
  //thsi out puts text
  fill(0, 255, 0);                                     // MUST call fill() because noFill() turns text invisible!
  textSize(50);                                        // Sets text size
  textAlign(LEFT);                                     // Anchor text from left side
  text("BACK",20,50);                                  // Centres from x=20 and y=50
  popStyle();

  // This creates the pause/play button
  pushStyle();                                        //This allows us to create new style that effects everythign withing push and pop style
  //this makes the box
  noFill();                                            // makes background transparent
  stroke(0, 255, 0);                                   // Makes outline green
  strokeWeight(2);                                     // Makes outline thickness 2px
  rect(pauseXPos, pauseYPos, pauseWidth, pauseHeight); // Draws the rectangle for the pause/play button

  //thsi out puts text
  fill(0, 255, 0);                        // MUST call fill() because noFill() turns text invisible!
  textSize(50);                           // Sets text size
  textAlign(LEFT);                        // Anchor text from left side
  text(paused ? "PLAY" : "PAUSE",10,110); // Displays the appropriate text based on the paused state
  popStyle(); //This restores the previous settings so the white stars in background do not have green onlines only the box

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


// this method will chekc to see if the star has been clicked on
void mousePressed()
{
  if(mouseButton==LEFT && screenView==false && hoveredStar!=null)
  {
    selectedStar=hoveredStar; // This makes it so the stored star s, is the selected Star
    selectedStarName=StarName;// sotres star name
    screenView=true; // Makes screenView true so the drawPlaentPage can be called if if staement
    newPageStar= new Stars(selectedStar.decimal, width/2, height/2,selectedStar.tableCode); // using the constructor method We can create the star for the new page
    calculatePlanetPercentages(selectedStar.tableCode);// this calls the percentages for plaents to be clicked
    //println(selectedStar.tableCode); // this si a test line to see if the correct table code is being printed
    buildPlanets(selectedStar.tableCode, newPageStar.StarDiameter);// Passes the stars tabel code and its star diamter
  }
  else if(mouseButton==LEFT && screenView==true && mouseX>=buttonXPos && mouseX<=buttonXPos+Xwidth && mouseY>=buttonYPos && mouseY<=buttonYPos+Yheight)//Checks to see if mouse x is within the back button
  {
    screenView=false; // this makes it so it switches back to displayHoverStar
    selectedStar= null; // sets it to nothign
    newPageStar = null; // sets it to nothing
    selectedStarName="";// sets it to nothing
    planetList.clear();// clears the planet list so it can be reloaded when a new star is clicked
    paused=false; // makes it so the pause button is reset to false when back button is clicked
  } else if(mouseButton==LEFT && screenView==true && mouseX>=pauseXPos && mouseX<=pauseXPos+pauseWidth && mouseY>=pauseYPos && mouseY<=pauseYPos+pauseHeight)
  {
    paused = !paused; // toggles the paused state
  }
}





//calculates the percentage value for the number of times a data point appears in the initiator column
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
    }
    else if (initiator.equals("Lec"))
    {
      LecCount++;
      Total_Count++;
    }
    else if (initiator.equals("Tut"))
    {
      TutCount++;
      Total_Count++;
    }
    else if (initiator.equals("Me"))
    {
      MeCount++;
      Total_Count++;
    }
    else if (initiator.equals("Fam"))
    {
      FamCount++;
      Total_Count++;
    }
    else if (initiator.equals("CW"))
    {
      CWCount++;
      Total_Count++;
    }
    else if (initiator.equals("LS"))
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
  FriPct = (float)FriCount / Total_Count;
  LecPct = (float)LecCount / Total_Count;
  TutPct = (float)TutCount / Total_Count;
  MePct = (float)MeCount / Total_Count;
  FamPct = (float)FamCount / Total_Count;
  CWPct = (float)CWCount / Total_Count;
  LSPct = (float)LSCount / Total_Count;
    
  // Prints the full percentage value
    println("Friends: " + FriPct*100 + "%");
    println("Lecturers: " + LecPct*100 + "%");
    println("Tutorials: " + TutPct*100 + "%");
    println("Me: " + MePct*100 + "%");
    println("Family: " + FamPct*100 + "%");
    println("Co-workers: " + CWPct*100 + "%");
    println("Lunch Staff: " + LSPct*100 + "%");
    
}

// this calculates percentages for planets
void calculatePlanetPercentages(String selectedInitiator)
{
  // to prevent prevoius star counts carrying over
  UCount = 0;
  HCount = 0;
  SCount = 0;
  ICount = 0;
  WCount = 0;
  Planets_Total_Count = 0;
  // for loop to retriev the data
  for (int i=1; i < table.getRowCount(); i++)
  {
    TableRow row = table.getRow(i); // this access all the rows in data file
    String initiator = row.getString(0); // stores all data for column 1
    String location = row.getString(1); // gets all data from
    //checks to see if the data in second column belongs to the rigth star
    if (initiator.equals(selectedInitiator))
    {
      Planets_Total_Count++; // increaces the count for planet if the the the initiator belongs to the star

      if (location.equals("U"))
      {
        UCount++;
      } else if (location.equals("H"))
      {
        HCount++;
      } else if (location.equals("W"))
      {
        WCount++;
      } else if (location.equals("S"))
      {
        SCount++;
      } else if (location.equals("I"))
      {
        ICount++;
      }
    }
  }
  // prints total count var for the planets based on star clicked
  println("University: " + UCount);
  println("Home: " + HCount);
  println("Work: " + WCount);
  println("Stratford: " + SCount);
  println("Ilford: " + ICount);
  println("Total data items: "+ Planets_Total_Count);

  // Calculates the percentage value in decimal format between 0-1
  UPct= (float)UCount/Planets_Total_Count;
  HPct= (float)HCount/Planets_Total_Count;
  WPct= (float)WCount/Planets_Total_Count;
  SPct= (float)SCount/Planets_Total_Count;
  IPct= (float)ICount/Planets_Total_Count;

  // Prints the full percentage value
  println("University: " + UPct*100 + "%");
  println("Home: " + HPct*100 + "%");
  println("Work: " + WPct*100 + "%");
  println("Stratford: " + SPct*100 + "%");
  println("Ilford: " + IPct*100 + "%");
}




String StarName; // Will store the name of the star the mouse is hovering on
float StarPct; // Will store the percentage value of the star

// method takes in three parameters, The star object which is passed into s
// StarName is passed into name
// StarPct is passed into pct
void checkHoverOnStar(Stars s, String name, float pct)
{
  float mx=mouseX; // Stores mouse x poistion
  float my=mouseY; // Stores mouse y position

  float x, y; // Stores the Star objects coordinates

  x= s.x; // Storing the x position of star s
  y= s.y; // Storing the y position of star s

  float d = dist(x, y, mx, my); // this calculates the distance between the Stars midpoint and mouse x,y

  float radius = max(s.StarDiameter/2,3); // stores the star's radius, also makes it so the the Hover radius is never smaller than 3px wide
  if (d<=radius)
  {
    StarName = name;
    StarPct= pct;
    //println("Star Name: "+name); // Checks to see if the corect star name is being printed
    //println(StarPct*100+"%"); // Checks to see if the corect star percentage is being printed
    StarInfoBlock(s,StarName, StarPct);// Calling the Star infro block, so it shwos the correct info for each star when hovered on
    hoveredStar=s;// this makes it so s is stored in a global variable so it can be use dby othe rmehtods

  }
}






void StarInfoBlock(Stars s, String name, float pct)
{
  float x,y; // store stars s x and y pos
  x=s.x; //Stores suns x pos
  y=s.y; // stoes suns y pos
  StarName= name; // stores name of star
  StarPct = pct;
  
  pushStyle();// this doen so the white stars in background do not have gree onlines only the box
  
  // draws rectange with green outline
  noFill();//makes mbackground transparent
  stroke(0,255,0);//Makes outlien green 
  strokeWeight(4);// creates outlien thinkness
  rect(1130,20,350,150); // Makes the rectangle
 
  
  // 2. Draw centered text inside it
  fill(0, 255, 0);            // MUST call fill() because noFill() turns text invisible!
  textSize(24);               // Sets text 
  textAlign(LEFT);  // Anchor text from its center
  text("Star Name: " + StarName, 1140, 50); // Center of the rect: (200, 200)
  text("Percentage: " + nf(StarPct*100,0,2) +"%", 1140, 80); // 
  text("Coordiantes: " + "("+x+","+y+")",1140, 110);
  
  popStyle();//this restores the previous settings so the white stars in background do not have green onlines only the box
}

// Takes in the identifier, and diameter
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
  //println("Planets for " + starCode + ": " + tally.size());
  //for (String key : tally.keys())
  //{
  //  println(key + "  x" + tally.get(key));
  //}
  tally.sortKeys();
  String[] keys = tally.keyArray();
  float innerRadius= diameter/2  + 40;
  float outerRadius=420;
  float spacing=(outerRadius-innerRadius)/max(1, keys.length-1);
  spacing=min(spacing,40);// for planet
    
    
  for (int i=0; i<keys.length; i++)
  {
    String key=keys[i];
    String[] parts= split(key, '|');
    float orbitalDistance=innerRadius+i*spacing;
    float planetSize = 12 + sqrt(tally.get(key))*4;
    float startAngle = random(TWO_PI);
    color planetColour = reasonColour(parts[1]);
    color patternColour = oppositeColour(planetColour);
    int pattern = planetPatternType(parts[2]);
    float speed = planetSpeed(parts[3]);
    int count = tally.get(key);
    float localPct = (float)count / Planets_Total_Count;
    float globalPct = (float)count / Total_Count;
    planetList.add(new Planets(orbitalDistance, planetSize, startAngle, speed, planetColour, patternColour, pattern, parts[0], parts[1], parts[2], parts[3], count, localPct, globalPct));
  }
}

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


// This all Deals with Pattersn that appear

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

// turns the people column into a pattern number (0 means no pattern, 1-10 means a pattern)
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

// Returns all codes for each category Are called in 
String locationName(String code)
{
 if (code.equals("U")) return "University"; 
 else if (code.equals("H")) return "Home";
 else if (code.equals("W")) return "Work";
 else if (code.equals("S")) return "Stratford";
 else if (code.equals("I")) return "Ilford";
 return code;
}
  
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
 else if (code.equals("ESOC")) return "ESports Society";
 else if (code.equals("M")) return "Movies";
 else if (code.equals("Q")) return "Question";
 else if (code.equals("F")) return "Food";
 else if (code.equals("W")) return "Work";   
 return code; 
}
  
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
  
String methodName(String code)
{
 if (code.equals("V")) return "Verbal";
 else if (code.equals("C")) return "Call";
 else if (code.equals("T")) return "Text";
 return code;
}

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
