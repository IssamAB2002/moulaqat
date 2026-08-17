import 'package:flutter/material.dart';

import '../../models/event_model.dart';
import '../../services/auth_service.dart';
import '../../services/event_service.dart';
import '../../utils/constants.dart';
import '../../app/routes.dart';

class EventPage extends StatelessWidget {
  const EventPage({
    super.key,
    this.eventId,
    this.initialEvent,
  });

  final String? eventId;
  final Event? initialEvent;

  @override
  Widget build(BuildContext context) {
    final effectiveId = eventId ?? initialEvent?.id;
    if (effectiveId == null) {
      return const Scaffold(
        body: Center(child: Text('Missing event id')),
      );
    }

    final service = EventService();

    return FutureBuilder<Event?>(
      future: initialEvent != null ? Future.value(initialEvent) : service.getEvent(effectiveId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        final event = snapshot.data;
        if (event == null) {
          return const Scaffold(body: Center(child: Text('Event not found')));
        }

        final currentUid = AuthService().currentUser?.uid;
        final canJoin = currentUid != null && !(event.attendees ?? const <String>[]).contains(currentUid);
        final date = event.date;
        final dateLabel =
            '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')} '
            '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: const Text('Event Details'),
            backgroundColor: AppColors.primary,
            actions: [
              IconButton(
                tooltip: 'Edit',
                icon: const Icon(Icons.edit),
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.editEvent, arguments: event);
                },
              ),
              IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline),
                onPressed: () async {
                  final ok = await showDialog<bool>(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text('Delete event?'),
                      content: const Text('This action cannot be undone.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(dialogContext, false),
                          child: const Text('Cancel'),
                        ),
                        ElevatedButton(
                          onPressed: () => Navigator.pop(dialogContext, true),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  );

                  if (ok != true) return;
                  await service.deleteEvent(event.id);
                  if (context.mounted) Navigator.pop(context);
                },
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                event.title,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('📍 ${event.location}', style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 4),
              Text('🗓️ $dateLabel', style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 12),
              if ((event.description ?? '').trim().isNotEmpty) ...[
                const Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(event.description!),
                const SizedBox(height: 12),
              ],
              const Text('Category', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(event.category),
              const SizedBox(height: 12),
              const Text('Attendees', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text('${(event.attendees ?? const <String>[]).length} going'),
              const SizedBox(height: 12),
              if ((event.supplies ?? const <String>[]).isNotEmpty) ...[
                const Text('Supplies', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                ...event.supplies!.map((s) => Text('• $s')),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: canJoin
                    ? () async {
                        await service.joinEvent(eventId: event.id, uid: currentUid);
                      }
                    : null,
                icon: const Icon(Icons.how_to_reg),
                label: Text(canJoin ? 'Join' : 'Joined'),
              ),
            ],
          ),
        );
      },
    );
  }
}
