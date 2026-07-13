int numBarras = 30;
float[] barras;
float anchoBarra;

void setup() {
  size(800, 600, P2D);

  barras = new float[numBarras];
  anchoBarra = width / (float)numBarras;

  for (int i = 0; i < numBarras; i++) {
    barras[i] = random(10, 50);
  }
}

void draw() {
  background(255);

  if (mousePressed) {
    int indice = int(mouseX / anchoBarra);
    indice = constrain(indice, 0, numBarras - 1);

    float alto = height - mouseY;

    barras[indice] = constrain(alto, 0, height);
  }

  fill(0);
  stroke(255);

  for (int i = 0; i < numBarras; i++) {
    float x = i * anchoBarra;
    float y = height - barras[i];

    rect(x, y, anchoBarra, barras[i]);
  }
}
