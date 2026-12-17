import 'shape_factory.dart';

class ShapeClient {
  const ShapeClient(this.factory);
  final ShapeFactory factory;
  void run() {
    for (final name in ['circle', 'square', 'rectangle']) {
      factory.getShape(name).revealMe();
    }
  }
}
