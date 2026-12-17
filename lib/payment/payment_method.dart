// Narrow interface: neither implementation has to support the other's method.
abstract interface class PaymentMethod {
  String pay(int cents);
}
