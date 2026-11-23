import 'dart:ui';

import 'package:flutter/material.dart';

import '../utils/global_state.dart';

class CharacterScreen extends StatefulWidget {
  const CharacterScreen({super.key});

  @override
  State<CharacterScreen> createState() => _CharacterScreenState();
}

class _CharacterScreenState extends State<CharacterScreen> {
  int _selectedHeroIndex = 0;
  int _selectedSkillIndex = 0;
  String _selectedRole = 'SEMUA';

  // Menggunakan List tanpa kurung siku ganda agar aman saat disalin
  final List _heroes = [
    {
      'name': 'STEVIE',
      'title': 'The Syntax Pioneer',
      'role': 'FIGHTER',
      'quote': '"Satu baris kode bersih bernilai seribu perbaikan bug."',
      'desc':
          'Petualang pemula yang menguasai seni fundamental instruksi sekuensial. Selalu membawa palu kompilasi untuk merapikan blok kode yang berantakan.',
      'durability': 0.75,
      'offense': 0.70,
      'skill_effects': 0.50,
      'difficulty': 0.30,
      'price': 0,
      'is_locked': false,
      'is_equipped': true,
      'color': const Color(0xFF10B981),
      'image': 'assets/images/player/char_1.png',
    },
    {
      'name': 'CIPHER',
      'title': 'The Code Breaker',
      'role': 'ASSASSIN',
      'quote': '"Tidak ada enkripsi yang tidak bisa ditembus."',
      'desc':
          'Bergerak dalam bayangan syntax, menyerang bug tepat di titik lemahnya secara efisien.',
      'durability': 0.30,
      'offense': 0.95,
      'skill_effects': 0.60,
      'difficulty': 0.85,
      'price': 500,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFFEF4444),
      'image': 'assets/images/player/char_2.png',
    },
    {
      'name': 'ADA',
      'title': 'The Logic Weaver',
      'role': 'MAGE',
      'quote': '"Logika adalah sihir yang membentuk realitas digital."',
      'desc':
          'Penyihir algoritma yang mampu memanipulasi struktur data dan variabel dari jarak jauh.',
      'durability': 0.40,
      'offense': 0.85,
      'skill_effects': 0.90,
      'difficulty': 0.60,
      'price': 600,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFF8B5CF6),
      'image': 'assets/images/player/char_3.png',
    },
    {
      'name': 'VECTOR',
      'title': 'The Array Sniper',
      'role': 'MARKSMAN',
      'quote': '"Akurasi indeks adalah kunci dari setiap eksekusi."',
      'desc':
          'Penembak jitu yang memanfaatkan array untuk menargetkan banyak bug sekaligus.',
      'durability': 0.40,
      'offense': 0.85,
      'skill_effects': 0.60,
      'difficulty': 0.70,
      'price': 700,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFF3B82F6),
      'image': 'assets/images/player/char_4.png',
    },
    {
      'name': 'RUBY',
      'title': 'The Crimson Blade',
      'role': 'FIGHTER',
      'quote': '"Eksekusi cepat, tanpa memory leak."',
      'desc':
          'Petarung tangkas yang mengeksekusi perulangan (loop) dengan sangat cepat.',
      'durability': 0.80,
      'offense': 0.85,
      'skill_effects': 0.40,
      'difficulty': 0.50,
      'price': 800,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFFE11D48),
      'image': 'assets/images/player/char_5.png',
    },
    {
      'name': 'GRACE',
      'title': 'The Debug Healer',
      'role': 'SUPPORT',
      'quote': '"Setiap error mematikan pasti ada solusinya."',
      'desc':
          'Spesialis pemulihan yang mampu memperbaiki memory leak dan menyembuhkan tim.',
      'durability': 0.60,
      'offense': 0.30,
      'skill_effects': 0.95,
      'difficulty': 0.40,
      'price': 900,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFF06B6D4),
      'image': 'assets/images/player/char_6.png',
    },
    {
      'name': 'LINUS',
      'title': 'The Kernel Sage',
      'role': 'SUPPORT',
      'quote': '"Pondasi yang kuat menghasilkan sistem yang kebal."',
      'desc':
          'Penasihat bijak yang memperkuat pertahanan sistem operasi dari serangan fatal.',
      'durability': 0.80,
      'offense': 0.40,
      'skill_effects': 0.85,
      'difficulty': 0.75,
      'price': 1000,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFFD97706),
      'image': 'assets/images/player/char_7.png',
    },
    {
      'name': 'MONGO',
      'title': 'The Data Titan',
      'role': 'TANK',
      'quote': '"Data yang masif membutuhkan pertahanan mutlak."',
      'desc':
          'Raksasa penyimpan database yang mampu menahan serangan infinite loop tanpa crash.',
      'durability': 0.95,
      'offense': 0.40,
      'skill_effects': 0.40,
      'difficulty': 0.20,
      'price': 1200,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFF475569),
      'image': 'assets/images/player/char_8.png',
    },
  ];

  final List<String> _roles = [
    'SEMUA',
    'FIGHTER',
    'MAGE',
    'TANK',
    'MARKSMAN',
    'ASSASSIN',
    'SUPPORT',
  ];

  @override
  void initState() {
    super.initState();
    final String activeHero = GlobalState.instance.selectedHeroName;

    for (int i = 0; i < _heroes.length; i++) {
      final Map hero = _heroes[i] as Map;
      final String heroName = hero['name'] as String;

      if (GlobalState.instance.isHeroUnlocked(heroName)) {
        hero['is_locked'] = false;
      }

      // Sinkronkan hero aktif dari penyimpanan permanen GlobalState
      final bool isActive = heroName == activeHero;
      hero['is_equipped'] = isActive;
      if (isActive) {
        _selectedHeroIndex = i;
      }
    }
  }

  void _buyHero(Map hero) {
    final int price = hero['price'] as int;
    final String heroName = hero['name'] as String;

    if (GlobalState.instance.spendCoins(price)) {
      setState(() {
        hero['is_locked'] = false;
      });

      GlobalState.instance.unlockHero(heroName);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Berhasil membuka $heroName!"),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Koin emas tidak cukup! Butuh $price koin."),
          backgroundColor: Colors.redAccent,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _equipHero(Map selectedHero) {
    final String heroName = selectedHero['name'] as String;
    final String heroImage = selectedHero['image'] as String;

    setState(() {
      for (final item in _heroes) {
        final Map h = item as Map;
        h['is_equipped'] = false;
      }
      selectedHero['is_equipped'] = true;
    });

    // Simpan permanen hero aktif ke GlobalState
    GlobalState.instance.equipHero(heroName, heroImage);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "$heroName kini digunakan sebagai pahlawan utama!",
        ),
        backgroundColor: const Color(0xFF3B82F6),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Map hero = _heroes[_selectedHeroIndex] as Map;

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
              filter: ImageFilter.blur(sigmaX: 18.0, sigmaY: 18.0),
              child: Container(color: const Color(0xFF0F172A).withOpacity(0.6)),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(50),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white24, width: 1),
                          ),
                          child: const Icon(
                            Icons.arrow_back_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Text(
                        'HERO ROSTER',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.yellow.withOpacity(0.5),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.monetization_on,
                              color: Colors.yellow,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${GlobalState.instance.playerCoins}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white24, width: 1),
                        ),
                        child: ListView.separated(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _roles.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(width: 4),
                          itemBuilder: (context, index) {
                            final role = _roles[index];
                            final isSelected = _selectedRole == role;
                            return InkWell(
                              onTap: () => setState(() => _selectedRole = role),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFFF59E0B)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  role,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: isSelected
                                        ? FontWeight.w900
                                        : FontWeight.w600,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.white70,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: _buildStatsPanel(hero)),
                        Expanded(flex: 4, child: _buildCenterPanel(hero)),
                        Expanded(flex: 3, child: _buildSkillsPanel(hero)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 85,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: _heroes.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 16),
                      itemBuilder: (context, index) {
                        final Map h = _heroes[index] as Map;
                        final isSelected = _selectedHeroIndex == index;
                        if (_selectedRole != 'SEMUA' &&
                            h['role'] != _selectedRole) {
                          return const SizedBox.shrink();
                        }
                        return _buildHeroAvatar(h, isSelected, index);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsPanel(Map hero) {
    final Color heroColor = hero['color'] as Color;
    final String heroRole = hero['role'] as String;
    final String heroName = hero['name'] as String;
    final String heroTitle = hero['title'] as String;
    final String heroQuote = hero['quote'] as String;
    final String heroDesc = hero['desc'] as String;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: heroColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: heroColor.withOpacity(0.3)),
              ),
              child: Text(
                heroRole,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: heroColor,
                  letterSpacing: 1,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              heroName,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1E293B),
                letterSpacing: 1.5,
              ),
            ),
            Text(
              heroTitle,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                border: const Border(
                  left: BorderSide(color: Color(0xFFCBD5E1), width: 3),
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                heroQuote,
                style: const TextStyle(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF475569),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'ATRIBUT KEMAMPUAN',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                color: Color(0xFF94A3B8),
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 16),
            _buildProgressBar(
              'Durability',
              hero['durability'] as double,
              const Color(0xFF10B981),
            ),
            _buildProgressBar(
              'Offense',
              hero['offense'] as double,
              const Color(0xFFEF4444),
            ),
            _buildProgressBar(
              'Skill Effects',
              hero['skill_effects'] as double,
              const Color(0xFF3B82F6),
            ),
            _buildProgressBar(
              'Difficulty',
              hero['difficulty'] as double,
              const Color(0xFFF59E0B),
            ),
            const SizedBox(height: 16),
            Text(
              heroDesc,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Color(0xFF64748B),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar(String label, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF475569),
                ),
              ),
              Text(
                '${(value * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: value,
              backgroundColor: const Color(0xFFF1F5F9),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCenterPanel(Map hero) {
    final Color heroColor = hero['color'] as Color;
    final bool isLocked = hero['is_locked'] as bool;
    final bool isEquipped = hero['is_equipped'] as bool;
    final int price = hero['price'] as int;
    final String heroImage = hero['image'] as String;
    final bool canAfford = GlobalState.instance.playerCoins >= price;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: heroColor.withOpacity(0.3),
                        blurRadius: 50,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                  child: ColorFiltered(
                    colorFilter: isLocked
                        ? const ColorFilter.mode(
                            Colors.black87,
                            BlendMode.srcATop,
                          )
                        : const ColorFilter.mode(
                            Colors.transparent,
                            BlendMode.multiply,
                          ),
                    child: Image.asset(
                      heroImage,
                      height: 220,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.person,
                        size: 100,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          width: 240,
          height: 48,
          child: ElevatedButton.icon(
            onPressed: () {
              if (isLocked) {
                _buyHero(hero);
              } else if (!isEquipped) {
                _equipHero(hero);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isLocked
                  ? (canAfford
                        ? const Color(0xFFF59E0B)
                        : const Color(0xFF94A3B8))
                  : (isEquipped ? const Color(0xFF10B981) : Colors.white),
              foregroundColor: isLocked
                  ? Colors.white
                  : (isEquipped ? Colors.white : const Color(0xFF1E293B)),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            icon: isLocked
                ? const Icon(Icons.monetization_on, size: 18)
                : (isEquipped
                      ? const Icon(Icons.check, size: 18)
                      : const Icon(Icons.play_arrow_rounded, size: 18)),
            label: Text(
              isLocked
                  ? 'BELI - $price KOIN'
                  : (isEquipped ? 'SEDANG DIGUNAKAN' : 'GUNAKAN HERO'),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsPanel(Map hero) {
    final bool isLocked = hero['is_locked'] as bool;
    final Color heroColor = hero['color'] as Color;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'KEMAMPUAN (SKILLS)',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: Color(0xFF94A3B8),
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSkillTab(
                0,
                Icons.auto_awesome_rounded,
                'PASIF',
                heroColor,
              ),
              _buildSkillTab(1, Icons.gavel_rounded, 'S1', heroColor),
              _buildSkillTab(2, Icons.shield_rounded, 'S2', heroColor),
              _buildSkillTab(3, Icons.bolt_rounded, 'S3', heroColor),
            ],
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isLocked
                  ? const Color(0xFFF1F5F9)
                  : heroColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              _selectedSkillIndex == 0 ? 'PASIF' : 'AKTIF',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                color: isLocked ? const Color(0xFF94A3B8) : heroColor,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            isLocked
                ? 'Kemampuan Rahasia'
                : (_selectedSkillIndex == 0
                      ? 'Clean Code'
                      : 'Skill Name $_selectedSkillIndex'),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            isLocked
                ? 'Selesaikan lebih banyak modul dan kuis untuk membuka identitas serta kemampuan hero ini secara lengkap.'
                : 'Setiap kali menjawab kuis tanpa kesalahan, regenerasi nyawa meningkat sebesar 15% pada level tersebut.',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF64748B),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillTab(
    int index,
    IconData icon,
    String label,
    Color activeColor,
  ) {
    final isSelected = _selectedSkillIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedSkillIndex = index),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 65,
        height: 65,
        decoration: BoxDecoration(
          color: isSelected ? activeColor.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? activeColor : const Color(0xFFE2E8F0),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? activeColor : const Color(0xFF94A3B8),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: isSelected ? activeColor : const Color(0xFF94A3B8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroAvatar(
    Map hero,
    bool isSelected,
    int index,
  ) {
    final Color heroColor = hero['color'] as Color;
    final bool isLocked = hero['is_locked'] as bool;
    final bool isEquipped = hero['is_equipped'] as bool;
    final String heroImage = hero['image'] as String;
    final String heroName = hero['name'] as String;

    return InkWell(
      onTap: () => setState(() {
        _selectedHeroIndex = index;
        _selectedSkillIndex = 0;
      }),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? heroColor : Colors.transparent,
            width: 3,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(color: heroColor.withOpacity(0.4), blurRadius: 8),
          ],
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ColorFiltered(
                    colorFilter: isLocked
                        ? const ColorFilter.mode(
                            Colors.black38,
                            BlendMode.srcATop,
                          )
                        : const ColorFilter.mode(
                            Colors.transparent,
                            BlendMode.multiply,
                          ),
                    child: Image.asset(
                      heroImage,
                      height: 40,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.person, size: 32),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    heroName,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      color: isLocked
                          ? const Color(0xFF94A3B8)
                          : const Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
            ),
            if (isLocked)
              Positioned(
                top: 6,
                right: 6,
                child: Icon(
                  Icons.lock_rounded,
                  color: const Color(0xFFEF4444).withOpacity(0.8),
                  size: 12,
                ),
              ),
            if (isEquipped)
              Positioned(
                top: 6,
                left: 6,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Color(0xFF10B981),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 10),
                ),
              ),
          ],
        ),
      ),
    );
  }
}