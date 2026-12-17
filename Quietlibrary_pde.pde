
/*
Project: Quiet Library
Members: Jersun Matigas, James Reyes
Date: 12/16/2026

Purpose:
A simple reaction game for students.

How to play:
Click the noise circles before they grow.
Quiet 5 noises to win. Press R to restart.

AI-use statement:
ChatGPT was used to create the first version of the game,
including the number of bubbles, timer, and number of escaped
noises. It also helped organize and explain the code.
*/


// ==========================================
// 1. VARIABLES AND ARRAYS
// ==========================================

float[] x = new float[5];
float[] y = new float[5];
float[] s = new float[5];

boolean[] active = new boolean[5];

int score = 0;
int escaped = 0;
int state = 0;

int lastSpawn;


// ==========================================
// 2. SETUP FUNCTION
// ==========================================

void setup() {

  size(600, 450);

  textAlign(CENTER, CENTER);

  lastSpawn = millis();
}


// ==========================================
// 3. DRAW FUNCTION
// ==========================================

void draw() {

  background(238, 245, 239);

  fill(35, 65, 50);
  textSize(25);
  text("QUIET LIBRARY", 300, 35);

  textSize(16);
  text("Quieted: " + score + "   Escaped: " + escaped, 300, 75);


  // CHECK GAME CONDITIONS

  if (state == 0) {

    if (millis() - lastSpawn > 1110) {

      spawnNoise();
      lastSpawn = millis();
    }


    // UPDATE NOISE CIRCLES

    for (int i = 0; i < 5; i++) {

      if (active[i]) {

        s[i] += 0.50;

        if (s[i] >= 75) {

          active[i] = false;
          escaped++;
        }
      }
    }


    // CHECK WINNING AND LOSING

    if (score >= 5) {

      state = 1;

    } else if (escaped >= 2) {

      state = 2;
    }
  }


  // DISPLAY NOISE CIRCLES

  for (int i = 0; i < 5; i++) {

    if (active[i]) {

      if (s[i] > 55) {

        fill(240, 160, 90);

      } else {

        fill(120, 195, 170);
      }

      ellipse(x[i], y[i], s[i], s[i]);

      fill(20);
      textSize(12);
      text("Noise", x[i], y[i]);
    }
  }


  // DISPLAY GAME RESULTS

  if (state == 1) {

    showMessage("You saved the library!");

  } else if (state == 2) {

    showMessage("Too noisy! Try again.");
  }


  fill(35, 65, 50);
  textSize(14);
  text("Click bubbles | Press R to restart", 300, 425);
}


// ==========================================
// 4. SPAWN NOISE FUNCTION
// ==========================================

void spawnNoise() {

  for (int i = 0; i < 5; i++) {

    if (!active[i]) {

      x[i] = random(70, 530);
      y[i] = random(160, 380);

      s[i] = 30;

      active[i] = true;

      return;
    }
  }
}


// ==========================================
// 5. MOUSE PRESSED FUNCTION
// ==========================================

void mousePressed() {

  if (state == 0) {

    for (int i = 0; i < 5; i++) {

      if (active[i] &&
          dist(mouseX, mouseY, x[i], y[i]) < s[i] / 2) {

        active[i] = false;
        score++;

        break;
      }
    }
  }
}


// ==========================================
// 6. KEY PRESSED FUNCTION
// ==========================================

void keyPressed() {

  if (key == 'r' || key == 'R') {

    score = 0;
    escaped = 0;
    state = 0;

    for (int i = 0; i < 5; i++) {

      active[i] = false;
    }

    lastSpawn = millis();
  }
}


// ==========================================
// 7. SHOW MESSAGE FUNCTION
// ==========================================

void showMessage(String message) {

  fill(0, 150);
  rect(0, 0, 600, 450);

  fill(255);
  textSize(24);
  text(message, 300, 220);

  textSize(16);
  text("Press R to restart", 300, 260);
}
