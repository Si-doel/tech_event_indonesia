import '../../domain/entities/event.dart';

class EventModel extends Event {
  const EventModel({
    required super.id,
    required super.title,
    required super.category,
    required super.price,
    required super.status,
    required super.date,
    required super.location,
    required super.image,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      price: json['price'] ?? '',
      status: json['status'] ?? '',
      date: json['date'] ?? '',
      location: json['location'] ?? '',
      image: json['image'] ?? '',
    );
  }

  factory EventModel.fromEntity(Event event) {
    return EventModel(
      id: event.id,
      title: event.title,
      category: event.category,
      price: event.price,
      status: event.status,
      date: event.date,
      location: event.location,
      image: event.image,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'price': price,
      'status': status,
      'date': date,
      'location': location,
      'image': image,
    };
  }
}
