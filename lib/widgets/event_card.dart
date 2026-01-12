import 'package:event_alert/model/event_model.dart';
import 'package:event_alert/utils/date_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EventCard extends StatelessWidget {
  final EventModel event;
  final VoidCallback onTap;
  const EventCard({
    super.key,
    required this.event,
    required this.onTap
    });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 28.h),
        child: Card(
          child: Column(
            children: [
              // ------------ title
              Text(event.description,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
              ),
        
              SizedBox(height: 6.h),
        
              // --------- date
              Text(
                formatDate(event.date),
              ),
        
              SizedBox(height: 6.h),
        
              // ---------- category
              Text(event.category,
              style: TextStyle(
                color: Colors.blue
              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}