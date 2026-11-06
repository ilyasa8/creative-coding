int angle;

void setup()
{
  size(600, 500, P3D);
}
void draw()
{
  background(255,255,255);
  stroke(250,0,0);
  strokeWeight(5.0);
  translate(width/2, height/2, 0);
  rotateX(radians(angle));
  box(200,150,100);
  //drawAxes();
}
