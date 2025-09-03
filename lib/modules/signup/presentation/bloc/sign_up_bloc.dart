import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/core/datasourse/local/shared_prefrences_helper.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/models/auth/user_model.dart';
import 'package:graduation_project/modules/signup/data/models/user_entity.dart';

import '../../data/repository/sign_up_repository.dart';

part 'sign_up_event.dart';

part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final SignUpRepository repository;

  SignUpBloc(this.repository) : super(SignUpInitial()) {
    on<SignUpUserEvent>(_signUp);
  }

  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController nationalNumberController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController reportsController = TextEditingController();
  DateTime selectedDate = DateTime.now();

  TextEditingController dateController = TextEditingController();

  String? selectedGender = 'male';
  String? imagePath;

  FutureOr<void> _signUp(
      SignUpUserEvent event, Emitter<SignUpState> emit) async {
    // print("hello word");

    emit(SignUpLoadingState());
    try {
      UserModel response = await repository.signUp(event.userEntity);
      print(response.data?.user?.phone);
      print(response.data?.user?.fullName);
      print(response.data?.token);
      print(response.message);
      SharedPreferencesHelper.login(user: response);
      Get.find<AppController>().user = response.data?.user ?? User();
      emit(SignUpSuccessState());
    } on CustomErrorException catch (e) {
      print(e.message);
      emit(SignUpErrorState(e.message));
    } catch (e) {
      print(e.toString());
      emit(SignUpErrorState(e.toString()));
    }
  }
}
