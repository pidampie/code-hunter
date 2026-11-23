import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Alias tipe data agar aman saat proses salin-tempel
typedef ChallengeData = Map<String, dynamic>;

class GlobalState {
  static final GlobalState instance = GlobalState._internal();
  GlobalState._internal();

  late SharedPreferences prefs;

  // Data ekonomi dan kepemilikan karakter
  int playerCoins = 1500;
  List<String> unlockedHeroes = ['STEVIE'];

  // Karakter aktif yang digunakan pada menu dan arena permainan
  String selectedHeroName = 'STEVIE';
  String selectedHeroAsset = 'assets/images/player/char_1.png';

  // Penghitung jawaban kuis benar beruntun untuk misi harian
  int quizStreak = 0;

  // Path aset khusus Flame Engine (tanpa awalan 'assets/images/')
  String get selectedHeroFlameAsset =>
      selectedHeroAsset.replaceFirst('assets/images/', '');

  // Daftar Misi Harian (status: 0 = berlangsung, 1 = siap klaim, 2 = sudah diklaim)
  final List<ChallengeData> challenges = [
    {
      'title': 'Literasi Algoritma',
      'desc': 'Selesaikan pembacaan 1 modul materi pemrograman dasar hari ini.',
      'reward': 50,
      'current_progress': 0,
      'max_progress': 1,
      'status': 0,
      'color': const Color(0xFFF59E0B),
      'icon': Icons.menu_book_rounded,
    },
    {
      'title': 'Ketuntasan Level 3',
      'desc': 'Selesaikan arena Level 3 tanpa kehilangan seluruh nyawa.',
      'reward': 100,
      'current_progress': 0,
      'max_progress': 1,
      'status': 0,
      'color': const Color(0xFF3B82F6),
      'icon': Icons.flag_rounded,
    },
    {
      'title': 'Konsistensi Logika',
      'desc': 'Jawab 5 soal evaluasi kuis secara beruntun dengan benar.',
      'reward': 150,
      'current_progress': 0,
      'max_progress': 5,
      'status': 0,
      'color': const Color(0xFF8B5CF6),
      'icon': Icons.psychology_rounded,
    },
    {
      'title': 'Kehadiran Harian',
      'desc': 'Akses sesi pembelajaran pada aplikasi Code Hunter.',
      'reward': 20,
      'current_progress': 1,
      'max_progress': 1,
      'status': 1,
      'color': const Color(0xFF10B981),
      'icon': Icons.verified_user_rounded,
    },
  ];

  // =========================================================
  // INISIALISASI PENYIMPANAN LOKAL
  // =========================================================
  Future<void> init() async {
    prefs = await SharedPreferences.getInstance();

    playerCoins = prefs.getInt('playerCoins') ?? 1500;
    unlockedHeroes = prefs.getStringList('unlockedHeroes') ?? ['STEVIE'];
    selectedHeroName = prefs.getString('selectedHeroName') ?? 'STEVIE';
    selectedHeroAsset =
        prefs.getString('selectedHeroAsset') ??
        'assets/images/player/char_1.png';
    quizStreak = prefs.getInt('quizStreak') ?? 0;

    final String? challengesData = prefs.getString('challengesData');
    if (challengesData != null) {
      final List<dynamic> decoded = jsonDecode(challengesData);
      for (int i = 0; i < decoded.length; i++) {
        if (i < challenges.length) {
          challenges[i]['current_progress'] = decoded[i]['current_progress'];
          challenges[i]['status'] = decoded[i]['status'];
        }
      }
    }
  }

  // =========================================================
  // TRANSAKSI KOIN DAN KARAKTER
  // =========================================================
  bool spendCoins(int amount) {
    if (playerCoins >= amount) {
      playerCoins -= amount;
      prefs.setInt('playerCoins', playerCoins);
      return true;
    }
    return false;
  }

  void addCoins(int amount) {
    playerCoins += amount;
    prefs.setInt('playerCoins', playerCoins);
  }

  void unlockHero(String heroName) {
    if (!unlockedHeroes.contains(heroName)) {
      unlockedHeroes.add(heroName);
      prefs.setStringList('unlockedHeroes', unlockedHeroes);
    }
  }

  bool isHeroUnlocked(String heroName) {
    return unlockedHeroes.contains(heroName);
  }

  void equipHero(String heroName, String assetPath) {
    selectedHeroName = heroName;
    selectedHeroAsset = assetPath;
    prefs.setString('selectedHeroName', heroName);
    prefs.setString('selectedHeroAsset', assetPath);
  }

  // =========================================================
  // OTOMATISASI PROGRES MISI HARIAN
  // =========================================================

  // Dipanggil saat siswa selesai membaca modul di materi_screen.dart
  void recordModuleCompleted() {
    final challenge = challenges[0];
    if ((challenge['status'] as int) == 0) {
      challenge['current_progress'] = 1;
      challenge['status'] = 1;
      saveChallenges();
    }
  }

  // Dipanggil saat siswa menuntaskan level di game_screen.dart
  void recordLevelCompleted(int levelNumber, {required int remainingLives}) {
    final challenge = challenges[1];
    if (levelNumber == 3 &&
        remainingLives > 0 &&
        (challenge['status'] as int) == 0) {
      challenge['current_progress'] = 1;
      challenge['status'] = 1;
      saveChallenges();
    }
  }

  // Dipanggil setiap kali siswa menjawab kuis musuh di game_screen.dart
  void recordQuizAnswer(bool isCorrect) {
    final challenge = challenges[2];
    final int maxTarget = challenge['max_progress'] as int;

    if (isCorrect) {
      quizStreak++;
      prefs.setInt('quizStreak', quizStreak);

      if ((challenge['status'] as int) == 0) {
        final int progress = quizStreak > maxTarget ? maxTarget : quizStreak;
        challenge['current_progress'] = progress;
        if (progress >= maxTarget) {
          challenge['status'] = 1;
        }
        saveChallenges();
      }
    } else {
      quizStreak = 0;
      prefs.setInt('quizStreak', 0);

      if ((challenge['status'] as int) == 0) {
        challenge['current_progress'] = 0;
        saveChallenges();
      }
    }
  }

  void saveChallenges() {
    final List<ChallengeData> dataToSave = challenges
        .map(
          (c) => {
            'current_progress': c['current_progress'] as int,
            'status': c['status'] as int,
          },
        )
        .toList();
    prefs.setString('challengesData', jsonEncode(dataToSave));
  }
}
