import 'payment_method.dart';

// The processor owns validation; strategies own the payment-specific behavior.
class PaymentProcessor {
  const PaymentProcessor();
  String charge(PaymentMethod method, int cents) {
    if (cents <= 0) {
      throw ArgumentError.value(cents, 'cents', 'Must be positive');
    }
    return method.pay(cents);
  }
}
