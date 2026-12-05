import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/event_model.dart';

class EventLocalDataSource {
  static const String _eventsKey = 'tech_event_indonesia_events';

  Future<List<EventModel>> getEvents() async {
    final prefs = await SharedPreferences.getInstance();

    final String? eventsJson = prefs.getString(_eventsKey);

    if (eventsJson == null || eventsJson.isEmpty) {
      return [];
    }

    final List<dynamic> decodedData = jsonDecode(eventsJson);

    return decodedData
        .map((item) => EventModel.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<void> saveEvents(List<EventModel> events) async {
    final prefs = await SharedPreferences.getInstance();

    final String encodedData = jsonEncode(
      events.map((event) => event.toJson()).toList(),
    );

    await prefs.setString(_eventsKey, encodedData);
  }

  Future<void> addEvent(EventModel event) async {
    final events = await getEvents();

    events.add(event);

    await saveEvents(events);
  }

  Future<void> updateEvent(EventModel updatedEvent) async {
    final events = await getEvents();

    final index = events.indexWhere((event) => event.id == updatedEvent.id);

    if (index == -1) {
      throw Exception('Event tidak ditemukan.');
    }

    events[index] = updatedEvent;

    await saveEvents(events);
  }

  Future<void> deleteEvent(String id) async {
    final events = await getEvents();

    events.removeWhere((event) => event.id == id);

    await saveEvents(events);
  }
}
