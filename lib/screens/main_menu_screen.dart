import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'character_screen.dart';
import 'level_screen.dart';
import 'materi_screen.dart';
import 'setting_screen.dart';
import 'daily_challenge_screen.dart';
import 'profile_screen.dart';
import '../utils/global_state.dart';

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // Menggunakan List tanpa kurung siku agar tidak terpotong saat disalin
  final List _menuList = [
    {
      'title': 'Mulai Petualangan',
      'subtitle': 'Jelajahi peta level & kalahkan coding bug',
      'tag': 'LEVEL MAP',
      'icon': Icons.play_arrow_rounded,
      'color': const Color(0xFF3B82F6),
    },
    {
      'title': 'Pilih Karakter',
      'subtitle': 'Buka hero baru menggunakan koin emas',
      'tag': 'HEROES',
      'icon': Icons.shield_rounded,
      'color': const Color(0xFF10B981),
    },
    {
      'title': 'Materi Pembelajaran',
      'subtitle': 'Pelajari modul logika algoritma & ikuti kuis',
      'tag': '8 MODUL',
      'icon': Icons.menu_book_rounded,
      'color': const Color(0xFFF59E0B),
    },
    {
      'title': 'Tantangan Harian',
      'subtitle': 'Selesaikan misi harian & kumpulkan koin',
      'tag': 'DAILY QUEST',
      'icon': Icons.emoji_events_rounded,
      'color': const Color(0xFFEAB308),
    },
    {
      'title': 'Pengaturan Sistem',
      'subtitle': 'Sesuaikan volume suara, tema & teks',
      'tag': 'CONFIG',
      'icon': Icons.tune_rounded,
      'color': const Color(0xFF8B5CF6),
    },
    {
      'title': 'Keluar Dari Game',
      'subtitle': 'Tutup sesi petualangan Code Hunter',
      'tag': 'EXIT',
      'icon': Icons.power_settings_new_rounded,
      'color': const Color(0xFFEF4444),
    },
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.98, end: 1.02).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _onMenuSelected(int index) {
    switch (index) {
      case 0:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LevelScreen()),
        ).then((_) => setState(() {}));
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CharacterScreen()),
        ).then((_) => setState(() {}));
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const MateriScreen()),
        ).then((_) => setState(() {}));
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DailyChallengeScreen()),
        ).then((_) => setState(() {}));
        break;
      case 4:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SettingScreen()),
        ).then((_) => setState(() {}));
        break;
      case 5:
        _showExitConfirmationDialog();
        break;
    }
  }

  void _showExitConfirmationDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'KONFIRMASI KELUAR',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Color(0xFFEF4444),
          ),
        ),
        content: const Text(
          'Apakah kamu yakin ingin mengakhiri sesi petualangan Code Hunter?',
          style: TextStyle(
            color: Color(0xFF64748B),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'BATAL',
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              Navigator.pop(context);
              SystemNavigator.pop();
            },
            child: const Text(
              'KELUAR',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: GameSettings.instance,
      builder: (context, _) {
        final settings = GameSettings.instance;

        return Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/images/bg/bg_jungle.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(color: const Color(0xFF0F172A)),
              ),
              ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 3.0, sigmaY: 3.0),
                  child: Container(
                    color: const Color(0xFF0F172A).withOpacity(0.45),
                  ),
                ),
              ),
              SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: IntrinsicHeight(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32.0,
                                  vertical: 8.0,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => const ProfileScreen(),
                                        ),
                                      ).then((_) => setState(() {})),
                                      borderRadius: BorderRadius.circular(16),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.black.withOpacity(0.3),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          border: Border.all(
                                            color: Colors.white30,
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 32,
                                              height: 32,
                                              decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                    GlobalState.instance
                                                        .selectedHeroAsset,
                                                  ),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  settings.playerName
                                                      .toUpperCase(),
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w800,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                const Text(
                                                  'LIHAT PROFIL',
                                                  style: TextStyle(
                                                    fontSize: 9,
                                                    fontWeight: FontWeight.w700,
                                                    color: Color(0xFF38BDF8),
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.black.withOpacity(
                                              0.3,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                            border: Border.all(
                                              color: const Color(0xFFFDE68A)
                                                  .withOpacity(0.5),
                                              width: 1,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.monetization_on_rounded,
                                                color: Color(0xFFFCD34D),
                                                size: 16,
                                              ),
                                              const SizedBox(width: 8),
                                              Text(
                                                '${GlobalState.instance.playerCoins}',
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w900,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        InkWell(
                                          onTap: () => Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  const SettingScreen(),
                                            ),
                                          ).then((_) => setState(() {})),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          child: Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: Colors.black.withOpacity(
                                                0.3,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              border: Border.all(
                                                color: Colors.white30,
                                                width: 1,
                                              ),
                                            ),
                                            child: const Icon(
                                              Icons.settings_rounded,
                                              size: 18,
                                              color: Color(0xFFF59E0B),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              ScaleTransition(
                                scale: _pulseAnimation,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'CODE HUNTER',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.pressStart2p(
                                        fontSize: 42,
                                        letterSpacing: 4,
                                        color: const Color(0xFFFFB800),
                                        shadows: const [
                                          Shadow(
                                            color: Colors.black,
                                            offset: Offset(4, 4),
                                            blurRadius: 0,
                                          ),
                                          Shadow(
                                            color: Color(0xFFD68B00),
                                            offset: Offset(2, 2),
                                            blurRadius: 0,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 18,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.4),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: Colors.white24,
                                          width: 1,
                                        ),
                                      ),
                                      child: Text(
                                        'MEDIA EDUKASI DASAR PEMROGRAMAN RPL / PPLG',
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 2,
                                          color: Colors.white.withOpacity(0.95),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              SizedBox(
                                height: 310,
                                child: ListView.separated(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 32.0,
                                  ),
                                  scrollDirection: Axis.horizontal,
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: _menuList.length,
                                  separatorBuilder: (context, index) =>
                                      const SizedBox(width: 24),
                                  itemBuilder: (context, index) {
                                    final Map item = _menuList[index] as Map;
                                    final Color itemColor =
                                        item['color'] as Color;
                                    final IconData itemIcon =
                                        item['icon'] as IconData;
                                    final String itemTag =
                                        item['tag'] as String;
                                    final String itemTitle =
                                        item['title'] as String;
                                    final String itemSubtitle =
                                        item['subtitle'] as String;

                                    return InkWell(
                                      onTap: () => _onMenuSelected(index),
                                      borderRadius: BorderRadius.circular(24),
                                      child: Container(
                                        width: 260,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.25,
                                              ),
                                              blurRadius: 20,
                                              offset: const Offset(0, 10),
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              height: 110,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    itemColor,
                                                    itemColor.withOpacity(0.7),
                                                  ],
                                                ),
                                                borderRadius:
                                                    const BorderRadius.vertical(
                                                      top: Radius.circular(24),
                                                    ),
                                              ),
                                              child: Stack(
                                                children: [
                                                  Positioned(
                                                    right: -10,
                                                    top: -10,
                                                    child: Icon(
                                                      itemIcon,
                                                      size: 100,
                                                      color: Colors.white
                                                          .withOpacity(0.15),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    top: 16,
                                                    left: 16,
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 12,
                                                            vertical: 6,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white
                                                            .withOpacity(0.2),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                      child: Text(
                                                        itemTag,
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 10,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          letterSpacing: 1,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Center(
                                                    child: Icon(
                                                      itemIcon,
                                                      size: 48,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  16.0,
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      itemTitle,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: const TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w800,
                                                        color: Color(
                                                          0xFF1E293B,
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 6),
                                                    Text(
                                                      itemSubtitle,
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: const TextStyle(
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: Color(
                                                          0xFF64748B,
                                                        ),
                                                        height: 1.4,
                                                      ),
                                                    ),
                                                    const Spacer(),
                                                    SizedBox(
                                                      width: double.infinity,
                                                      child: ElevatedButton(
                                                        onPressed: () =>
                                                            _onMenuSelected(
                                                              index,
                                                            ),
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              const Color(
                                                                0xFFF1F5F9,
                                                              ),
                                                          foregroundColor:
                                                              itemColor,
                                                          elevation: 0,
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                vertical: 12,
                                                              ),
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  10,
                                                                ),
                                                          ),
                                                        ),
                                                        child: const Text(
                                                          'BUKA MENU',
                                                          style: TextStyle(
                                                            fontSize: 11,
                                                            fontWeight:
                                                                FontWeight.w800,
                                                            letterSpacing: 1,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 24.0,
                                  bottom: 12.0,
                                ),
                                child: Text(
                                  'VERSI 1.0.0 EDU-RELEASE  •  FLUTTER GAME ENGINE',
                                  style: TextStyle(
                                    fontSize: 10,
                                    letterSpacing: 1.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white.withOpacity(0.7),
                                    shadows: const [
                                      Shadow(
                                        color: Colors.black54,
                                        offset: Offset(0, 1),
                                        blurRadius: 2,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}