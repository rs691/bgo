import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Harness Home')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          Text(
            'Test Checklist',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          ListTile(
            leading: Icon(Icons.check_box_outline_blank),
            title: Text('Test FCM foreground messages'),
          ),
          ListTile(
            leading: Icon(Icons.check_box_outline_blank),
            title: Text('Test FCM background messages (via Console)'),
          ),
          ListTile(
            leading: Icon(Icons.check_box_outline_blank),
            title: Text('Test In-App Messaging (trigger event)'),
          ),
          ListTile(
            leading: Icon(Icons.check_box_outline_blank),
            title: Text('Test Play Games Sign-In'),
          ),
          ListTile(
            leading: Icon(Icons.check_box_outline_blank),
            title: Text('Test Play Games Leaderboard Submit'),
          ),
          ListTile(
            leading: Icon(Icons.check_box_outline_blank),
            title: Text('Test Play Games Achievement Unlock'),
          ),
          Divider(height: 40),
          Text(
            'App Info',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text('Package Name: com.bgo.play_firebase_harness'),
          Text('Build Flavor: Default/Debug'),
        ],
      ),
    );
  }
}
