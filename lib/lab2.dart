import 'dart:io';

int divisorSum(int n) {
  int sum = 1; // 1
  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      sum += i;
      if (i != n ~/ i) sum += n ~/ i;
    }
  }
  return sum;
}

void amicableInRange(int start, int end) {
  for (int a = start; a <= end; a++) {
    int b = divisorSum(a);
    if (b > a && b <= end) {
      if (divisorSum(b) == a) {
        print("Найз тоонууд: $a ба $b");
      }
    }
  }
}

void main() {
  amicableInRange(200, 300);
}
