import 'package:flutter/material.dart';
import 'dart:async';

/// Demo screen showing performance concepts
/// Demonstrates Day 5 concept: Mobile performance optimization
class PerformanceDemo extends StatefulWidget {
  const PerformanceDemo({super.key});

  @override
  State<PerformanceDemo> createState() => _PerformanceDemoState();
}

class _PerformanceDemoState extends State<PerformanceDemo> {
  int _fps = 60;
  Timer? _fpsTimer;

  @override
  void initState() {
    super.initState();
    _startFPSMonitoring();
  }

  @override
  void dispose() {
    _fpsTimer?.cancel();
    super.dispose();
  }

  void _startFPSMonitoring() {
    // Simplified FPS simulation
    _fpsTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (mounted) {
        setState(() {
          _fps = 58 + (DateTime.now().millisecond % 4);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Performance Demo')),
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
                    'Mobile Performance Fundamentals',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Mobile devices have limited CPU, GPU, battery, and memory. '
                    'Target: 60 FPS (16ms per frame). Optimize: heavy work off UI thread, '
                    'compress images, cache data, avoid memory leaks.',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // FPS Monitor
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.speed,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Frame Rate Monitor',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: _fps >= 55
                          ? Colors.green.shade50
                          : Colors.red.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _fps >= 55 ? Colors.green : Colors.red,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '$_fps FPS',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: _fps >= 55 ? Colors.green : Colors.red,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _fps >= 55 ? 'Smooth' : 'Janky!',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Target: 60 FPS (16ms per frame). Below 55 FPS feels laggy.',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Build types comparison
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Debug vs Release Builds',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildBuildComparison(),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Performance tips
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Common Performance Issues',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildPerformanceTip(
                    '1. Slow UI Thread',
                    'Heavy work blocks rendering',
                    'Move to background thread',
                    Icons.warning,
                    Colors.red,
                  ),
                  const Divider(),
                  _buildPerformanceTip(
                    '2. Large Images',
                    'Wastes memory and bandwidth',
                    'Resize, compress, use WebP',
                    Icons.image,
                    Colors.orange,
                  ),
                  const Divider(),
                  _buildPerformanceTip(
                    '3. Memory Leaks',
                    'Objects not released',
                    'Dispose controllers, cancel timers',
                    Icons.memory,
                    Colors.purple,
                  ),
                  const Divider(),
                  _buildPerformanceTip(
                    '4. Excessive Rebuilds',
                    'UI rebuilds too often',
                    'Use const widgets',
                    Icons.refresh,
                    Colors.blue,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Optimization techniques
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Optimization Techniques',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildOptimizationTechnique(
                    'Tree Shaking',
                    'Removes unused code from final build',
                    'Automatic in release builds',
                  ),
                  const Divider(),
                  _buildOptimizationTechnique(
                    'Obfuscation',
                    'Renames code to prevent reverse-engineering',
                    'flutter build --obfuscate',
                  ),
                  const Divider(),
                  _buildOptimizationTechnique(
                    'Asset Compression',
                    'Reduces image and font file sizes',
                    'Use WebP, subset fonts',
                  ),
                  const Divider(),
                  _buildOptimizationTechnique(
                    'Code Splitting',
                    'Load features on-demand',
                    'Deferred loading (advanced)',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBuildComparison() {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      columnWidths: const {
        0: FlexColumnWidth(1),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(color: Colors.grey.shade100),
          children: const [
            Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                'Aspect',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                'Debug',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                'Release',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ],
        ),
        _buildTableRow('Compilation', 'JIT', 'AOT'),
        _buildTableRow('Speed', 'Slow', 'Fast'),
        _buildTableRow('Size', '~50MB', '~20MB'),
        _buildTableRow('Hot Reload', '✅', '❌'),
      ],
    );
  }

  TableRow _buildTableRow(String aspect, String debug, String release) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text(aspect, style: const TextStyle(fontSize: 11)),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text(debug, style: const TextStyle(fontSize: 11)),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Text(release, style: const TextStyle(fontSize: 11)),
        ),
      ],
    );
  }

  Widget _buildPerformanceTip(
    String title,
    String problem,
    String solution,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text('Problem: $problem', style: const TextStyle(fontSize: 12)),
                Text(
                  'Solution: $solution',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptimizationTechnique(
    String name,
    String description,
    String howTo,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Text(description, style: const TextStyle(fontSize: 12)),
          Text(
            'How: $howTo',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
