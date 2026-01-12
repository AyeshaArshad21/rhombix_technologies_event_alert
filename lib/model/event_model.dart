class EventModel {
  final int id;
  final String description;
  final DateTime date;
  final String time;
  final String location;
  final String category;

  EventModel({
    required this.id,
    required this.description,
    required this.date,
    required this.time,
    required this.location,
    required this.category,
  });
}
