import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app_themes/themes_view.dart';
import '../bloc/sign_up_bloc.dart';

class GenderWidget extends StatefulWidget {
  const GenderWidget({super.key});

  @override
  State<GenderWidget> createState() => _GenderWidgetState();
}

class _GenderWidgetState extends State<GenderWidget> {
  @override
  Widget build(BuildContext context) {
    SignUpBloc bloc=context.read<SignUpBloc>();

    return Container(
      height: 50.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Themes.lightThemeColor)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Gender ',
              style:
              TextStyle(color: Colors.grey, fontSize: 15),
            ),
            Row(
              children: [
                 Radio(
                    value: 'male',
                    groupValue: bloc.selectedGender,
                    onChanged: (value) {
                      bloc.selectedGender=value.toString();
                      setState(() {

                      });
                    },
                    fillColor: WidgetStateProperty.all(
                        Themes.lightThemeColor),

                ),
                const Text(
                  'Male',
                ),

                     Radio(
                    value: 'female',

                       groupValue: bloc.selectedGender,
                    // groupValue: bloc.selectedGender.value,
                    onChanged: (value) {
                      bloc.selectedGender=value.toString();
setState(() {

});
                    },
                    fillColor: WidgetStateProperty.all(
                        Themes.lightThemeColor),

                ),
                const Text(
                  'Female',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
