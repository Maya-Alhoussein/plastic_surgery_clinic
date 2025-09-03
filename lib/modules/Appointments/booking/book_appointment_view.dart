import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/models/avilable_time_model.dart';
import 'package:graduation_project/modules/Appointments/booking/book_appointment_controller.dart';
import 'package:graduation_project/modules/landing_page/landing_page.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../app_themes/themes_view.dart';

class BookingAppointment extends StatefulWidget {
  const BookingAppointment({super.key});

  @override
  _BookingAppointmentState createState() => _BookingAppointmentState();
}

class _BookingAppointmentState extends State<BookingAppointment> {
  final BookingAppointmentController controller =
      Get.put(BookingAppointmentController());
  bool isLoadingTimes = false;
  bool isLoadingCreateReservation = false;
  String? selectedTime;
  List<Time> times = [];

  _getTimes(String date, List<int> treatmentIds) async {
    times.clear();
    setState(() {
      isLoadingTimes = true;
    });
    try {
      var queryParameters = {
        "date": date,
        for (int i = 0; i < treatmentIds.length; i++)
          'treatments[$i]': treatmentIds[i]
      };
      var response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        withAuthentication: true,
        url: Urls.getAvailableTime,
        queryParameter: queryParameters,
      );

      AvilableTimeModel model = AvilableTimeModel.fromJson(response);
      setState(() {
        times = model.data ?? [];
        isLoadingTimes = false;
      });
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          "error",
          e.message,
        );
      } else {
        print(e.toString());
      }

      setState(() {
        isLoadingTimes = false;
      });
    }
  }

  _createReservation(
      {required String? date,
      required String? from,
      required List<int>? treatmentIds}) async {
    if (date != null &&
        from != null &&
        treatmentIds != null &&
        treatmentIds.isNotEmpty) {
      print(date);
      print(from);
      print(treatmentIds);
      setState(() {
        isLoadingCreateReservation = true;
      });
      try {
        var response = await RequestsHelper.sendRequest(
          type: RequestType.post,
          withAuthentication: true,
          url: Urls.createReservation,
          data: {
            "treatments": treatmentIds,
            "date": date,
            "from": from,
            if (controller.noteController.text.isNotEmpty)
              "note": controller.noteController.text
          },
        );
        if (response["message"] == "success") {
          Get.offAll(const NavBar());
          print("hi");
          Get.snackbar("success", "you create reservation successfully");
        }

        setState(() {
          isLoadingCreateReservation = false;
        });
      } catch (e) {
        if (e is CustomErrorException) {
          Get.snackbar(
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            "error",
            e.message,
          );
        } else {
          print(e.toString());
        }

        setState(() {
          isLoadingCreateReservation = false;
        });
      }
    } else {
      Get.snackbar("obs..", "please choose all data");
    }
  }

  @override
  void initState() {
    times.clear();
    controller.fetchDropDownItems();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Book Appointment',
          style: TextStyle(
              color: Themes.lightThemeColor, fontSize: screenWidth * 0.05),
          textAlign: TextAlign.center,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          times.clear();
          controller.fetchDropDownItems();
        },
        child: ListView(
          children: [
            Obx(
              () => TableCalendar(
                calendarStyle: CalendarStyle(
                    todayDecoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Themes.lightThemeColor.withOpacity(0.5)),
                    selectedDecoration: BoxDecoration(
                        shape: BoxShape.circle, color: Themes.lightThemeColor)),
                availableGestures: AvailableGestures.all,
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
                firstDay: DateTime.now().add(const Duration(seconds: -1)),
                lastDay: DateTime.utc(2050, 12, 30),
                focusedDay: controller.selectedDate.value,
                selectedDayPredicate: (day) =>
                    isSameDay(day, controller.selectedDate.value),
                onDaySelected: (selectedDay, focusedDay) {
                  controller.onDaySelected(selectedDay, focusedDay);
                  if (controller.selectedTreatmentIds.isNotEmpty) {
                    _getTimes(
                        controller.selectedDate.value
                            .toString()
                            .split(" ")
                            .first,
                        controller.selectedTreatmentIds);
                  } else {
                    Get.snackbar("Please select treatment first", "");
                  }
                },
              ),
            ),
            Obx(
              () => Center(
                child: Text(
                    ' ${controller.selectedDate.value.toString().split(" ")[0]}'),
              ),
            ),
            SizedBox(height: 10.h),
            Obx(() {
              if (!controller.isLoading.value) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: controller.treatmentsInjection.map((item) {
                      return CheckboxListTile(
                        title: Text(item.name ?? ''),
                        value:
                            controller.selectedTreatmentIds.contains(item.id),
                        onChanged: (bool? selected) {
                          if (selected == true) {
                            controller.selectedTreatmentIds.add(item.id ?? 0);
                          } else {
                            controller.selectedTreatmentIds.remove(item.id);
                          }
                          _getTimes(
                            controller.selectedDate.value
                                .toString()
                                .split(" ")
                                .first,
                            controller.selectedTreatmentIds,
                          );
                        },
                      );
                    }).toList(),
                  ),
                );
              }
              return const Center(child: CircularProgressIndicator());
            }),
            SizedBox(height: 10.h),
            isLoadingTimes
                ? const Center(child: CircularProgressIndicator())
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GetBuilder<BookingAppointmentController>(
                      builder: (controller) => times.isEmpty
                          ? const Center(
                              child: Text('No Available time, sorry '))
                          : Center(
                              child: Wrap(
                                spacing: 8.0,
                                runSpacing: 8.0,
                                children: times.map((item) {
                                  String timeString =
                                      item.from ?? DateTime.now().toString();
                                  DateTime time = DateFormat("HH:mm:ss").parse(
                                      timeString); // Parse the time string
                                  String formattedTime =
                                      DateFormat("hh:mm a").format(time); //
                                  return ChoiceChip(
                                    label: Text(formattedTime),
                                    selected: selectedTime == item.from,
                                    onSelected: (selected) {
                                      setState(() {
                                        selectedTime = item.from;
                                      });
                                      print(selectedTime);
                                    },
                                  );
                                }).toList(),
                              ),
                            ),
                    ),
                  ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                child: TextFormField(
                  controller: controller.noteController,
                  decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.zero,
                          borderSide:
                              BorderSide(color: Themes.lightThemeColor)),
                      labelStyle: TextStyle(color: Colors.grey[400]),
                      labelText: "write your note here..."),
                  maxLines: 3,
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: isLoadingCreateReservation
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: () {
                        _createReservation(
                          treatmentIds: controller.selectedTreatmentIds,
                          date: controller.selectedDate.value
                              .toString()
                              .split(" ")
                              .first,
                          from: selectedTime,
                        );
                      },
                      child: const Text('Done'),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
