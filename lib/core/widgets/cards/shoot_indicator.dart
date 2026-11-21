// import 'package:flutter/material.dart';
// import '../models/calendar_event.dart';

// class EventIndicator extends StatelessWidget {
//   final List<CalendarEvent> events;

//   const EventIndicator({
//     super.key,
//     required this.events,
//   });

//   @override
//   Widget build(BuildContext context) {
//     if (events.isEmpty) {
//       return const SizedBox.shrink();
//     }

//     return Wrap(
//       alignment: WrapAlignment.center,
//       spacing: 2,
//       children: events.take(3).map((event) {
//         return Container(
//           width: 5,
//           height: 5,
//           decoration: BoxDecoration(
//             color: event.color,
//             shape: BoxShape.circle,
//           ),
//         );
//       }).toList(),
//     );
//   }
// }