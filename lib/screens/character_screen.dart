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

  final List _heroes = [
    {
      'name': 'STEVIE',
      'title': 'Spesialis Struktur Sekuensial',
      'role': 'FIGHTER',
      'quote': '"Keteraturan urutan instruksi menentukan ketepatan keluaran program."',
      'desc': 'Karakter dasar yang berfokus pada pemahaman deklarasi variabel, tipe data primitif, serta eksekusi instruksi secara berurutan.',
      'durability': 0.75,
      'offense': 0.70,
      'skill_effects': 0.50,
      'difficulty': 0.30,
      'price': 0,
      'is_locked': false,
      'is_equipped': true,
      'color': const Color(0xFF10B981),
      'image': 'assets/images/player/char_1.png',
      'skills': [
        {
          'name': 'Deklarasi Presisi',
          'concept': 'Variabel & Tipe Data Primitif',
          'desc': 'Membedakan penggunaan let, const, dan var secara tepat guna mencegah galat inisialisasi nilai pada memori.',
        },
        {
          'name': 'Alur Sekuensial',
          'concept': 'Eksekusi Baris Berurutan',
          'desc': 'Menjalankan rangkaian instruksi dari atas ke bawah secara terstruktur untuk menghasilkan keluaran yang terprediksi.',
        },
        {
          'name': 'Proteksi Konstanta',
          'concept': 'Immutabilitas Nilai (const)',
          'desc': 'Menjaga nilai tetap agar tidak tertimpa secara tidak sengaja selama siklus eksekusi program berlangsung.',
        },
        {
          'name': 'Verifikasi Tipe',
          'concept': 'Pemeriksaan Operator typeof',
          'desc': 'Mengidentifikasi tipe data string, number, boolean, dan undefined sebelum nilai diproses lebih lanjut.',
        },
      ],
    },
    {
      'name': 'CIPHER',
      'title': 'Analis Operator & Logika',
      'role': 'ASSASSIN',
      'quote': '"Evaluasi operator yang tepat menghindari bias dalam pengambilan keputusan."',
      'desc': 'Karakter bertipe presisi tinggi yang menekankan ketelitian operasi aritmetika, perbandingan nilai, dan gerbang logika boolean.',
      'durability': 0.30,
      'offense': 0.95,
      'skill_effects': 0.60,
      'difficulty': 0.85,
      'price': 500,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFFEF4444),
      'image': 'assets/images/player/char_2.png',
      'skills': [
        {
          'name': 'Evaluasi Ketat',
          'concept': 'Perbandingan Identik (===)',
          'desc': 'Membandingkan kesamaan nilai sekaligus tipe data untuk menghindari kesalahan konversi tipe otomatis.',
        },
        {
          'name': 'Aritmetika Modulus',
          'concept': 'Operator Sisa Bagi (%)',
          'desc': 'Menghitung sisa pembagian bilangan bulat secara cepat untuk penentuan pola genap, ganjil, dan siklus indeks.',
        },
        {
          'name': 'Gerbang Boolean',
          'concept': 'Logika AND, OR, dan NOT',
          'desc': 'Menggabungkan beberapa pernyataan logika guna menentukan kebenaran syarat sebelum aksi dijalankan.',
        },
        {
          'name': 'Prioritas Ekspresi',
          'concept': 'Urutan Evaluasi Operator',
          'desc': 'Menyelesaikan perhitungan berpangkat, perkalian, dan pembagian sebelum penjumlahan sesuai kaidah komputasi.',
        },
      ],
    },
    {
      'name': 'ADA',
      'title': 'Arsitek Percabangan',
      'role': 'MAGE',
      'quote': '"Percabangan logika mengarahkan program merespons setiap kemungkinan."',
      'desc': 'Karakter spesialis struktur kontrol keputusan yang memetakan alur program menggunakan pernyataan kondisional tunggal maupun majemuk.',
      'durability': 0.40,
      'offense': 0.85,
      'skill_effects': 0.90,
      'difficulty': 0.60,
      'price': 600,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFF8B5CF6),
      'image': 'assets/images/player/char_3.png',
      'skills': [
        {
          'name': 'Analisis Kondisi',
          'concept': 'Evaluasi Truthy & Falsy',
          'desc': 'Mengenali nilai seperti 0, null, dan string kosong sebagai kondisi salah dalam pengujian logika.',
        },
        {
          'name': 'Seleksi Biner',
          'concept': 'Struktur Kontrol if-else',
          'desc': 'Memisahkan alur eksekusi menjadi dua cabang alternatif berdasarkan hasil pengujian suatu kondisi.',
        },
        {
          'name': 'Seleksi Bertingkat',
          'concept': 'Percabangan else if',
          'desc': 'Mengevaluasi serangkaian rentang syarat secara berurutan hingga menemukan kondisi pertama yang terpenuhi.',
        },
        {
          'name': 'Pemetaan Kasus',
          'concept': 'Struktur switch-case',
          'desc': 'Mengelompokkan pencocokan nilai diskret secara rapi dilengkapi pernyataan break untuk menghentikan eksekusi.',
        },
      ],
    },
    {
      'name': 'VECTOR',
      'title': 'Pengelola Struktur Larik',
      'role': 'MARKSMAN',
      'quote': '"Pengindeksan yang akurat memudahkan pengolahan data dalam jumlah besar."',
      'desc': 'Karakter yang mendalami pengelolaan kumpulan data terurut melalui struktur array beserta metode manipulasi elemennya.',
      'durability': 0.40,
      'offense': 0.85,
      'skill_effects': 0.60,
      'difficulty': 0.70,
      'price': 700,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFF3B82F6),
      'image': 'assets/images/player/char_4.png',
      'skills': [
        {
          'name': 'Indeks Berbasis Nol',
          'concept': 'Pengalamatan Elemen Array',
          'desc': 'Mengakses dan memperbarui elemen pertama mulai dari indeks 0 serta memantau panjang larik melalui properti length.',
        },
        {
          'name': 'Ekspansi Larik',
          'concept': 'Metode push & unshift',
          'desc': 'Menambahkan elemen baru pada posisi akhir atau awal larik secara dinamis sesuai kebutuhan data.',
        },
        {
          'name': 'Reduksi Elemen',
          'concept': 'Metode pop & shift',
          'desc': 'Menghapus elemen terujung atau terdepan dari larik untuk menjaga keteraturan struktur antrean dan tumpukan.',
        },
        {
          'name': 'Pencarian Indeks',
          'concept': 'Metode indexOf',
          'desc': 'Menemukan posisi elemen tertentu di dalam larik dan mengembalikan nilai -1 apabila data tidak ditemukan.',
        },
      ],
    },
    {
      'name': 'RUBY',
      'title': 'Pengendali Iterasi',
      'role': 'FIGHTER',
      'quote': '"Perulangan yang efisien meringkas ribuan instruksi menjadi satu blok."',
      'desc': 'Karakter yang berfokus pada otomatisasi proses berulang dengan kontrol batas iterasi untuk mencegah pengulangan tak terbatas.',
      'durability': 0.80,
      'offense': 0.85,
      'skill_effects': 0.40,
      'difficulty': 0.50,
      'price': 800,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFFE11D48),
      'image': 'assets/images/player/char_5.png',
      'skills': [
        {
          'name': 'Batas Terminasi',
          'concept': 'Pencegahan Infinite Loop',
          'desc': 'Memastikan variabel pencacah selalu berubah menuju syarat berhenti agar proses komputasi tidak macet.',
        },
        {
          'name': 'Siklus Terukur',
          'concept': 'Perulangan for',
          'desc': 'Menjalankan blok instruksi dengan jumlah pengulangan pasti melalui inisialisasi, kondisi, dan pembaruan pencacah.',
        },
        {
          'name': 'Iterasi Kondisional',
          'concept': 'Perulangan while & do-while',
          'desc': 'Mengulang instruksi selama kondisi bernilai benar, termasuk eksekusi minimal satu kali pada struktur do-while.',
        },
        {
          'name': 'Interupsi Alur',
          'concept': 'Pernyataan break & continue',
          'desc': 'Menghentikan perulangan lebih awal atau melewati satu tahap iterasi ketika kriteria tertentu tercapai.',
        },
      ],
    },
    {
      'name': 'GRACE',
      'title': 'Spesialis Fungsi & Debug',
      'role': 'SUPPORT',
      'quote': '"Modularitas fungsi membuat kesalahan program mudah ditelusuri dan diperbaiki."',
      'desc': 'Karakter pendukung yang menekankan pemecahan masalah ke dalam fungsi modular serta penanganan eksepsi saat terjadi galat.',
      'durability': 0.60,
      'offense': 0.30,
      'skill_effects': 0.95,
      'difficulty': 0.40,
      'price': 900,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFF06B6D4),
      'image': 'assets/images/player/char_6.png',
      'skills': [
        {
          'name': 'Isolasi Galat',
          'concept': 'Penanganan Eksepsi (try-catch)',
          'desc': 'Menangkap kesalahan saat program berjalan agar aplikasi tetap stabil dan dapat memberikan umpan balik.',
        },
        {
          'name': 'Modularisasi Kode',
          'concept': 'Deklarasi & Nilai Kembalian (return)',
          'desc': 'Membungkus logika berulang menjadi fungsi terpisah yang dapat dipanggil kembali beserta nilai keluarannya.',
        },
        {
          'name': 'Parameter Bawaan',
          'concept': 'Argumen & Default Parameter',
          'desc': 'Menetapkan nilai cadangan pada parameter fungsi guna mencegah hasil undefined saat argumen tidak diisi.',
        },
        {
          'name': 'Finalisasi Blok',
          'concept': 'Pernyataan finally',
          'desc': 'Menjamin blok penutup tetap dieksekusi baik ketika proses berhasil maupun saat terjadi pengecualian.',
        },
      ],
    },
    {
      'name': 'LINUS',
      'title': 'Pengembang Objek & String',
      'role': 'SUPPORT',
      'quote': '"Representasi objek yang baik mencerminkan struktur sistem secara nyata."',
      'desc': 'Karakter yang mendalami pemodelan data berbasis objek, metode internal, konteks kata kunci this, dan pengolahan data teks.',
      'durability': 0.80,
      'offense': 0.40,
      'skill_effects': 0.85,
      'difficulty': 0.75,
      'price': 1000,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFFD97706),
      'image': 'assets/images/player/char_7.png',
      'skills': [
        {
          'name': 'Enkapsulasi Properti',
          'concept': 'Struktur Objek (Key-Value)',
          'desc': 'Menghimpun atribut dan nilai terkait ke dalam satu entitas objek agar pengelolaan data lebih terorganisasi.',
        },
        {
          'name': 'Akses Notasi',
          'concept': 'Dot & Bracket Notation',
          'desc': 'Membaca dan mengubah nilai properti objek secara statis maupun dinamis melalui nama kunci properti.',
        },
        {
          'name': 'Konteks Metode',
          'concept': 'Referensi Kata Kunci this',
          'desc': 'Merujuk langsung pada properti milik objek pemanggil saat mengeksekusi metode di dalam objek.',
        },
        {
          'name': 'Normalisasi Teks',
          'concept': 'Metode String (trim, split, toUpperCase)',
          'desc': 'Membersihkan spasi berlebih, memecah karakter pemisah, dan menyeragamkan format huruf pada data string.',
        },
      ],
    },
    {
      'name': 'MONGO',
      'title': 'Spesialis Struktur Data Modern',
      'role': 'TANK',
      'quote': '"Struktur data yang kokoh menopang pengolahan informasi skala luas."',
      'desc': 'Karakter dengan ketahanan tinggi yang menguasai kombinasi array of objects, fungsi panah modern, rekursi, dan agregasi data.',
      'durability': 0.95,
      'offense': 0.40,
      'skill_effects': 0.40,
      'difficulty': 0.20,
      'price': 1200,
      'is_locked': true,
      'is_equipped': false,
      'color': const Color(0xFF475569),
      'image': 'assets/images/player/char_8.png',
      'skills': [
        {
          'name': 'Koleksi Terstruktur',
          'concept': 'Array of Objects',
          'desc': 'Menyimpan daftar entitas data kompleks secara berindeks sehingga mudah ditelusuri per atribut.',
        },
        {
          'name': 'Sintaks Ringkas',
          'concept': 'Arrow Function (ES6)',
          'desc': 'Menulis fungsi secara ringkas menggunakan tanda panah (=>) dengan pengembalian nilai implisit.',
        },
        {
          'name': 'Agregasi Nilai',
          'concept': 'Metode reduce pada Larik',
          'desc': 'Mengakumulasi seluruh elemen array menjadi satu nilai akhir seperti penjumlahan total atau ringkasan data.',
        },
        {
          'name': 'Ekspansi Immutabel',
          'concept': 'Spread Operator (...)',
          'desc': 'Menyalin dan menggabungkan elemen larik ke larik baru tanpa mengubah data sumber aslinya.',
        },
      ],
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
          content: Text('Berhasil membuka karakter $heroName.'),
          backgroundColor: const Color(0xFF10B981),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Saldo koin belum mencukupi. Diperlukan $price koin.'),
          backgroundColor: const Color(0xFFEF4444),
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

    GlobalState.instance.equipHero(heroName, heroImage);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$heroName ditetapkan sebagai karakter aktif.'),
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
              child: Container(
                color: const Color(0xFF0F172A).withValues(alpha: 0.6),
              ),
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
                            color: Colors.white.withValues(alpha: 0.1),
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
                          color: Colors.black.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.yellow.withValues(alpha: 0.5),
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
                          color: Colors.black.withValues(alpha: 0.3),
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
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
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
                color: heroColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: heroColor.withValues(alpha: 0.3)),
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
                color: const Color(0xFFF8FAFC),
                border: Border(left: BorderSide(color: heroColor, width: 3)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                heroQuote,
                style: const TextStyle(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF475569),
                  height: 1.4,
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
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF475569),
                height: 1.55,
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
                        color: heroColor.withValues(alpha: 0.3),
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
    final List skills = hero['skills'] as List;
    final Map activeSkill = skills[_selectedSkillIndex] as Map;
    final String skillName = activeSkill['name'] as String;
    final String skillConcept = activeSkill['concept'] as String;
    final String skillDesc = activeSkill['desc'] as String;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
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
            const Text(
              'KOMPETENSI & KEMAMPUAN',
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
                _buildSkillTab(1, Icons.code_rounded, 'S1', heroColor),
                _buildSkillTab(2, Icons.shield_rounded, 'S2', heroColor),
                _buildSkillTab(3, Icons.bolt_rounded, 'S3', heroColor),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isLocked
                        ? const Color(0xFFF1F5F9)
                        : heroColor.withValues(alpha: 0.12),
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
                const SizedBox(width: 8),
                if (isLocked)
                  const Icon(
                    Icons.lock_outline_rounded,
                    size: 14,
                    color: Color(0xFF94A3B8),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              isLocked ? 'Kompetensi Terkunci' : skillName,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 12),
            // Kotak Fokus Konsep Materi (Gaya Clean EdTech)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.school_rounded,
                    size: 16,
                    color: isLocked ? const Color(0xFF94A3B8) : heroColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'FOKUS MATERI',
                          style: TextStyle(
                            fontSize: 8.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF94A3B8),
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isLocked
                              ? 'Buka karakter untuk melihat materi'
                              : skillConcept,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: isLocked
                                ? const Color(0xFF94A3B8)
                                : const Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(
              isLocked
                  ? 'Buka karakter menggunakan koin dari penyelesaian level, kuis, atau misi harian untuk mempelajari detail kompetensi dan penerapannya.'
                  : skillDesc,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF475569),
                height: 1.55,
              ),
            ),
          ],
        ),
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
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: isSelected
              ? activeColor.withValues(alpha: 0.1)
              : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(14),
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
              size: 22,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w800,
                color: isSelected ? activeColor : const Color(0xFF94A3B8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroAvatar(Map hero, bool isSelected, int index) {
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
              BoxShadow(color: heroColor.withValues(alpha: 0.4), blurRadius: 8),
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
                  color: const Color(0xFFEF4444).withValues(alpha: 0.8),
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
