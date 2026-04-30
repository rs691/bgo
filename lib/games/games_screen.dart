import 'package:flutter/material.dart';
import 'games_service.dart';

class GamesScreen extends StatefulWidget {
  const GamesScreen({super.key});

  @override
  State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  final GamesService _gamesService = GamesService();
  final TextEditingController _scoreController = TextEditingController(
    text: '100',
  );

  // Use const String.fromEnvironment to read --dart-define
  static const String leaderboardId = String.fromEnvironment(
    'LEADERBOARD_ID',
    defaultValue: 'PLACEHOLDER_LEADERBOARD_ID',
  );
  static const String achievementId = String.fromEnvironment(
    'ACHIEVEMENT_ID',
    defaultValue: 'PLACEHOLDER_ACHIEVEMENT_ID',
  );

  String _status = '';

  @override
  void dispose() {
    _scoreController.dispose();
    super.dispose();
  }

  void _setStatus(String status) {
    setState(() {
      _status = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Play Games')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () async {
                _setStatus('Signing in...');
                final result = await _gamesService.signIn();
                _setStatus(result);
              },
              child: const Text('Sign In'),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _scoreController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Score to submit',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () async {
                    final score = int.tryParse(_scoreController.text) ?? 0;
                    _setStatus('Submitting score $score...');
                    final result = await _gamesService.submitScore(
                      score,
                      leaderboardId,
                    );
                    _setStatus(result);
                  },
                  child: const Text('Submit Score'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                _setStatus('Unlocking achievement...');
                final result = await _gamesService.unlockAchievement(
                  achievementId,
                );
                _setStatus(result);
              },
              child: const Text('Unlock Test Achievement'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                _setStatus('Opening leaderboards UI...');
                final result = await _gamesService.showLeaderboards();
                _setStatus(result);
              },
              child: const Text('Show Leaderboards UI'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                _setStatus('Opening achievements UI...');
                final result = await _gamesService.showAchievements();
                _setStatus(result);
              },
              child: const Text('Show Achievements UI'),
            ),
            const SizedBox(height: 32),
            const Text(
              'Status / Error Text:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.grey[900],
              child: Text(
                _status.isEmpty ? 'Waiting for action...' : _status,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Configuration:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            SelectableText('Leaderboard ID: $leaderboardId'),
            SelectableText('Achievement ID: $achievementId'),
          ],
        ),
      ),
    );
  }
}
