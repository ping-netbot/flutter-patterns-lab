import 'payment_method.dart';
import 'payment_processor.dart';

// Injecting both strategies keeps the facade independent of concrete methods.
class Payment {
  const Payment(this.processor, {required this.cash, required this.credit});
  final PaymentProcessor processor;
  final PaymentMethod cash, credit;
  String cashPayment(int cents) => processor.charge(cash, cents);
  String creditPayment(int cents) => processor.charge(credit, cents);
}
