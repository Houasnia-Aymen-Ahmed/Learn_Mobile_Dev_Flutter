import 'package:flutter/material.dart';
import '../models/journal_entry.dart';
import '../services/storage_service.dart';
import '../services/api_service.dart';
import 'detail_screen.dart';
import 'lifecycle_demo.dart';
import 'navigation_patterns_demo.dart';
import 'data_persistence_demo.dart';
import 'network_states_demo.dart';
import 'performance_demo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StorageService _storageService = StorageService();
  final ApiService _apiService = ApiService();
  List<JournalEntry> _entries = [];
  bool _isLoading = true;
  String _quoteOfTheDay = 'Loading quote...';

  @override
  void initState() {
    super.initState();
    _loadEntries();
    _loadQuote();
  }

  Future<void> _loadEntries() async {
    final entries = await _storageService.loadEntries();
    setState(() {
      _entries = entries;
      _isLoading = false;
    });
  }

  Future<void> _loadQuote() async {
    final quote = await _apiService.fetchQuoteOfTheDay();
    setState(() {
      _quoteOfTheDay = quote;
    });
  }

  Future<void> _saveEntries() async {
    await _storageService.saveEntries(_entries);
  }

  void _navigateToDetail(JournalEntry? entry) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(entry: entry)),
    );

    if (result != null && result is JournalEntry) {
      setState(() {
        final index = _entries.indexWhere((e) => e.id == result.id);
        if (index != -1) {
          _entries[index] = result;
        } else {
          _entries.add(result);
        }
      });
      await _saveEntries();
    }
  }

  void _deleteEntry(String id) async {
    setState(() {
      _entries.removeWhere((e) => e.id == id);
    });
    await _saveEntries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mobile Dev Fundamentals')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Course Demos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Mobile Development Concepts',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Journal App'),
              subtitle: const Text('Integrated example'),
              onTap: () => Navigator.pop(context),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Concept Demos',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.refresh),
              title: const Text('Day 1: Lifecycle'),
              subtitle: const Text('App states & process management'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LifecycleDemo(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.navigation),
              title: const Text('Day 2: Navigation'),
              subtitle: const Text('Stack, Tab, Drawer patterns'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NavigationPatternsDemo(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.storage),
              title: const Text('Day 3: Data Persistence'),
              subtitle: const Text('Local storage & state'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DataPersistenceDemo(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.cloud),
              title: const Text('Day 4: Network States'),
              subtitle: const Text('Offline handling & caching'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NetworkStatesDemo(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.speed),
              title: const Text('Day 5: Performance'),
              subtitle: const Text('Optimization & builds'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PerformanceDemo(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Quote of the Day Card
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quote of the Day',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _quoteOfTheDay,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
          // Journal Entries List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _entries.isEmpty
                ? const Center(
                    child: Text(
                      'No entries yet.\nTap + to create one!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: _entries.length,
                    itemBuilder: (context, index) {
                      final entry = _entries[index];
                      return Dismissible(
                        key: Key(entry.id),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 16),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        direction: DismissDirection.endToStart,
                        onDismissed: (_) => _deleteEntry(entry.id),
                        child: ListTile(
                          title: Text(entry.title),
                          subtitle: Text(entry.date.toString().split(' ')[0]),
                          onTap: () => _navigateToDetail(entry),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToDetail(null),
        child: const Icon(Icons.add),
      ),
    );
  }
}
