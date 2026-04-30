import 'package:games_services/games_services.dart';

class GamesService {
  static final GamesService _instance = GamesService._internal();
  factory GamesService() => _instance;
  GamesService._internal();

  Future<String> signIn() async {
    try {
      final result = await GamesServices.signIn();
      return result ?? 'Sign-in completed (null returned)';
    } catch (e) {
      return 'Sign-in failed: $e';
    }
  }

  Future<String> submitScore(int score, String leaderboardId) async {
    try {
      final result = await GamesServices.submitScore(
        score: Score(androidLeaderboardID: leaderboardId, value: score),
      );
      return result ?? 'Score submitted successfully';
    } catch (e) {
      return 'Submit score failed: $e';
    }
  }

  Future<String> unlockAchievement(String achievementId) async {
    try {
      final result = await GamesServices.unlock(
        achievement: Achievement(androidID: achievementId),
      );
      return result ?? 'Achievement unlocked successfully';
    } catch (e) {
      return 'Unlock achievement failed: $e';
    }
  }

  Future<String> showLeaderboards() async {
    try {
      final result = await GamesServices.showLeaderboards();
      return result ?? 'Showing leaderboards';
    } catch (e) {
      return 'Show leaderboards failed: $e';
    }
  }

  Future<String> showAchievements() async {
    try {
      final result = await GamesServices.showAchievements();
      return result ?? 'Showing achievements';
    } catch (e) {
      return 'Show achievements failed: $e';
    }
  }
}
