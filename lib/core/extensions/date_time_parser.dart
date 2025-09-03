import 'package:intl/intl.dart';

extension StringDateTimeParser on String {
  ///convert String-DateTime to formatted String,
  ///you can pass the desired format in `[dateFormat]` params if you like,
  ///the default format is yyyy/M/d
  String toFormatString({String? dateFormat}) {
    return DateFormat(dateFormat ?? 'yyyy/M/d')
        .format(DateTime.parse(this).toLocal());
  }
}
