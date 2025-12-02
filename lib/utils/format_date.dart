import 'package:intl/intl.dart';

String formatDate(String date) {
  final dt = DateTime.parse(date);
  return DateFormat('dd MMMM yyyy',).format(dt);
}
