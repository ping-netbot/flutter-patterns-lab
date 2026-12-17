import 'circle.dart';
import 'rectangle.dart';
import 'shape.dart';
import 'square.dart';

// Factory: callers request a Shape without choosing a concrete constructor.
class ShapeFactory {
  const ShapeFactory();
  Shape getShape(String type) => switch (type.trim().toLowerCase()) {
    'circle' => const Circle(),
    'rectangle' => const Rectangle(),
    'square' => const Square(),
    _ => throw ArgumentError.value(type, 'type', 'Unsupported shape'),
  };
}
