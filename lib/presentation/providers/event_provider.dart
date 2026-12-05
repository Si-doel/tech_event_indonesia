import 'package:flutter/foundation.dart';

import '../../domain/entities/event.dart';
import '../../domain/usecases/get_events.dart';
import '../../domain/usecases/add_event.dart';
import '../../domain/usecases/update_event.dart';
import '../../domain/usecases/delete_event.dart';

class EventProvider extends ChangeNotifier {
  final GetEvents getEventsUseCase;
  final AddEvent addEventUseCase;
  final UpdateEvent updateEventUseCase;
  final DeleteEvent deleteEventUseCase;

  EventProvider({
    required this.getEventsUseCase,
    required this.addEventUseCase,
    required this.updateEventUseCase,
    required this.deleteEventUseCase,
  });

  List<Event> _events = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Event> get events => List.unmodifiable(_events);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadEvents() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _events = await getEventsUseCase();
    } catch (e) {
      _errorMessage = 'Gagal memuat event: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addEvent(Event event) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await addEventUseCase(event);
      _events = await getEventsUseCase();
    } catch (e) {
      _errorMessage = 'Gagal menambahkan event: $e';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateEvent(Event event) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await updateEventUseCase(event);
      _events = await getEventsUseCase();
    } catch (e) {
      _errorMessage = 'Gagal memperbarui event: $e';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteEvent(String id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await deleteEventUseCase(id);
      _events = await getEventsUseCase();
    } catch (e) {
      _errorMessage = 'Gagal menghapus event: $e';
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
