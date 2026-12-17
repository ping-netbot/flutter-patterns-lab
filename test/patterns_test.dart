import 'package:flutter_test/flutter_test.dart';
import 'package:patterns_lab/patterns/database_client.dart';
import 'package:patterns_lab/patterns/user_builder.dart';
import 'package:patterns_lab/patterns/shape_factory.dart';
import 'package:patterns_lab/patterns/circle.dart';
import 'package:patterns_lab/patterns/rectangle.dart';
import 'package:patterns_lab/patterns/square.dart';
import 'package:patterns_lab/payment/payment_processor.dart';
import 'package:patterns_lab/payment/cash_method.dart';
import 'package:patterns_lab/payment/credit_method.dart';

void main() {
  test('Builder accepts partial data', () {
    final user = UserBuilder().firstName('Nour').lastName('Adel').build();
    expect(user.phone, isNull);
    expect(user.age, isNull);
  });
  test(
    'Builder rejects absent required name',
    () => expect(UserBuilder().firstName('Nour').build, throwsStateError),
  );
  test('Factory selects three concrete implementations', () {
    const factory = ShapeFactory();
    expect(factory.getShape('Circle'), isA<Circle>());
    expect(factory.getShape(' rectangle '), isA<Rectangle>());
    expect(factory.getShape('square'), isA<Square>());
    expect(() => factory.getShape('unknown'), throwsArgumentError);
  });
  test(
    'Singleton reuses its one instance',
    () => expect(const DatabaseClient().sameInstance(), isTrue),
  );
  test('Payment validates and accepts either strategy', () {
    const processor = PaymentProcessor();
    expect(processor.charge(const CashMethod(), 123), contains('cash'));
    expect(processor.charge(const CreditMethod(), 123), contains('credit'));
    expect(() => processor.charge(const CashMethod(), 0), throwsArgumentError);
  });
}
