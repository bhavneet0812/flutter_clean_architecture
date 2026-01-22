/// Debouncer utility for debouncing function calls
class Debouncer {
  final Duration delay;
  Function? action;
  Future? result;

  Debouncer({this.delay = const Duration(milliseconds: 500)});

  void call(Function? callback) {
    action = callback;
    result?.ignore();
    result = Future.delayed(delay, () {
      action?.call();
    });
  }

  void cancel() {
    result?.ignore();
    action = null;
  }
}
