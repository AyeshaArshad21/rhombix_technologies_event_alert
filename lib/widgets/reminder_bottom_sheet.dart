import 'package:event_alert/utils/reminder_extension.dart';
import 'package:event_alert/utils/reminder_options.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class ReminderBottomSheet extends StatelessWidget {
  final Function(ReminderOption) onSelected;

  const ReminderBottomSheet({required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: ReminderOption.values.map((option) {
          return ListTile(
            title: Text(option.label),
            trailing: Icon(Icons.alarm),
            onTap: () {
              Navigator.pop(context);
              onSelected(option);
            },
          );
        }).toList(),
      ),
    );
  }
}
