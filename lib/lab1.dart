import 'dart:io';

int pascalValue(int row, int col) {
  if (col == 0 || col == row) return 1;
  return pascalValue(row - 1, col - 1) + pascalValue(row - 1, col);
}

void printRow(int row, [int col = 0]) {
  if (col > row) {
    print(""); // мөр дуусахад шинэ мөр
    return;
  }
  stdout.write("${pascalValue(row, col)} ");
  printRow(row, col + 1); // дараагийн багана руу шилжинэ
}

void pascalTriangle(int n, [int row = 0]) {
  if (row == n) return;
  printRow(row);
  pascalTriangle(n, row + 1); // дараагийн мөр рүү шилжинэ
}

void main() {
  stdout.write("n-ийн утга: ");
  int n = int.parse(stdin.readLineSync()!);
  pascalTriangle(n);
}

