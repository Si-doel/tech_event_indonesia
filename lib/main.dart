import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Post API
import 'data/datasources/post_local_data_source.dart';
import 'data/datasources/post_remote_data_source.dart';
import 'data/repositories/post_repository_impl.dart';
import 'presentation/providers/post_provider.dart';

// Event
import 'data/datasources/event_local_data_source.dart';
import 'data/models/event_model.dart';
import 'data/repositories/event_repository_impl.dart';
import 'domain/usecases/get_events.dart';
import 'domain/usecases/add_event.dart';
import 'domain/usecases/update_event.dart';
import 'domain/usecases/delete_event.dart';
import 'presentation/providers/event_provider.dart';
import 'presentation/screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Post API
  final postLocalDataSource = PostLocalDataSource();

  final postRepository = PostRepositoryImpl(
    remote: PostRemoteDataSource(),
    local: postLocalDataSource,
  );

  // Inisialisasi Event Local Storage
  final eventLocalDataSource = EventLocalDataSource();

  // Data awal Event
  final existingEvents = await eventLocalDataSource.getEvents();

  if (existingEvents.isEmpty) {
    await eventLocalDataSource.saveEvents([
      const EventModel(
        id: '1',
        title: 'Seminar Teknologi AI 2026',
        category: 'Seminar',
        price: 'Gratis',
        status: 'Pendaftaran Dibuka',
        date: '25 November 2026',
        location: 'Auditorium Kampus',
        image: 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800',
      ),
      const EventModel(
        id: '2',
        title: 'Workshop UI/UX Design',
        category: 'Workshop',
        price: 'Rp50.000',
        status: 'Berbayar',
        date: '28 November 2026',
        location: 'Lab Komputer',
        image: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800',
      ),
      const EventModel(
        id: '3',
        title: 'TechTalk Cyber Security',
        category: 'Talkshow',
        price: 'Gratis',
        status: 'Pendaftaran Dibuka',
        date: '5 Desember 2026',
        location: 'Ruang Seminar',
        image: 'https://images.unsplash.com/photo-1516321165247-4aa89a48be28?w=800',
      ),
    ]);
  }

  // Inisialisasi Event Repository dan Use Cases
  final eventRepository = EventRepositoryImpl(
    localDataSource: eventLocalDataSource,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PostProvider(
            repository: postRepository,
            localDataSource: postLocalDataSource,
          )..initialize(),
        ),

        ChangeNotifierProvider(
          create: (_) => EventProvider(
            getEventsUseCase: GetEvents(eventRepository),
            addEventUseCase: AddEvent(eventRepository),
            updateEventUseCase: UpdateEvent(eventRepository),
            deleteEventUseCase: DeleteEvent(eventRepository),
          )..loadEvents(),
        ),
      ],
      child: const TechEventApp(),
    ),
  );
}

class TechEventApp extends StatelessWidget {
  const TechEventApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TechEvent Indonesia',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6558D3)),
      ),
      home: const HomeScreen(),
    );
  }
}
