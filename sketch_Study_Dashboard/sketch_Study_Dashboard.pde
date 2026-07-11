import controlP5.*;
ControlP5 cp5;

controlP5.Button startButton;
controlP5.Button stopButton;
controlP5.Button breathingButton;
controlP5.Button playMusicButton;
controlP5.Button muteMusicButton;
controlP5.Textfield hours;
controlP5.Textfield minutes;
controlP5.Textfield seconds;

import ddf.minim.*;
Minim minim;

AudioPlayer Music;
AudioPlayer Alarm;

PFont russianQuality,rQ;
boolean timerOn=false;
boolean breathingStart=false;
int currentFrame=0;
int secElapsed=0;
int totalSecs=0;
int hrs=0;
int mins=0;
int secs=0;
int timeDeg=200;
int dartX=435;
int dartY=360;
int dartCycle=1;

void setup(){
  pixelDensity(1);
  size(710,500);
  cp5 = new ControlP5(this);
  russianQuality=createFont("ussr-stencil.regular.ttf",40);
  rQ=createFont("ussr-stencil.regular.ttf",15);
  
  hours=cp5.addTextfield("h")
    .setPosition(60,70)
    .setSize(50,50)
    .setFont(russianQuality)
    .setCaptionLabel("H")
    .setText("0")
    
    .setColorCaptionLabel(color(90,200,225))
    .setColorBackground(color(255))
    .setColorForeground(color(90,200,225))
    .setColorActive(color(90,200,225))
    .setColor(0)
    ;
  
  minutes=cp5.addTextfield("m")
    .setPosition(150,70)
    .setSize(50,50)
    .setFont(russianQuality)
    .setCaptionLabel("M")
    .setText("0")
    
    .setColorCaptionLabel(color(90,200,225))
    .setColorBackground(color(255))
    .setColorForeground(color(90,200,225))
    .setColorActive(color(90,200,225))
    .setColor(0)
    ;
    
  seconds=cp5.addTextfield("s")
    .setPosition(240,70)
    .setSize(50,50)
    .setFont(russianQuality)
    .setCaptionLabel("S")
    .setText("0")
    
    .setColorCaptionLabel(color(90,200,225))
    .setColorBackground(color(255))
    .setColorForeground(color(90,200,225))
    .setColorActive(color(90,200,225))
    .setColor(0)
    ;
   
  startButton=cp5.addButton("startTimer")
    .setPosition(20,150)
    .setSize(50,50)
    .setFont(rQ)
    .setCaptionLabel("Start")
    
    .setColorBackground(color(90,200,225))
    .setColorForeground(color(90,200,225))
    .setColorActive(color(20,90,100))
    ;
  
  stopButton=cp5.addButton("stopTimer")
    .setPosition(280,150)
    .setSize(50,50)
    .setFont(rQ)
    .setCaptionLabel("Stop")
    
    .setColorBackground(color(90,200,225))
    .setColorForeground(color(90,200,225))
    .setColorActive(color(20,90,100))
    ;
  
  breathingButton=cp5.addButton("startBreathing")
    .setPosition(400,70)
    .setSize(270,50)
    .setFont(rQ)
    .setCaptionLabel("Start Breathing")
    
    .setColorBackground(color(90,200,225))
    .setColorForeground(color(90,200,225))
    .setColorActive(color(20,90,100))
    ;
  
  playMusicButton=cp5.addButton("playMusic")
    .setPosition(400,440)
    .setSize(120,50)
    .setFont(rQ)
    .setCaptionLabel("Play Music")
    
    .setColorBackground(color(90,200,225))
    .setColorForeground(color(90,200,225))
    .setColorActive(color(20,90,100))
    ;
  
  muteMusicButton=cp5.addButton("muteMusic")
    .setPosition(550,440)
    .setSize(120,50)
    .setFont(rQ)
    .setCaptionLabel("Mute Music")
    
    .setColorBackground(color(90,200,225))
    .setColorForeground(color(90,200,225))
    .setColorActive(color(20,90,100))
    ;
    ;
  
  Label hoursCaptionLabel=hours.getCaptionLabel();
  hoursCaptionLabel.align(ControlP5.CENTER,ControlP5.BOTTOM_OUTSIDE);
  Label hoursValueLabel=hours.getValueLabel();
  hoursValueLabel.align(ControlP5.CENTER,ControlP5.CENTER);
  Label minutesCaptionLabel=minutes.getCaptionLabel();
  minutesCaptionLabel.align(ControlP5.CENTER,ControlP5.BOTTOM_OUTSIDE);
  Label minutesValueLabel=minutes.getValueLabel();
  minutesValueLabel.align(ControlP5.CENTER,ControlP5.CENTER);
  Label secondsCaptionLabel=seconds.getCaptionLabel();
  secondsCaptionLabel.align(ControlP5.CENTER,ControlP5.BOTTOM_OUTSIDE);
  Label secondsValueLabel=seconds.getValueLabel();
  secondsValueLabel.align(ControlP5.CENTER,ControlP5.CENTER);
  
  minim=new Minim(this);
  Music=minim.loadFile("Music.wav");
  Alarm=minim.loadFile("Alarm.wav");
}

void draw(){
  background(255);
  noStroke();
  fill(150,230,250);
  rect(360,0,350,height);
  stroke(100);
  strokeWeight(10);
  line(355,0,355,500);
  noStroke();
  fill(10,40,40);
  ellipse(175,315,300,300);
  fill(20,90,100);
  arc(175,315,260,260,radians(270-timeDeg),radians(270));
  text("H",74,156);
  text("M",160,156);
  text("S",257,156);
  rect(23,153,50,50);
  rect(283,153,50,50);
  rect(403,73,270,50);
  rect(403,443,120,50);
  rect(553,443,120,50);
  fill(90,200,225);
  arc(175,305,260,260,radians(270-timeDeg),radians(270));
  textFont(russianQuality);
  fill(20,90,100);
  text("Study Timer",73,53);
  text("Breath Exercise",393,53);
  text("Music",483,423);
  fill(90,200,225);
  text("Study Timer",70,50);
  text("Breath Exercise",390,50);
  text("Music",480,420);
  noFill();
  strokeWeight(5);
  stroke(20,90,100);
  rect(63,73,50,50);
  rect(153,73,50,50);
  rect(243,73,50,50);
  stroke(90,200,225);
  rect(60,70,50,50);
  rect(150,70,50,50);
  rect(240,70,50,50);
  timerLogic();
  strokeWeight(10);
  noFill();
  stroke(20,90,100);
  rect(438,163,200,200);
  stroke(255);
  rect(435,160,200,200);
  dartLogic();
  //showCoordinates();
}

void dartLogic(){
  noStroke();
  fill(20,90,100);
  if (dartCycle==1){
    quad(dartX,dartY-25,dartX+25,dartY+25,dartX,dartY+10,dartX-25,dartY+25);
  } else if (dartCycle==2){
    quad(dartX+25,dartY,dartX-25,dartY+25,dartX-10,dartY,dartX-25,dartY-25);
  } else if (dartCycle==3){
    quad(dartX,dartY+25,dartX+25,dartY-25,dartX,dartY-10,dartX-25,dartY-25);
  } else if (dartCycle==4){
    quad(dartX-25,dartY,dartX+25,dartY+25,dartX+10,dartY,dartX+25,dartY-25);
  }
  if (breathingStart==true){
    if (dartCycle==1){
      dartY-=1;
      fill(20,90,100);
      text("Breathe\n      In",463,253);
      fill(90,200,225);
      text("Breathe\n      In",460,250);
      if (dartY==160){
        dartCycle=2;
      }
    } else if (dartCycle==2){
      dartX+=1;
      fill(20,90,100);
      text("Breathe\n     Out",463,253);
      fill(90,200,225);
      text("Breathe\n     Out",460,250);
      if (dartX==635){
        dartCycle=3;
      }
    } else if (dartCycle==3){
      dartY+=1;
      fill(20,90,100);
      text("Breathe\n      In",463,253);
      fill(90,200,225);
      text("Breathe\n      In",460,250);
      if (dartY==360){
        dartCycle=4;
      }
    } else{
      dartX-=1;
      fill(20,90,100);
      text("Breathe\n     Out",463,253);
      fill(90,200,225);
      text("Breathe\n     Out",460,250);
      if (dartX==435){
        dartCycle=1;
        breathingStart=false;
      }
    }
  }
}

void timerLogic(){
  if (currentFrame+60<=frameCount && timerOn==true){
    secElapsed+=1;
    currentFrame=frameCount;
    secs-=1;
    if (secs==0 && mins==0 && hrs==0){
      timerOn=false;
      Alarm.rewind();
      Alarm.play();
    }
    else if (secs==-1){
      secs=59;
      mins-=1;
      if (mins==-1){
        mins=59;
        hrs-=1;
      }
    }
    hours.setText(str(hrs));
    minutes.setText(str(mins));
    seconds.setText(str(secs));
    timeDeg=360*secElapsed/totalSecs;
  }
}

void startTimer(){
  hrs=int(hours.getText());
  mins=int(minutes.getText());
  secs=int(seconds.getText());
  if (secs==0 && mins==0 && hrs==0){
  } else{
    timerOn=true;
    currentFrame=frameCount;
    totalSecs=secs+60*mins+3600*hrs;
    secElapsed=0;
    timeDeg=0;
  }
}

void stopTimer(){
  timerOn=false;
  Alarm.pause();
}

void startBreathing(){
  breathingStart=true;
  dartCycle=1;
  dartX=435;
  dartY=360;
}

void playMusic(){
  Music.rewind();
  Music.loop();
}

void muteMusic(){
  Music.pause();
}

void showCoordinates(){
  fill(255);
  fill(0);
  text(str(mouseX)+"\n"+str(mouseY),80,270);
}
