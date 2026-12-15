float p1MX, p1MY, p2MX, p2MY, p3MX, p3MY, p4MX, p4MY;
float MX, MY;
float MXV, MYV;
float p1MXV, p1MYV, p2MXV, p2MYV, p3MXV, p3MYV, p4MXV, p4MYV;
float p1MXR, p1MYR, p2MXR, p2MYR, p3MXR, p3MYR, p4MXR, p4MYR;
float MXR, MYR;
float th;

void setup() {
  size(600, 600);
  colorMode(HSB, 360, 100, 100);
  p1MX=mouseX;
  p2MX=mouseX;
  p3MX=mouseX;
  p4MX=mouseX;
  p1MY=mouseY;
  p2MY=mouseY;
  p3MY=mouseY;
  p4MY=mouseY;
}

void draw() {
  background(0, 0, 100);
  MXR=mouseX;
  MYR=mouseY;
  for (int i=0; i<180; i=i+30) {
    th=radians(i);
    MX=cos(th) * (MXR-width/2) - sin(th) * (MXR-width/2)+width/2;
    MY=sin(th) * (MYR-height/2) + cos(th) *(MYR-height/2)+height/2;
    p1MX=cos(th) * (p1MXR-width/2) - sin(th) * (p1MXR-width/2)+width/2;
    p1MY=sin(th) * (p1MYR-height/2) + cos(th) *(p1MYR-height/2)+height/2;
    p2MX=cos(th) * (p2MXR-width/2) - sin(th) * (p2MXR-width/2)+width/2;
    p2MY=sin(th) * (p2MYR-height/2) + cos(th) *(p2MYR-height/2)+height/2;
    p3MX=cos(th) * (p3MXR-width/2) - sin(th) * (p3MXR-width/2)+width/2;
    p3MY=sin(th) * (p3MYR-height/2) + cos(th) *(p3MYR-height/2)+height/2;
    p4MX=cos(th) * (p4MXR-width/2) - sin(th) * (p4MXR-width/2)+width/2;
    p4MY=sin(th) * (p4MYR-height/2) + cos(th) *(p4MYR-height/2)+height/2;

    makeLines(MX, p1MX, p2MX, p3MX, p4MX, MY, p1MY, p2MY, p3MY, p4MY);
    MXV=width-MX;
    MYV=height-MY;
    p1MXV=width-p1MX;
    p1MYV=height-p1MY;
    p2MXV=width-p2MX;
    p2MYV=height-p2MY;
    p3MXV=width-p3MX;
    p3MYV=height-p3MY;
    p4MXV=width-p4MX;
    p4MYV=height-p4MY;
    makeLines(MX, p1MX, p2MX, p3MX, p4MX, MYV, p1MYV, p2MYV, p3MYV, p4MYV);
    makeLines(MXV, p1MXV, p2MXV, p3MXV, p4MXV, MY, p1MY, p2MY, p3MY, p4MY);
    makeLines(MXV, p1MXV, p2MXV, p3MXV, p4MXV, MYV, p1MYV, p2MYV, p3MYV, p4MYV);
  }
  p4MXR=p3MXR;
  p3MXR=p2MXR;
  p2MXR=p1MXR;
  p1MXR=MXR;
  p4MYR=p3MYR;
  p3MYR=p2MYR;
  p2MYR=p1MYR;
  p1MYR=MYR;
}


void makeLines(float x1, float x2, float x3, float x4, float x5, float y1, float y2, float y3, float y4, float y5) {
  strokeWeight(5);
  stroke(300, 30, 100);
  line(x4, y4, x5, y5);
  strokeWeight(10);
  stroke(280, 30, 100);
  line(x3, y3, x4, y4);
  strokeWeight(15);
  stroke(260, 30, 100);
  line(x2, y2, x3, y3);
  strokeWeight(20);
  stroke(240, 30, 100);
  line(x1, y1, x2, y2);
}
