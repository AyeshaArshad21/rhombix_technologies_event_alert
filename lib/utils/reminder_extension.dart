import 'package:event_alert/utils/reminder_options.dart';

extension ReminderExtension on ReminderOption{
  String get label {
    switch(this){
      case ReminderOption.minutes20:
      return "20 minutes before";

      case ReminderOption.hour1:
      return "1 hour before";

      case ReminderOption.day1:
      return "1 day before";

    }
  }

  Duration get duration {
    switch (this){
      case ReminderOption.minutes20:
      return Duration(minutes: 20);

      case ReminderOption.hour1:
      return Duration(hours: 1);

      case ReminderOption.day1:
      return Duration(days: 1);

    }
  }
}
