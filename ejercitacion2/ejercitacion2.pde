int tamanoCelda = 30;
int cols = 30, filas = 20;

// 0: Arriba, 1: Derecha, 2: Abajo, 3: Izquierda, 4: LTTORB, 5: RBTOLT, 6: LBTORT, 7: RTTOLB
boolean[][][] paredes;

boolean[][] visitados;

ArrayList<int[]> pila;

int actualX = 0;
int actualY = 0;

boolean terminado = false;

void setup() {
  size(800, 600, P2D);

  tamanoCelda = min(width / cols, height / filas);

  paredes = new boolean[cols][filas][6];
  visitados = new boolean[cols][filas];
  pila = new ArrayList<int[]>();

  for (int i = 0; i < cols; i++) {
    for (int j = 0; j < filas; j++) {
      for (int k = 0; k < 4; k++) { // 4: Diagonal tipo LTTORB, 5: Diagonal tipo LBTORT
        paredes[i][j][k] = true;
      }
      paredes[i][j][4] = false;
      paredes[i][j][5] = false;
      visitados[i][j] = false;
    }
  }

  actualX = 0;
  actualY = 0;
  visitados[actualX][actualY] = true;
}

void draw() {
  background(50);

  dibujarLaberinto();

  dibujarMarker();

  for (int pasos = 0; pasos < 5; pasos++) {
    if (!terminado) {
      darPasoAlgoritmo();
    }
  }
}

void darPasoAlgoritmo() {
  ArrayList<int[]> vecinosNoVisitados = new ArrayList<int[]>();

  if (actualY > 0 && !visitados[actualX][actualY - 1]) // Arriba
    vecinosNoVisitados.add(new int[]{actualX, actualY - 1, 0});
  if (actualX < cols - 1 && !visitados[actualX + 1][actualY]) // Derecha
    vecinosNoVisitados.add(new int[]{actualX + 1, actualY, 1});
  if (actualY < filas - 1 && !visitados[actualX][actualY + 1]) // Abajo
    vecinosNoVisitados.add(new int[]{actualX, actualY + 1, 2});
  if (actualX > 0 && !visitados[actualX - 1][actualY]) // Izquierda
    vecinosNoVisitados.add(new int[]{actualX - 1, actualY, 3});


  // 0: Arriba, 1: Derecha, 2: Abajo, 3: Izquierda, 4: LTTORB, 5: RBTOLT, 6: LBTORT, 7: RTTOLB
  if (actualX > 0 && actualY > 0 && !visitados[actualX - 1][actualY - 1]) // Izq-Arriba
    vecinosNoVisitados.add(new int[]{actualX - 1, actualY - 1, 5}); // RBTOLT
  if (actualX < cols - 1 && actualY < filas - 1 && !visitados[actualX + 1][actualY + 1]) // Der-Abajo
    vecinosNoVisitados.add(new int[]{actualX + 1, actualY + 1, 4}); // LTTORB
  if (actualX > 0 && actualY < filas - 1 && !visitados[actualX - 1][actualY + 1]) // Izq-Abajo
    vecinosNoVisitados.add(new int[]{actualX - 1, actualY + 1, 7}); // RTTOLB
  if (actualX < cols - 1 && actualY > 0 && !visitados[actualX + 1][actualY - 1]) // Der-Arriba
    vecinosNoVisitados.add(new int[]{actualX + 1, actualY - 1, 6}); // LBTORT

  if (vecinosNoVisitados.size() > 0) {
    int indiceAleatorio = int(random(vecinosNoVisitados.size()));
    int[] vecinoElegido = vecinosNoVisitados.get(indiceAleatorio);

    int siguienteX = vecinoElegido[0];
    int siguienteY = vecinoElegido[1];
    int direccion = vecinoElegido[2];

    pila.add(new int[]{actualX, actualY});

    switch (direccion) {
    case 0: // Arriba
      paredes[actualX][actualY][0] = false;
      paredes[siguienteX][siguienteY][2] = false;
      paredes[actualX][actualY][4] = false;
      break;
    case 1: // Derecha
      paredes[actualX][actualY][1] = false;
      paredes[siguienteX][siguienteY][3] = false;
      break;
    case 2: // Abajo
      paredes[actualX][actualY][2] = false;
      paredes[siguienteX][siguienteY][0] = false;
      break;
    case 3: // Izquierda
      paredes[actualX][actualY][3] = false;
      paredes[siguienteX][siguienteY][1] = false;
      break;
    case 4: // LTTORB
      paredes[actualX][actualY][1] = false;
      paredes[actualX][actualY][2] = false;
      paredes[actualX][actualY][5] = false;

      paredes[siguienteX][siguienteY][3] = false;
      paredes[siguienteX][siguienteY][0] = false;
      paredes[actualX][actualY + 1][0] = false;
      paredes[actualX][actualY + 1][1] = false;
      paredes[actualX + 1][actualY][2] = false;
      paredes[actualX + 1][actualY][3] = false;

      paredes[actualX][actualY + 1][4] = true;
      paredes[actualX + 1][actualY][4] = true;

      visitados[actualX][actualY + 1] = true;
      visitados[actualX + 1][actualY] = true;
      break;
    case 5: // RBTOLT
      paredes[actualX][actualY][3] = false;
      paredes[actualX][actualY][0] = false;
      paredes[actualX][actualY][5] = false;

      paredes[siguienteX][siguienteY][2] = false;
      paredes[siguienteX][siguienteY][1] = false;
      paredes[actualX][actualY - 1][3] = false;
      paredes[actualX][actualY - 1][2] = false;
      paredes[actualX - 1][actualY][0] = false;
      paredes[actualX - 1][actualY][1] = false;

      paredes[actualX][actualY - 1][4] = true;
      paredes[actualX - 1][actualY][4] = true;

      visitados[actualX][actualY - 1] = true;
      visitados[actualX - 1][actualY] = true;
      break;
    case 6: // LBTORT
      paredes[actualX][actualY][1] = false;
      paredes[actualX][actualY][0] = false;
      paredes[actualX][actualY][4] = false;

      paredes[siguienteX][siguienteY][3] = false;
      paredes[siguienteX][siguienteY][2] = false;
      paredes[actualX][actualY - 1][1] = false;
      paredes[actualX][actualY - 1][2] = false;
      paredes[actualX + 1][actualY][3] = false;
      paredes[actualX + 1][actualY][0] = false;

      paredes[actualX][actualY - 1][5] = true;
      paredes[actualX + 1][actualY][5] = true;

      visitados[actualX][actualY - 1] = true;
      visitados[actualX + 1][actualY] = true;
      break;
    case 7: // RTTOLB
      paredes[actualX][actualY][3] = false;
      paredes[actualX][actualY][2] = false;
      paredes[actualX][actualY][4] = false;

      paredes[siguienteX][siguienteY][0] = false;
      paredes[siguienteX][siguienteY][1] = false;
      paredes[actualX][actualY + 1][0] = false;
      paredes[actualX][actualY + 1][3] = false;
      paredes[actualX - 1][actualY][2] = false;
      paredes[actualX - 1][actualY][1] = false;

      paredes[actualX][actualY + 1][5] = true;
      paredes[actualX - 1][actualY][5] = true;

      visitados[actualX][actualY + 1] = true;
      visitados[actualX - 1][actualY] = true;
      break;
    }

    actualX = siguienteX;
    actualY = siguienteY;
    visitados[actualX][actualY] = true;
  } else if (pila.size() > 0) {
    int[] pasoAnterior = pila.remove(pila.size() - 1);
    actualX = pasoAnterior[0];
    actualY = pasoAnterior[1];
  } else {
    terminado = true;
  }
}

void mousePressed() {
  terminado = false;
  setup();
}

void dibujarLaberinto() {
  stroke(255);
  strokeWeight(2);

  for (int i = 0; i < cols; i++) {
    for (int j = 0; j < filas; j++) {
      int x = i * tamanoCelda;
      int y = j * tamanoCelda;

      if (paredes[i][j][0]) line(x, y, x + tamanoCelda, y); // Arriba
      if (paredes[i][j][1]) line(x + tamanoCelda, y, x + tamanoCelda, y + tamanoCelda); // Derecha
      if (paredes[i][j][2]) line(x, y + tamanoCelda, x + tamanoCelda, y + tamanoCelda); // Abajo
      if (paredes[i][j][3]) line(x, y, x, y + tamanoCelda); // Izquierda
      if (paredes[i][j][4] && !paredes[i][j][5] && (paredes[i][j][0] || paredes[i][j][1] || paredes[i][j][2] || paredes[i][j][3]))
        line(x, y, x + tamanoCelda, y + tamanoCelda);
      if (paredes[i][j][5] && !paredes[i][j][4] && (paredes[i][j][0] || paredes[i][j][1] || paredes[i][j][2] || paredes[i][j][3]))
        line(x, y + tamanoCelda, x + tamanoCelda, y);

      if (paredes[i][j][4] && paredes[i][j][5]) {
        if (paredes[i][j][0]) {
          line(x, y, x + tamanoCelda / 2, y + tamanoCelda / 2);
          line(x + tamanoCelda / 2, y + tamanoCelda / 2, x + tamanoCelda, y);
        }
        if (paredes[i][j][2]) {
          line(x, y + tamanoCelda, x + tamanoCelda / 2, y + tamanoCelda / 2);
          line(x + tamanoCelda / 2, y + tamanoCelda / 2, x + tamanoCelda, y + tamanoCelda);
        }
        if (paredes[i][j][1]) {
          line(x + tamanoCelda, y, x + tamanoCelda / 2, y + tamanoCelda / 2);
          line(x + tamanoCelda / 2, y + tamanoCelda / 2, x + tamanoCelda, y + tamanoCelda);
        }
        if (paredes[i][j][3]) {
          line(x, y, x + tamanoCelda / 2, y + tamanoCelda / 2);
          line(x + tamanoCelda / 2, y + tamanoCelda / 2, x, y + tamanoCelda);
        }
      }

      if (visitados[i][j]) {
        push();

        noStroke();

        fill(255, 255, 255, 40);
        rect(x, y, tamanoCelda, tamanoCelda);

        pop();
      }
    }
  }
}

void dibujarMarker() {
  noStroke();
  fill(0, 255, 0);
  rect(actualX * tamanoCelda, actualY * tamanoCelda, tamanoCelda, tamanoCelda);
}
