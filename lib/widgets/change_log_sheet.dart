import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/change_log.dart';

class ChangeLogSheet extends StatelessWidget {
  final Stream<List<ChangeLog>> logsStream;
  final String title;

  const ChangeLogSheet({
    super.key,
    required this.logsStream,
    required this.title,
  });

  static void show(
    BuildContext context, {
    required Stream<List<ChangeLog>> logsStream,
    required String title,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) =>
          ChangeLogSheet(logsStream: logsStream, title: title),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (_, scrollCtrl) {
        return Column(children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 4),
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(children: [
              const Icon(Icons.history, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Change history — $title',
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, size: 20)),
            ]),
          ),
          const Divider(height: 1),

          // Logs list
          Expanded(
            child: StreamBuilder<List<ChangeLog>>(
              stream: logsStream,
              builder: (ctx, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final logs = snap.data ?? [];

                if (logs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.history_toggle_off,
                            size: 48, color: Colors.grey.shade300),
                        const SizedBox(height: 12),
                        Text('No changes recorded yet',
                            style:
                                TextStyle(color: Colors.grey.shade500)),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  controller: scrollCtrl,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 12),
                  itemCount: logs.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => _LogEntry(log: logs[i]),
                );
              },
            ),
          ),
        ]);
      },
    );
  }
}

class _LogEntry extends StatelessWidget {
  final ChangeLog log;
  const _LogEntry({required this.log});

  Color _actionColor() {
    switch (log.action) {
      case LogAction.created:
        return Colors.green.shade600;
      case LogAction.edited:
        return Colors.blue.shade600;
      case LogAction.deleted:
        return Colors.red.shade600;
    }
  }

  IconData _actionIcon() {
    switch (log.action) {
      case LogAction.created:
        return Icons.add_circle_outline;
      case LogAction.edited:
        return Icons.edit_outlined;
      case LogAction.deleted:
        return Icons.delete_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _actionColor();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2), width: 0.5),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Action + time
        Row(children: [
          Icon(_actionIcon(), color: color, size: 16),
          const SizedBox(width: 6),
          Text(
            log.actionLabel,
            style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 13),
          ),
          const Spacer(),
          Text(
            timeago.format(log.timestamp),
            style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
          ),
        ]),

        // Phone
        const SizedBox(height: 4),
        Text('By ${log.userPhone}',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),

        // Changes
        if (log.changes.isNotEmpty &&
            log.action == LogAction.edited) ...[
          const SizedBox(height: 10),
          ...log.changes.entries.map((e) {
            final from = e.value['from']?.toString() ?? '';
            final to = e.value['to']?.toString() ?? '';
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                  width: 100,
                  child: Text(e.key,
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.w500)),
                ),
                Expanded(
                  child: Row(children: [
                    Flexible(
                      child: Text(from,
                          style: TextStyle(
                              fontSize: 12,
                              color: Colors.red.shade700,
                              decoration: TextDecoration.lineThrough)),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      child: Icon(Icons.arrow_forward,
                          size: 11, color: Colors.grey),
                    ),
                    Flexible(
                      child: Text(to,
                          style: TextStyle(
                              fontSize: 12,
                              color: Colors.green.shade700,
                              fontWeight: FontWeight.w500)),
                    ),
                  ]),
                ),
              ]),
            );
          }),
        ],

        if (log.action == LogAction.created && log.changes.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: log.changes.entries.map((e) {
              return Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text('${e.key}: ${e.value}',
                    style: TextStyle(
                        fontSize: 11, color: Colors.green.shade800)),
              );
            }).toList(),
          ),
        ],
      ]),
    );
  }
}
