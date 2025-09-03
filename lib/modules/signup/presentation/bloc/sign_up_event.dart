part of 'sign_up_bloc.dart';

@immutable
sealed class SignUpEvent {}

class SignUpUserEvent extends SignUpEvent{
  final UserEntity userEntity;

  SignUpUserEvent(this.userEntity);
}
