PImage dinosaur;

color c1=#FF6B6B;
color c2=#FFA94D;
color c3=#FFD93D;
color c4=#6BCB77;
color c5=#4D96FF;
color c6=#B388EB;
color blackC=#222222;

color currentColor;

float brushSize=8;
float sliderY=300;

boolean stamp1=false;
boolean stamp2=false;

void setup(){
  size(900,800);
  background(255);
  currentColor=blackC;
  dinosaur=loadImage("dinosaurrr-removebg-preview.png");
}

void draw(){
  drawPanel();
}

void drawPanel(){
  fill(235);
  noStroke();
  rect(0,0,140,height);

  // colors
  circleButton(c1,40,60);
  circleButton(c2,100,60);
  circleButton(c3,40,120);
  circleButton(c4,100,120);
  circleButton(c5,40,180);
  circleButton(c6,100,180);

  // stamps
  rectButton(20,240,"Stamp1",stamp1);
  rectButton(20,285,"Stamp2",stamp2);

  image(dinosaur,20,360,100,100);

  // slider
  stroke(0);
  strokeWeight(2);
  line(70,340,70,480);

  if(mousePressed&&abs(mouseX-70)<10&&mouseY>340&&mouseY<480){
    sliderY=mouseY;
  }

  sliderY=constrain(sliderY,340,480);
  brushSize=map(sliderY,340,480,2,30);

  if(dist(mouseX,mouseY,70,sliderY)<10){
    fill(40);
  }else{
    fill(80);
  }
  noStroke();
  circle(70,sliderY,14);

  // indicator
  fill(currentColor);
  stroke(0);
  strokeWeight(max(1,brushSize/3));
  circle(70,520,25);

  // buttons
  rectButton(20,550,"NEW",false);
  rectButton(20,590,"SAVE",false);
}

void circleButton(color c,float x,float y){
  if(dist(mouseX,mouseY,x,y)<20){
    fill(lerpColor(c,color(0),0.2));
  }else{
    fill(c);
  }

  stroke(0);
  strokeWeight(2);
  circle(x,y,40);

  if(currentColor==c&&!stamp1&&!stamp2){
    noFill();
    stroke(0);
    circle(x,y,50);
  }
}

void rectButton(float x,float y,String label,boolean on){
  if(mouseX>x&&mouseX<x+100&&mouseY>y&&mouseY<y+35){
    fill(180);
  }else{
    fill(200);
  }

  stroke(0);
  strokeWeight(2);
  rect(x,y,100,35,8);

  if(on){
    noFill();
    stroke(0);
    rect(x-3,y-3,106,41,10);
  }

  fill(0);
  textAlign(CENTER,CENTER);
  textSize(12);
  text(label,x+50,y+18);
}

void mousePressed(){
  if(dist(mouseX,mouseY,40,60)<20){selectColor(c1);}
  if(dist(mouseX,mouseY,100,60)<20){selectColor(c2);}
  if(dist(mouseX,mouseY,40,120)<20){selectColor(c3);}
  if(dist(mouseX,mouseY,100,120)<20){selectColor(c4);}
  if(dist(mouseX,mouseY,40,180)<20){selectColor(c5);}
  if(dist(mouseX,mouseY,100,180)<20){selectColor(c6);}

  if(overRect(20,240,100,35)){
    stamp1=!stamp1;
    stamp2=false;
  }

  if(overRect(20,285,100,35)){
    stamp2=!stamp2;
    stamp1=false;
  }

  // new
  if(overRect(20,550,100,35)){
    background(255);
  }

  // save
  if(overRect(20,590,100,35)){
    saveFrame("drawing-####.png");
  }

  // stamping
  if(mouseX>140){
    if(stamp1){
      image(dinosaur,mouseX-brushSize*1.5,mouseY-brushSize*1.5,brushSize*3,brushSize*3);
    }

    if(stamp2){
      fill(currentColor);
      noStroke();
      rect(mouseX-brushSize,mouseY-brushSize,brushSize*2,brushSize*2);
    }
  }
}

void mouseDragged(){
  if(mouseX>140&&pmouseX>140){
    if(stamp1){
      image(dinosaur,mouseX-brushSize*1.5,mouseY-brushSize*1.5,brushSize*3,brushSize*3);
    }else if(stamp2){
      fill(currentColor);
      noStroke();
      rect(mouseX-brushSize,mouseY-brushSize,brushSize*2,brushSize*2);
    }else{
      stroke(currentColor);
      strokeWeight(brushSize);
      line(pmouseX,pmouseY,mouseX,mouseY);
    }
  }
}

void selectColor(color c){
  currentColor=c;
  stamp1=false;
  stamp2=false;
}

boolean overRect(float x,float y,float w,float h){
  return mouseX>x&&mouseX<x+w&&mouseY>y&&mouseY<y+h;
}
