import 'package:equatable/equatable.dart';

/// Email value object
class Email extends Equatable {
  final String value;

  const Email(this.value);

  bool get isValid {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(value);
  }

  @override
  List<Object?> get props => [value];
}
