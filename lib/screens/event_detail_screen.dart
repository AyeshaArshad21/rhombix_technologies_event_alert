import 'package:event_alert/model/event_model.dart';
import 'package:event_alert/services/notification_service.dart';
import 'package:event_alert/utils/reminder_extension.dart';
import 'package:event_alert/widgets/reminder_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// class EventDetailScreen extends StatelessWidget {
//   final EventModel event;
//   const EventDetailScreen({
//     super.key,
//     required this.event,
//     });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade300,
//       body: Center(
//         child: Container(
//           height: 250,
//           width: 300,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(22)
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // ------ description
//               Text(event.description,
//                style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold
//               ),
//               ),

//               SizedBox(height: 10),

//               // ----------- date
//               Text("Date: ${event.date}",
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600
//               ),
//               ),
//               Text("Category: ${event.category}",
//                style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600
//               ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class EventDetailScreen extends StatelessWidget {
  final EventModel event;

  const EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        title: Text("Event Details",
        style: TextStyle(
          fontWeight: FontWeight.bold
        ),
        ),
        backgroundColor: Colors.grey.shade300,
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 40.h),
          width: 330.w,
          height: 400.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22.r),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                event.description,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 15.h),

              Row(
                children: [
                  Icon(Icons.calendar_today),
                  SizedBox(width: 8.w),
                  Text("Date: ${event.date}"),
                ],
              ),

              Row(
                children: [
                  Icon(Icons.access_time),
                  SizedBox(width: 8.w),
                  Text("Time: ${event.time}"),
                ],
              ),

              Row(
                children: [
                  Icon(Icons.location_on),
                  SizedBox(width: 8.w),
                  Text("Location: ${event.location}"),
                ],
              ),

              Row(
                children: [
                  Icon(Icons.category),
                  SizedBox(width: 8.w),
                  Text("Category: ${event.category}"),
                ],
              ),

              SizedBox(height: 20.h),

              ElevatedButton.icon(
                icon: Icon(Icons.notifications),
                label: Text("Set Reminder"),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (_) {
                      return ReminderBottomSheet(
                        onSelected: (option) async {
                          final reminderTime = event.date.subtract(
                            option.duration,
                          );

                          if (reminderTime.isBefore(DateTime.now())) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Invalid reminder time")),
                            );

                            return;
                          }

                          await NotificationService.scheduleReminder(
                            title: "Event Reminder",
                            body: event.description,
                            scheduledDate: reminderTime,
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Reminder set ${option.label}"),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
