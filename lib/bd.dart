void main() {
  double value = 101 + 1.0 / 103;
  for (int i = 99; i >= 1; i -= 2) {
    value = i + 1.0 / value;
  }
  value = 1.0 / value;
  print("Илэрхийллийн утга: $value");
}
