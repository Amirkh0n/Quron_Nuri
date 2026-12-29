import 'package:flutter_test/flutter_test.dart';
import 'package:quron_nuri/logic/daily_portion.dart';

/// Har bir son bitta oyatdagi so'zlar soni.
List<int> portion(List<int> words) => dailyPortion(words, wordCount: (w) => w);

void main() {
  test('qisqa oyatlardan 5 tadan oshmaydi', () {
    expect(portion([4, 4, 4, 4, 4, 4, 4]), hasLength(5));
  });

  test("so'zlar chegarasidan oshadigan oyat ertaga qoladi", () {
    expect(portion([20, 30, 1]), [20, 30]);
    expect(portion([20, 31, 1]), [20]);
  });

  test("juda uzun oyat bo'linmaydi, yolg'iz o'zi beriladi", () {
    expect(portion([129, 3, 3]), [129]);
  });

  test('navbat tartibi buzilmaydi: qisqa oyat uzunidan oldinga o\'tmaydi', () {
    expect(portion([10, 45, 2]), [10]);
  });

  test("navbat tugagan bo'lsa bor oyatlar beriladi", () {
    expect(portion([4, 4]), [4, 4]);
    expect(portion([]), isEmpty);
  });
}
