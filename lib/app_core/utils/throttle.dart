/// Throttle utility for throttling function calls
class Throttle {
  final Duration throttleTime;
  DateTime? _lastCallTime;
  Function? _callback;

  Throttle({this.throttleTime = const Duration(milliseconds: 500)});

  void call(Function callback) {
    _callback = callback;
    final now = DateTime.now();

    if (_lastCallTime == null ||
        now.difference(_lastCallTime!) >= throttleTime) {
      _lastCallTime = now;
      callback();
    }
  }

  void reset() {
    _lastCallTime = null;
    _callback = null;
  }
}
