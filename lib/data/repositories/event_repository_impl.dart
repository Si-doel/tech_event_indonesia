import '../../domain/entities/event.dart';
import '../../domain/repositories/event_repository.dart';
import '../datasources/event_local_data_source.dart';
import '../models/event_model.dart';

class EventRepositoryImpl implements EventRepository {
  final EventLocalDataSource localDataSource;

  EventRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Event>> getEvents() async {
    return await localDataSource.getEvents();
  }

  @override
  Future<void> addEvent(Event event) async {
    final model = EventModel.fromEntity(event);
    await localDataSource.addEvent(model);
  }

  @override
  Future<void> updateEvent(Event event) async {
    final model = EventModel.fromEntity(event);
    await localDataSource.updateEvent(model);
  }

  @override
  Future<void> deleteEvent(String id) async {
    await localDataSource.deleteEvent(id);
  }
}
