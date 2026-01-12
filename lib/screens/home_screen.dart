import 'package:event_alert/provider/event_provider.dart';
import 'package:event_alert/screens/event_detail_screen.dart';
import 'package:event_alert/widgets/category_bar.dart';
import 'package:event_alert/widgets/event_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final events = context.watch<EventProvider>().filteredEvents;

    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade300,
        title: Column(
          children: [
            Text(
              "College Alerts",
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold
              ),
              ),

   
          ],
        ),
          centerTitle: true,
          ),

      body: Column(
        children: [
          SizedBox(height: 10.h),
          
          // ----------- category bar
          Center(child: CategoryBar()), // top bar
          SizedBox(height: 10.h),
          Expanded(
            child: ListView.builder(
              itemCount: events.length,
              itemBuilder: (context, index) {
                return EventCard(
                  event: events[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            EventDetailScreen(event: events[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
