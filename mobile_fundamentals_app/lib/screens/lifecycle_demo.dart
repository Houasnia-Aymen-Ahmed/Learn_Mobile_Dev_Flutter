import 'package:flutter/material.dart';

/// Demo screen showing app lifecycle states
/// Demonstrates Day 1 concept: Mobile app lifecycle
class LifecycleDemo extends StatefulWidget {
  const LifecycleDemo({super.key});

  @override
  State<LifecycleDemo> createState() => _LifecycleDemoState();
}

class _LifecycleDemoState extends State<LifecycleDemo>
    with WidgetsBindingObserver {
  String _currentState = 'Active (Foreground)';
  final List<String> _stateHistory = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _addToHistory('App started');
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _addToHistory(String event) {
    setState(() {
      _stateHistory.insert(
        0,
        '${DateTime.now().toString().substring(11, 19)} - $event',
      );
      if (_stateHistory.length > 10) {
        _stateHistory.removeLast();
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    setState(() {
      switch (state) {
        case AppLifecycleState.resumed:
          _currentState = 'Active (Foreground)';
          _addToHistory('App resumed');
          break;
        case AppLifecycleState.inactive:
          _currentState = 'Inactive (Transitioning)';
          _addToHistory('App inactive');
          break;
        case AppLifecycleState.paused:
          _currentState = 'Background';
          _addToHistory('App paused - SAVE STATE HERE!');
          break;
        case AppLifecycleState.detached:
          _currentState = 'Terminated';
          _addToHistory('App detached');
          break;
        case AppLifecycleState.hidden:
          _currentState = 'Hidden';
          _addToHistory('App hidden');
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lifecycle Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Concept explanation
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mobile App Lifecycle',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Mobile apps go through states: Active → Background → Suspended. '
                      'Your app can be killed at any time when in background. '
                      'Always save state when entering background!',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Current state display
            const Text(
              'Current App State:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _currentState,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),

            // Instructions
            const Card(
              child: Padding(
                padding: EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Try this:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text('1. Press the home button (or switch apps)'),
                    Text('2. Wait a few seconds'),
                    Text('3. Return to this app'),
                    Text('4. Observe the state changes below'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // State history
            const Text(
              'State History:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListView.builder(
                  itemCount: _stateHistory.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      dense: true,
                      leading: const Icon(Icons.circle, size: 8),
                      title: Text(
                        _stateHistory[index],
                        style: const TextStyle(fontSize: 13),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
