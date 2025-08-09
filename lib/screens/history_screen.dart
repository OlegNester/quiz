import 'package:flutter/material.dart';
import '../data/local_storage_service.dart';
import '../data/models/quiz_result.dart';

class HistoryScreen extends StatefulWidget {
  static const route = '/history';
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final storage = LocalStorageService();
  late Future<List<QuizResult>> _future;

  @override
  void initState() {
    super.initState();
    _future = storage.readHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Історія результатів'),
        actions: [
          IconButton(
            onPressed: () async {
              await storage.clearHistory();
              if (!mounted) return;
              setState(() => _future = storage.readHistory());
            },
            icon: const Icon(Icons.delete_forever),
            tooltip: 'Очистити',
          )
        ],
      ),
      body: FutureBuilder<List<QuizResult>>(
        future: _future,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snap.data!;
          if (items.isEmpty) {
            return const Center(child: Text('Поки що немає збережених результатів'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final r = items[i];
              final percent = (r.correct / r.total * 100).round();
              return ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                tileColor: Theme.of(context).colorScheme.surface,
                leading: CircleAvatar(child: Text('$percent%')),
                title: Text('${r.correct} / ${r.total} правильних'),
                subtitle: Text(_format(r.date)),
              );
            },
          );
        },
      ),
    );
  }

  String _format(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year} '
          '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
}