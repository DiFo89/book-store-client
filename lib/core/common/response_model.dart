sealed class Result<T> {
  const Result();

  factory Result.success(T data) = Success<T>;
  factory Result.failure(ErrorData error) = Failure<T>;

  R when<R>({
    required R Function(T data) success,
    required R Function(ErrorData error) failure,
  }) {
    switch (this) {
      case Success(data: final data):
        return success(data);
      case Failure(error: final error):
        return failure(error);
    }
  }

  Result<M> map<M>(M Function(T) transformer) {
    switch (this) {
      case Success(data: final data):
        return Success(transformer(data));
      case Failure(error: final error):
        return Failure<M>(error);
    }
  }
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

class Failure<T> extends Result<T> {
  final ErrorData error;
  const Failure(this.error);
}

class ErrorData {
  static const localStatusCode = 0;

  final int statusCode;
  final String? message;
  final List<String>? errors;
  final DateTime timestamp;

  String get displayMessage => message ?? errors?.join(', ') ?? 'Unknown error';

  ErrorData({
    required this.statusCode,
    this.message,
    this.errors,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}
