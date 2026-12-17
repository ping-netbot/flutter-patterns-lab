class User {
  const User({
    required this.firstName,
    required this.lastName,
    this.age,
    this.phone,
  });
  final String firstName, lastName;
  final int? age;
  final String? phone;
  @override
  String toString() => [
    'firstName: $firstName',
    'lastName: $lastName',
    if (age != null) 'age: $age',
    if (phone != null) 'phone: $phone',
  ].join(', ');
}
