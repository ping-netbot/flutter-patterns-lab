import 'shape.dart';

class Circle implements Shape {
  const Circle();
  @override
  // ignore: avoid_print, required console output for the factory exercise.
  void revealMe() => print('You chose to print circle.');
}
