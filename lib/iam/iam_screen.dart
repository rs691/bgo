import 'package:flutter/material.dart';
import 'iam_service.dart';

class IamScreen extends StatefulWidget {
  const IamScreen({super.key});

  @override
  State<IamScreen> createState() => _IamScreenState();
}

class _IamScreenState extends State<IamScreen> {
  final IamService _iamService = IamService();
  final TextEditingController _eventController = TextEditingController();

  @override
  void dispose() {
    _eventController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('In-App Messaging')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'IAM Integration Notes:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '• Campaigns display when Firebase decides they should.\n'
              '• Content is configured completely in the Firebase Console.\n'
              '• The SDK automatically listens for app opens and handles message rendering.\n'
              '• You can manually trigger analytics events to test event-based campaigns.',
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _eventController,
              decoration: const InputDecoration(
                labelText: 'Event Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final eventName = _eventController.text.trim();
                if (eventName.isNotEmpty) {
                  _iamService.triggerEvent(eventName);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Triggered event: $eventName')),
                  );
                }
              },
              child: const Text('Trigger Event'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                _iamService.setMessagesSuppressed(true);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Messages Suppressed')),
                );
              },
              child: const Text('Suppress Messages'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                _iamService.setMessagesSuppressed(false);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Messages Unsuppressed')),
                );
              },
              child: const Text('Unsuppress Messages'),
            ),
          ],
        ),
      ),
    );
  }
}
