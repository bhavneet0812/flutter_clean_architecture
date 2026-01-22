/// Dropdown item model
class DropdownItem<T> {
  DropdownItem({required this.value, required this.label});

  final T value;
  final String label;

  @override
  String toString() => label;
}
