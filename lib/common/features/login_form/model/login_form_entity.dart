import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/enums.dart';

class LoginFormEntity extends Entity {
  final String email;
  final String password;
  final bool isLoginSuccessful;
  final List<LoginUserEntity> users;
  final ServiceStatus serviceStatus;

  LoginFormEntity({
    List<EntityFailure> errors = const [],
    this.email = '',
    this.password = '',
    this.users = const [],
    this.isLoginSuccessful = false,
    this.serviceStatus = ServiceStatus.none,
  }) : super(errors: errors); 

  @override
  List<Object> get props => [];

  @override
  LoginFormEntity merge({
    List<EntityFailure>? errors,
    String? email,
    String? password,
    bool? isLoginSuccessful,
    List<LoginUserEntity>? users,
    ServiceStatus? serviceStatus,
  }) {
    return LoginFormEntity(
      errors: errors ?? this.errors,
      email: email ?? this.email,
      password: password ?? this.password,
      isLoginSuccessful: isLoginSuccessful ?? this.isLoginSuccessful,
      users: users ?? this.users,
      serviceStatus: serviceStatus ?? this.serviceStatus,
    );
  }
}

class LoginUserEntity extends Entity {
  final String email;
  final String password;

  LoginUserEntity({
    List<EntityFailure> errors = const [],
    this.email = '',
    this.password = '',
  }) : super(errors: errors);

  @override
  List<Object> get props => [];

  @override
  LoginUserEntity merge({
    List<EntityFailure>? errors,
    String? email,
    String? password,
  }) {
    return LoginUserEntity(
      errors: errors ?? this.errors,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}
