import 'payment_method.dart';

class CreditMethod implements PaymentMethod {
  const CreditMethod();
  @override
  String pay(int cents) => 'Demo credit payment: $cents cents';
}
