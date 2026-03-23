import 'package:clean_framework/clean_framework.dart';

class ResultScreenViewModel extends ViewModel {
  final String email;
  final String password;

  ResultScreenViewModel({
    required this.email,
    required this.password,
  });
  @override
  List<Object?> get props => [];
} 