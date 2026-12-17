import 'shape.dart';

class Square implements Shape {
  const Square();
  @override
  // ignore: avoid_print, required console output for the factory exercise.
  void revealMe() => print('You chose to print square.');
}
