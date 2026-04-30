import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'fcm_service.dart';

class FcmScreen extends StatefulWidget {
  const FcmScreen({super.key});

  @override
  State<FcmScreen> createState() => _FcmScreenState();
}

class _FcmScreenState extends State<FcmScreen> {
  final FcmService _fcmService = FcmService();

  @override
  void initState() {
    super.initState();
    _fcmService.addListener(_onFcmUpdate);
  }

  @override
  void dispose() {
    _fcmService.removeListener(_onFcmUpdate);
    super.dispose();
  }

  void _onFcmUpdate() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FCM Test')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => _fcmService.initialize(),
              child: const Text('Request Permission (Android 13+)'),
            ),
            const SizedBox(height: 16),
            const Text(
              'FCM Token:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SelectableText(
                    _fcmService.token ?? 'Token not available',
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: _fcmService.token == null
                      ? null
                      : () {
                          Clipboard.setData(
                            ClipboardData(text: _fcmService.token!),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Token copied to clipboard'),
                            ),
                          );
                        },
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => _fcmService.toggleTestTopic(),
              child: Text(
                _fcmService.isSubscribedToTestTopic
                    ? 'Unsubscribe from "test_topic"'
                    : 'Subscribe to "test_topic"',
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Last Received Data Payload:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.grey[900],
              child: SelectableText(
                _fcmService.lastMessagePayload ?? 'No messages received yet',
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
