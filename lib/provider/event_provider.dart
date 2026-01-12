import 'package:event_alert/model/event_model.dart';
import 'package:flutter/material.dart';

class EventProvider extends ChangeNotifier{
  final List<EventModel> _allEvents = [
    EventModel(
      //title: "Tech Seminar", 
      description: "Flutter and Career Growth", 
      date: DateTime(2026, 1, 13),
      category: "Seminar", 
      id: 1, 
      time: '10:00 am', 
      location: 'Block A'),

    EventModel(
      //title: "Mid Term Exams", 
      id: 2,
    description: "Cultural Fest",
    date: DateTime(2026, 1, 16),
    time: "9:00 AM",
    location: "Main Ground",
    category: "Fest"),

    EventModel(
      //title: "Flutter Workshop", 
      description: "Hands-on Session", 
      date: DateTime(2026, 1, 20),
      category: "Workshop", 
      id: 3, 
      time: '2:00 pm', 
      location: 'Block R')
  ];

  String _selectedCategory = "Seminar";

  String get selectedCategory => _selectedCategory;

  List<String> get categories => 
  _allEvents.map((e) => e.category).toSet().toList();
       
  
  List<EventModel> get filteredEvents =>
      _allEvents.where((e) => e.category == _selectedCategory).toList();

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
  // List<EventModel> get events => _events;

}