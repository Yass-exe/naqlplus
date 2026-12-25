import 'dart:async';

/// Values kept per user that tell their listeners about every change.
class LiveValues<T> {
  LiveValues(this._first);

  final T Function(String username) _first;
  final _values = <String, T>{};
  final _changes = StreamController<String>.broadcast();

  T operator [](String username) =>
      _values.putIfAbsent(username, () => _first(username));

  void operator []=(String username, T value) {
    _values[username] = value;
    if (!_changes.isClosed) _changes.add(username);
  }

  /// For a change that another one follows at once.
  void replaceQuietly(String username, T value) => _values[username] = value;

  Iterable<String> get usernames => _values.keys;

  /// The value now, then after each change.
  Stream<T> watch(String username) => Stream.multi((listener) {
    listener.add(this[username]);
    final changes = _changes.stream
        .where((changed) => changed == username)
        .listen((_) => listener.add(this[username]));
    listener.onCancel = changes.cancel;
  });

  void close() => _changes.close();
}
