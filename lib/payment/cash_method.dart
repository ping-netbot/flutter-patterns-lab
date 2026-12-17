import 'payment_method.dart';

class CashMethod implements PaymentMethod {
  const CashMethod();
  @override
  String pay(int cents) => 'Demo cash payment: $cents cents';
}
