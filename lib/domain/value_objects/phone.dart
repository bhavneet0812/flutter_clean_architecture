import 'package:equatable/equatable.dart';

/// Phone value object
class Phone extends Equatable {
  final String value;

  const Phone(this.value);

  bool get isValid {
    return RegExp(r'^\d{10}$').hasMatch(value.replaceAll(RegExp(r'\D'), ''));
  }

  String get formatted {
    final clean = value.replaceAll(RegExp(r'\D'), '');
    if (clean.length != 10) return value;
    return '${clean.substring(0, 3)}-${clean.substring(3, 6)}-${clean.substring(6)}';
  }

  @override
  List<Object?> get props => [value];
}
