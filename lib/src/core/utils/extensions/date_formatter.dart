// // date_formatter.dart
// import 'package:intl/intl.dart';

// class DateFormatter {
//   static String formatDate(dynamic dateInput, {String fallback = 'N/A'}) {
//     if (dateInput == null) return fallback;

//     try {
//       final DateTime date = dateInput is String
//           ? DateTime.parse(dateInput)
//           : (dateInput is DateTime ? dateInput : throw const FormatException());
//       return DateFormat('dd MMM, yy').format(date);
//     } catch (e) {
//       return fallback;
//     }
//   }

//   static String formatOneMoths(dynamic dateInput, {String fallback = 'N/A'}) {
//     if (dateInput == null) return fallback;

//     try {
//       final DateTime baseDate = dateInput is String
//           ? DateTime.parse(dateInput)
//           : (dateInput is DateTime ? dateInput : throw const FormatException());

//       final DateTime newDate = baseDate.add(
//         const Duration(days: 30),
//       ); // Add 30 days

//       return DateFormat('dd MMM, yyyy').format(newDate); // e.g., 04 AUG 2025
//     } catch (e) {
//       return fallback;
//     }
//   }

//   static String formatDefault(dynamic dateInput, {String fallback = 'N/A'}) {
//     if (dateInput == null) return fallback;

//     try {
//       final DateTime date = dateInput is String
//           ? DateTime.parse(dateInput)
//           : (dateInput is DateTime ? dateInput : throw const FormatException());
//       return DateFormat('dd MMM, yyyy').format(date);
//     } catch (e) {
//       return fallback;
//     }
//   }

//   static String formatFullMonth(dynamic dateInput, {String fallback = 'N/A'}) {
//     if (dateInput == null) return fallback;

//     try {
//       final DateTime date = dateInput is String
//           ? DateTime.parse(dateInput)
//           : (dateInput is DateTime ? dateInput : throw const FormatException());
//       return DateFormat('dd MMMM, yyyy').format(date);
//     } catch (e) {
//       return fallback;
//     }
//   }


//   static String formatDefaultOfUnitSection(dynamic dateInput, {String fallback = 'N/A'}) {
//     try {
//       final DateTime date = dateInput == null
//           ? DateTime.now()
//           : (dateInput is String
//           ? DateTime.parse(dateInput)
//           : (dateInput is DateTime
//           ? dateInput
//           : DateTime.now())); // fallback to now if invalid type

//       return DateFormat('dd MMM yyyy').format(date);
//     } catch (e) {
//       // return current date instead of fallback
//       return DateFormat('dd MMM yyyy').format(DateTime.now());
//     }
//   }

//   static int? calculateAge(dynamic dateInput) {
//     if (dateInput == null) return null;

//     try {
//       final DateTime birthDate = dateInput is String
//           ? DateTime.parse(dateInput)
//           : (dateInput is DateTime ? dateInput : throw const FormatException());

//       final DateTime today = DateTime.now();
//       int age = today.year - birthDate.year;

//       // Adjust if birthday hasn't occurred yet this year
//       if (today.month < birthDate.month ||
//           (today.month == birthDate.month && today.day < birthDate.day)) {
//         age--;
//       }

//       return age;
//     } catch (e) {
//       return null;
//     }
//   }

//   static String formatTime(dynamic dateInput, {String fallback = 'N/A'}) {
//     if (dateInput == null) return fallback;

//     try {
//       DateTime date;
//       if (dateInput is String) {
//         // Parse the string. If it has timezone info, DateTime.parse will respect it.
//         // If no timezone info, it defaults to local.
//         date = DateTime.parse(dateInput);
//       } else if (dateInput is DateTime) {
//         date = dateInput;
//       } else {
//         throw const FormatException('Invalid date input type');
//       }

//       // Convert the date to the device's local timezone.
//       // If 'date' is already local, toLocal() does nothing.
//       // If 'date' is UTC, toLocal() converts it to the device's local equivalent.
//       final DateTime deviceLocalTime = date.toLocal();

//       return DateFormat(
//         'h.mma',
//       ).format(deviceLocalTime).toLowerCase().replaceAll('.00', '');
//     } catch (e) {
//       print("Error formatting time to device local: $e"); // For debugging
//       return fallback;
//     }
//   }


//   static String formatToDeviceLocalTime(dynamic dateInput, {String fallback = 'N/A'}) {
//     if (dateInput == null) return fallback;

//     try {
//       DateTime date;
//       if (dateInput is String) {
//         // Parse the string. If it has timezone info, DateTime.parse will respect it.
//         // If no timezone info, it defaults to local.
//         date = DateTime.parse(dateInput);
//       } else if (dateInput is DateTime) {
//         date = dateInput;
//       } else {
//         throw const FormatException('Invalid date input type');
//       }

//       // Convert the date to the device's local timezone.
//       // If 'date' is already local, toLocal() does nothing.
//       // If 'date' is UTC, toLocal() converts it to the device's local equivalent.
//       final DateTime deviceLocalTime = date.toLocal();

//       return DateFormat(
//         'h.mma',
//       ).format(deviceLocalTime).toLowerCase().replaceAll('.00', '');
//     } catch (e) {
//       print("Error formatting time to device local: $e"); // For debugging
//       return fallback;
//     }
//   }

// }
