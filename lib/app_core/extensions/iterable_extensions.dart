/// Iterable extensions
extension IterableExtensions<T> on Iterable<T> {
  /// Returns true if this iterable is empty
  bool get isEmpty => this.isEmpty;

  /// Returns true if this iterable is not empty
  bool get isNotEmpty => this.isNotEmpty;

  /// Returns the first element or null
  T? get firstOrNull => isNotEmpty ? first : null;

  /// Returns the last element or null
  T? get lastOrNull => isNotEmpty ? last : null;

  /// Returns true if any element matches the predicate
  bool anyWhere(bool Function(T) test) => any(test);

  /// Returns true if all elements match the predicate
  bool allWhere(bool Function(T) test) => every(test);

  /// Returns a new list without duplicates
  List<T> distinct() => toSet().toList();

  /// Returns a new list with elements in reverse order
  List<T> reverse() => toList().reversed.toList();

  /// Splits the list into chunks of size [size]
  List<List<T>> chunk(int size) {
    final List<List<T>> chunks = [];
    for (int i = 0; i < length; i += size) {
      chunks.add(toList().sublist(i, i + size > length ? length : i + size));
    }
    return chunks;
  }
}
