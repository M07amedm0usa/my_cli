// ==========================================
// 🚀 Dart Masterclass - The 4/4 Challenge 🚀
// ==========================================

// 1. Typedef Setup
typedef MathOperation = int Function(int x, int y);

void main() {
  print('--- 1. Loops & Control Flow ---');
  int x = 5;
  int y = 0;
  for (int i = 0; i < 4; i++) {
    if (i == 1) continue;
    if (i == 3) break;
    y += x++; 
  }
  print("Result: x: $x, y: $y"); // Expected: x: 7, y: 11

  print('\n--- 2. Functions & Higher-Order ---');
  var fun = filterAndMultiply([1, 2, 3, 4, 5], multiplier: 3);
  print("Filtered & Multiplied: $fun"); // Expected: [6, 12]

  print('\n--- 3. Recursion & Base Case ---');
  print("Recursion Result: ${calculate(3)}"); // Expected: 6

  print('\n--- 4. Spread Operator & Typedef ---');
  List<int> list1 = [1, 2, 3];
  List<int> list2 = [4, 5, 6];
  List<int> combinedList = [...list1, 100, ...list2];
  
  int addOperation(int a, int b) => a + b;
  int finalResult = addOperation(combinedList.first, combinedList.last);
  print('Spread & Add Result: $finalResult'); // Expected: 7
}

// Helper Functions
List<int> filterAndMultiply(List<int> numbers, {int multiplier = 2}) {
  return numbers
      .where((element) => element % 2 == 0)
      .map((e) => e * multiplier)
      .toList();
}

int calculate(int n) {
  if (n <= 0) return 0; // Base Case
  return n + calculate(n - 1);
}