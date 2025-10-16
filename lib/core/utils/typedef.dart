import 'package:either_dart/either.dart';
import 'package:shoppy_app/core/error/failures.dart';

typedef ResultFuture<T> = Future<Either<Failures, T>>;
