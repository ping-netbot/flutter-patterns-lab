import "dart:io";

import 'package:patterns_lab/patterns/user_builder.dart';
import 'package:patterns_lab/patterns/shape_factory.dart';
import 'package:patterns_lab/patterns/shape_client.dart';
import 'package:patterns_lab/patterns/database_client.dart';
import 'package:patterns_lab/payment/cash_method.dart';
import 'package:patterns_lab/payment/credit_method.dart';
import 'package:patterns_lab/payment/payment.dart';
import 'package:patterns_lab/payment/payment_processor.dart';

void main(List<String> args) {
  final part = args.isEmpty ? 'all' : args.single;
  if (part == 'builder' || part == 'all') {
    final user = UserBuilder()
        .firstName('Nour')
        .lastName('Adel')
        .age(22)
        .build();
    stdout.writeln('Builder | $user');
    stdout.writeln('Phone omitted: ${user.phone == null}');
  }
  if (part == 'factory' || part == 'all') {
    stdout.writeln('Factory | Three implementations through one interface');
    const ShapeClient(ShapeFactory()).run();
  }
  if (part == 'singleton' || part == 'all') {
    stdout.writeln(
      'Singleton | identical(database1, database2): ${const DatabaseClient().sameInstance()}',
    );
  }
  if (part == 'payment' || part == 'all') {
    const payment = Payment(
      PaymentProcessor(),
      cash: CashMethod(),
      credit: CreditMethod(),
    );
    stdout.writeln(payment.cashPayment(950));
    stdout.writeln(payment.creditPayment(1210));
  }
}
