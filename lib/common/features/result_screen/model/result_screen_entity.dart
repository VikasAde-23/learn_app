import 'package:clean_framework/clean_framework.dart';

class ResultScreenEntity extends Entity {
  final String email;
  final String password;

  ResultScreenEntity({
    List<EntityFailure> errors = const [],

    this.email = '',
    this.password = '',
  });
  @override 
  List<Object?> get props => [];

  @override 
  ResultScreenEntity merge({
    List<EntityFailure>? errors,

    String? email,
    String? password,
  }) {
    return ResultScreenEntity(
      errors: errors ?? this.errors,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}
