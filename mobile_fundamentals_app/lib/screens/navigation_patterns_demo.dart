import 'package:flutter/material.dart';

/// Demo screen showing different navigation patterns
/// Demonstrates Day 2 concept: Mobile navigation patterns
class NavigationPatternsDemo extends StatelessWidget {
  const NavigationPatternsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navigation Patterns')),
      body: ListView(
        padding: const EdgeInsets.all(16),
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
                    'Mobile Navigation Patterns',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Mobile apps use different navigation than web (no URL bar!). '
                    'Common patterns: Stack (push/pop), Tabs (sections), Drawer (menu).',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Stack Navigation Demo
          _buildPatternCard(
            context,
            title: '1. Stack Navigation',
            description:
                'Screens stacked like cards. Push new screen on top, pop to go back. '
                'Most common pattern for hierarchical content.',
            example: 'List → Detail → Edit',
            icon: Icons.layers,
            onTap: () => _showStackDemo(context),
          ),

          // Tab Navigation Demo
          _buildPatternCard(
            context,
            title: '2. Tab Navigation',
            description:
                'Multiple top-level sections. Switch between them without losing state. '
                'Good for apps with 3-5 distinct features.',
            example: 'Home | Search | Profile',
            icon: Icons.tab,
            onTap: () => _showTabDemo(context),
          ),

          // Drawer Navigation Demo
          _buildPatternCard(
            context,
            title: '3. Drawer Navigation',
            description:
                'Side menu that slides in. Use for secondary features or many sections. '
                'Don\'t hide primary features here!',
            example: 'Inbox, Sent, Drafts, Settings',
            icon: Icons.menu,
            onTap: () => _showDrawerDemo(context),
          ),
        ],
      ),
    );
  }

  Widget _buildPatternCard(
    BuildContext context, {
    required String title,
    required String description,
    required String example,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
              const SizedBox(height: 8),
              Text(description, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'Example: $example',
                  style: const TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showStackDemo(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const _StackDemoScreen()),
    );
  }

  void _showTabDemo(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const _TabDemoScreen()),
    );
  }

  void _showDrawerDemo(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const _DrawerDemoScreen()),
    );
  }
}

// Stack Navigation Demo
class _StackDemoScreen extends StatelessWidget {
  const _StackDemoScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stack Demo - Level 1')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('This is Level 1', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const _StackLevel2Screen(),
                  ),
                );
              },
              child: const Text('Push Level 2'),
            ),
            const SizedBox(height: 8),
            const Text('Try: Push to Level 2, then use back button'),
          ],
        ),
      ),
    );
  }
}

class _StackLevel2Screen extends StatelessWidget {
  const _StackLevel2Screen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stack Demo - Level 2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('This is Level 2', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Pop (Go Back)'),
            ),
          ],
        ),
      ),
    );
  }
}

// Tab Navigation Demo
class _TabDemoScreen extends StatelessWidget {
  const _TabDemoScreen();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tab Demo'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.search), text: 'Search'),
              Tab(icon: Icon(Icons.person), text: 'Profile'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Text('Home Tab', style: TextStyle(fontSize: 20))),
            Center(child: Text('Search Tab', style: TextStyle(fontSize: 20))),
            Center(child: Text('Profile Tab', style: TextStyle(fontSize: 20))),
          ],
        ),
      ),
    );
  }
}

// Drawer Navigation Demo
class _DrawerDemoScreen extends StatelessWidget {
  const _DrawerDemoScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drawer Demo')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.teal),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.inbox),
              title: const Text('Inbox'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.send),
              title: const Text('Sent'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.drafts),
              title: const Text('Drafts'),
              onTap: () => Navigator.pop(context),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.menu, size: 64),
            SizedBox(height: 16),
            Text('Tap the menu icon (☰) to open drawer'),
          ],
        ),
      ),
    );
  }
}
