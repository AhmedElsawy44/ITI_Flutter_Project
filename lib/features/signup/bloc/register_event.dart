import 'package:equatable/equatable.dart';

abstract class RegisterEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class RegisterEmailChanged extends RegisterEvent {
  final String email;
  RegisterEmailChanged(this.email);
  @override
  List<Object?> get props => [email];
}

class RegisterPasswordChanged extends RegisterEvent {
  final String password;
  RegisterPasswordChanged(this.password);
  @override
  List<Object?> get props => [password];
}

class ConfirmPasswordChanged extends RegisterEvent {
  final String confirmPassword;
  ConfirmPasswordChanged(this.confirmPassword);
  @override
  List<Object?> get props => [confirmPassword];
}

class FirstNameChanged extends RegisterEvent {
  final String firstName;
  FirstNameChanged(this.firstName);
  @override
  List<Object?> get props => [firstName];
}

class LastNameChanged extends RegisterEvent {
  final String lastName;
  LastNameChanged(this.lastName);
  @override
  List<Object?> get props => [lastName];
}

class PhoneChanged extends RegisterEvent {
  final String phone;
  PhoneChanged(this.phone);
  @override
  List<Object?> get props => [phone];
}

class RegisterSubmitted extends RegisterEvent {}
