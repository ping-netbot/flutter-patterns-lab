import 'user.dart';

// Builder: collect optional fields, then validate the complete input once.
class UserBuilder {
  String? _firstName, _lastName, _phone;
  int? _age;
  UserBuilder firstName(String value) {
    _firstName = value.trim();
    return this;
  }

  UserBuilder lastName(String value) {
    _lastName = value.trim();
    return this;
  }

  UserBuilder age(int value) {
    _age = value;
    return this;
  }

  UserBuilder phone(String value) {
    _phone = value.trim();
    return this;
  }

  User build() {
    final first = _firstName, last = _lastName;
    if (first == null || first.isEmpty || last == null || last.isEmpty) {
      throw StateError('First and last names are required.');
    }
    if (_age case final age? when age < 0) {
      throw StateError('Age cannot be negative.');
    }
    return User(firstName: first, lastName: last, age: _age, phone: _phone);
  }
}
