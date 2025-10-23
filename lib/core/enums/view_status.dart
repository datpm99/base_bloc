enum ViewStatus { initial, loading, error, success, done }

extension ViewStatusX on ViewStatus {
  // using for initial state of view.
  bool get isInitial => this == ViewStatus.initial;
  // using when is processing.
  bool get isLoading => this == ViewStatus.loading;
  // using when has an error.
  bool get isError => this == ViewStatus.error;
  // using when a processing is finish with no error and users still have business in view.
  bool get isSuccess => this == ViewStatus.success;
  // using when done with this view, pop or push to something.
  bool get isDone => this == ViewStatus.done;
}