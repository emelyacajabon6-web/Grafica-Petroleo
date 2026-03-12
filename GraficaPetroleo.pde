float[] precios = {
  78, 79, 80, 81, 80, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94,
  95, 96, 97, 98, 99, 100, 101, 100, 99, 98, 97
};

String[] fechas = {
  "11-02", "12-02", "13-02", "14-02", "15-02", "16-02", "17-02", "18-02", "19-02", "20-02",
  "21-02", "22-02", "23-02", "24-02", "25-02", "26-02", "27-02", "28-02",
  "1-03", "2-03", "3-03", "4-03", "5-03", "6-03", "7-03", "8-03", "9-03", "10-03", "11-03"
};

int margen = 80;
float minValor = 70;
float maxValor = 110;

void setup() {
  size(1000, 500);
}

void draw() {
  background(255);
  // cod para margen 
  stroke(230); 
  strokeWeight(1);
  for (int i = 0; i < precios.length; i++) {
    float x = map(i, 0, precios.length - 1, margen, width - margen);
    line(x, margen, x, height - margen);
  }
  //grafica de lineass
  stroke(50);
  strokeWeight(2);
  line(margen, height - margen, width - margen, height - margen); 
  line(margen, margen, margen, height - margen);                 

  stroke(255, 105, 180); 
  strokeWeight(3);
  noFill();
  beginShape();
  for (int i = 0; i < precios.length; i++) {
    float x = map(i, 0, precios.length - 1, margen, width - margen);
    float y = map(precios[i], minValor, maxValor, height - margen, margen);
    vertex(x, y);
  }
  endShape();
  fill(255, 105, 180);
  noStroke();
  for (int i = 0; i < precios.length; i++) {
    float x = map(i, 0, precios.length - 1, margen, width - margen);
    float y = map(precios[i], minValor, maxValor, height - margen, margen);
    ellipse(x, y, 8, 8);
  }
  fill(0);
  textAlign(RIGHT);
  textSize(12);
  for (float i = minValor; i <= maxValor; i += 5) {
    float y = map(i, minValor, maxValor, height - margen, margen);
    text(Math.round(i), margen - 10, y + 5);
  }

  textAlign(CENTER);
  textSize(10);
  for (int i = 0; i < fechas.length; i++) {
    float x = map(i, 0, fechas.length - 1, margen, width - margen);
    text(fechas[i], x, height - margen + 25);
  }
// titulo 
  textSize(18);
  text("Precio del petróleo (11 Febrero - 11 Marzo)", width / 2, 40);
}
