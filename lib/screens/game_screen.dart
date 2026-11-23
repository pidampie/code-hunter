import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import '../game/code_hunter_game.dart';
import '../game/game_elements.dart';
import '../utils/audio_manager.dart';
import '../utils/global_state.dart';

import 'level_screen.dart';

class GameScreen extends StatefulWidget {
  final String levelFile;
  final int levelIndex;

  const GameScreen({
    super.key,
    required this.levelFile,
    required this.levelIndex,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late CodeHunterGame _game;

  // 100 Soal Evaluasi dilengkapi Pembahasan Konsep (Code Explanation)
  final List _allQuestions = [
    // Level 1: Variabel & Tipe Data
    [
      {
        'code': 'let x = 5;\nconsole.log(x);',
        'options': ['A. 5', 'B. x', 'C. undefined', 'D. Error'],
        'correct': 'A. 5',
        'explanation': 'Variabel x menyimpan nilai numerik 5, sehingga console.log(x) mencetak isi variabel tersebut yaitu 5.',
      },
      {
        'code': 'const nama = "Rudi";\nnama = "Budi";',
        'options': ['A. Rudi', 'B. Budi', 'C. Error', 'D. null'],
        'correct': 'C. Error',
        'explanation': 'Kata kunci const mendeklarasikan konstanta yang nilainya bersifat tetap dan tidak dapat diubah ulang (TypeError).',
      },
      {
        'code': 'var a;\nconsole.log(a);',
        'options': ['A. 0', 'B. undefined', 'C. null', 'D. Error'],
        'correct': 'B. undefined',
        'explanation': 'Variabel yang dideklarasikan tanpa diberikan nilai awal secara otomatis bernilai undefined.',
      },
      {
        'code': 'let x = "10";\nconsole.log(typeof x);',
        'options': ['A. int', 'B. number', 'C. string', 'D. boolean'],
        'correct': 'C. string',
        'explanation': 'Nilai "10" diapit tanda kutip sehingga dikenali sebagai tipe data teks (string), bukan angka.',
      },
      {
        'code': 'let b = true;\nconsole.log(b);',
        'options': ['A. 1', 'B. true', 'C. "true"', 'D. yes'],
        'correct': 'B. true',
        'explanation': 'Variabel b menyimpan nilai logika boolean true dan dicetak langsung sebagai true.',
      },
    ],
    // Level 2: Operator Aritmetika
    [
      {
        'code': 'let x = 10 + 5;\nconsole.log(x);',
        'options': ['A. 105', 'B. 15', 'C. 50', 'D. Error'],
        'correct': 'B. 15',
        'explanation': 'Kedua operan bertipe number sehingga operator + melakukan penjumlahan aritmetika menghasilkan 15.',
      },
      {
        'code': 'let y = 10 % 3;\nconsole.log(y);',
        'options': ['A. 3.33', 'B. 3', 'C. 1', 'D. 0'],
        'correct': 'C. 1',
        'explanation': 'Operator modulus (%) menghasilkan sisa pembagian bulat; 10 dibagi 3 bersisa 1.',
      },
      {
        'code': 'let z = 5 * 2 + 3;\nconsole.log(z);',
        'options': ['A. 25', 'B. 13', 'C. 10', 'D. 15'],
        'correct': 'B. 13',
        'explanation': 'Sesuai prioritas operator, perkalian (5 * 2 = 10) dievaluasi terlebih dahulu lalu ditambah 3 menjadi 13.',
      },
      {
        'code': 'let a = 2 ** 3;\nconsole.log(a);',
        'options': ['A. 6', 'B. 9', 'C. 8', 'D. 5'],
        'correct': 'C. 8',
        'explanation': 'Operator eksponensial (**) menghitung perpangkatan, sehingga 2 pangkat 3 menghasilkan 8.',
      },
      {
        'code': 'let m = 10;\nm++;\nconsole.log(m);',
        'options': ['A. 10', 'B. 11', 'C. 12', 'D. 9'],
        'correct': 'B. 11',
        'explanation': 'Operator increment (++) menaikkan nilai variabel numerik sebesar 1 satuan menjadi 11.',
      },
    ],
    // Level 3: Operator Perbandingan
    [
      {
        'code': 'console.log(5 > 3);',
        'options': ['A. true', 'B. false', 'C. 1', 'D. 0'],
        'correct': 'A. true',
        'explanation': 'Operator perbandingan lebih besar (>) mengevaluasi bahwa 5 lebih besar daripada 3 sehingga bernilai true.',
      },
      {
        'code': 'console.log(10 == "10");',
        'options': ['A. true', 'B. false', 'C. Error', 'D. null'],
        'correct': 'A. true',
        'explanation': 'Operator == melakukan perbandingan longgar dengan konversi tipe otomatis sehingga 10 dianggap sama dengan "10".',
      },
      {
        'code': 'console.log(10 === "10");',
        'options': ['A. true', 'B. false', 'C. Error', 'D. NaN'],
        'correct': 'B. false',
        'explanation': 'Operator identik (===) memeriksa nilai sekaligus tipe data; number tidak sama dengan string sehingga bernilai false.',
      },
      {
        'code': 'console.log(8 != 8);',
        'options': ['A. true', 'B. false', 'C. undefined', 'D. Error'],
        'correct': 'B. false',
        'explanation': 'Operator tidak sama dengan (!=) mengembalikan false karena kedua nilai bernilai sama yaitu 8.',
      },
      {
        'code': 'console.log(5 >= 5);',
        'options': ['A. true', 'B. false', 'C. Error', 'D. NaN'],
        'correct': 'A. true',
        'explanation': 'Operator >= bernilai benar apabila nilai kiri lebih besar atau sama dengan nilai kanan.',
      },
    ],
    // Level 4: Operator Logika
    [
      {
        'code': 'console.log(true && false);',
        'options': ['A. true', 'B. false', 'C. 1', 'D. 0'],
        'correct': 'B. false',
        'explanation': 'Operator logika AND (&&) hanya menghasilkan true jika kedua pernyataan bernilai benar.',
      },
      {
        'code': 'console.log(true || false);',
        'options': ['A. true', 'B. false', 'C. Error', 'D. null'],
        'correct': 'A. true',
        'explanation': 'Operator logika OR (||) menghasilkan true apabila minimal salah satu pernyataan bernilai benar.',
      },
      {
        'code': 'console.log(!true);',
        'options': ['A. true', 'B. false', 'C. undefined', 'D. NaN'],
        'correct': 'B. false',
        'explanation': 'Operator negasi (!) membalik nilai kebenaran boolean sehingga !true menjadi false.',
      },
      {
        'code': 'console.log((5 > 3) && (2 < 4));',
        'options': ['A. true', 'B. false', 'C. Error', 'D. null'],
        'correct': 'A. true',
        'explanation': 'Kedua ekspresi perbandingan (5 > 3 dan 2 < 4) bernilai true, sehingga operasi && menghasilkan true.',
      },
      {
        'code': 'console.log(!(10 == 10));',
        'options': ['A. true', 'B. false', 'C. Error', 'D. undefined'],
        'correct': 'B. false',
        'explanation': 'Ekspresi di dalam kurung (10 == 10) bernilai true, kemudian dinegasikan oleh operator ! menjadi false.',
      },
    ],
    // Level 5: Percabangan if-else
    [
      {
        'code': 'if (5 > 3) { console.log("A"); }',
        'options': ['A. A', 'B. B', 'C. null', 'D. Kosong'],
        'correct': 'A. A',
        'explanation': 'Syarat 5 > 3 bernilai true sehingga blok di dalam pernyataan if dieksekusi dan mencetak "A".',
      },
      {
        'code': 'if (false) log("A"); else log("B");',
        'options': ['A. A', 'B. B', 'C. A B', 'D. Error'],
        'correct': 'B. B',
        'explanation': 'Karena kondisi if bernilai false, alur eksekusi dialihkan ke cabang else yang mencetak "B".',
      },
      {
        'code': 'let x = 10;\nif (x == "10") log("Y");',
        'options': ['A. Y', 'B. N', 'C. Error', 'D. Kosong'],
        'correct': 'A. Y',
        'explanation': 'Perbandingan longgar x == "10" bernilai true sehingga perintah di dalam blok if dijalankan.',
      },
      {
        'code': 'let a = 5;\nif (a > 10) log("X"); else log("Y");',
        'options': ['A. X', 'B. Y', 'C. X Y', 'D. Error'],
        'correct': 'B. Y',
        'explanation': 'Nilai a adalah 5 (tidak lebih besar dari 10), maka cabang alternatif else dijalankan.',
      },
      {
        'code': 'if (!false) log("Go");',
        'options': ['A. Go', 'B. Stop', 'C. Error', 'D. Kosong'],
        'correct': 'A. Go',
        'explanation': 'Negasi dari false (!false) bernilai true sehingga instruksi log("Go") dieksekusi.',
      },
    ],
    // Level 6: Percabangan else-if
    [
      {
        'code': 'let x=2;\nif(x==1) log("A");\nelse if(x==2) log("B");',
        'options': ['A. A', 'B. B', 'C. AB', 'D. Error'],
        'correct': 'B. B',
        'explanation': 'Kondisi pertama (x == 1) bernilai salah, lalu kondisi kedua (x == 2) terpenuhi sehingga mencetak "B".',
      },
      {
        'code': 'let a=5;\nif(a>10) log(1); else if(a>3) log(2);',
        'options': ['A. 1', 'B. 2', 'C. 3', 'D. Error'],
        'correct': 'B. 2',
        'explanation': 'Nilai 5 tidak lebih besar dari 10, tetapi memenuhi syarat berikutnya yaitu a > 3.',
      },
      {
        'code': 'let v=100;\nif(v>50) log("L"); else if(v>80) log("A");',
        'options': ['A. A', 'B. L', 'C. AL', 'D. Kosong'],
        'correct': 'B. L',
        'explanation': 'Pada struktur if-else if, hanya cabang pertama yang bernilai benar (v > 50) yang dieksekusi.',
      },
      {
        'code': 'let c=0;\nif(c) log("A"); else if(!c) log("B");',
        'options': ['A. A', 'B. B', 'C. Kosong', 'D. Error'],
        'correct': 'B. B',
        'explanation': 'Angka 0 termasuk nilai falsy dalam konteks boolean, sehingga !c bernilai true dan mencetak "B".',
      },
      {
        'code': 'if(1===1) log("X"); else if(2==2) log("Y");',
        'options': ['A. X', 'B. Y', 'C. XY', 'D. Error'],
        'correct': 'A. X',
        'explanation': 'Karena kondisi pertama (1 === 1) sudah terpenuhi, cabang else if berikutnya dilewati.',
      },
    ],
    // Level 7: Struktur switch-case
    [
      {
        'code': 'let k="A";\nswitch(k){\ncase "A": log(1); break;\ndefault: log(2);\n}',
        'options': ['A. 1', 'B. 2', 'C. 3', 'D. Error'],
        'correct': 'A. 1',
        'explanation': 'Nilai k cocok dengan case "A", mencetak 1, lalu perintah break menghentikan blok switch.',
      },
      {
        'code':
            'let v=2;\nswitch(v){\ncase 1: log("X");\ndefault: log("Y");\n}',
        'options': ['A. X', 'B. Y', 'C. XY', 'D. Kosong'],
        'correct': 'B. Y',
        'explanation': 'Tidak ada case bernilai 2 sehingga eksekusi langsung masuk ke blok default yang mencetak "Y".',
      },
      {
        'code': 'switch("B"){\ncase "A": log(1); break;\ncase "B": log(2); break;\n}',
        'options': ['A. 1', 'B. 2', 'C. 3', 'D. Error'],
        'correct': 'B. 2',
        'explanation': 'Ekspresi "B" cocok dengan case "B" sehingga menghasilkan keluaran 2.',
      },
      {
        'code':
            'switch(10){\ncase "10": log("T"); break;\ndefault: log("F");\n}',
        'options': ['A. T', 'B. F', 'C. Error', 'D. NaN'],
        'correct': 'B. F',
        'explanation': 'Pernyataan switch menggunakan perbandingan identik (===); angka 10 tidak identik dengan teks "10".',
      },
      {
        'code': 'let x=0;\nswitch(x){\ncase false: log("F"); break;\ndefault: log("D");\n}',
        'options': ['A. F', 'B. D', 'C. FD', 'D. Error'],
        'correct': 'B. D',
        'explanation': 'Karena tipe number (0) tidak identik dengan boolean (false), blok default dijalankan dan mencetak "D".',
      },
    ],
    // Level 8: Perulangan for
    [
      {
        'code': 'for(let i=0; i<3; i++){\n log(i);\n}',
        'options': ['A. 0 1 2', 'B. 1 2 3', 'C. 0 1 2 3', 'D. 1 2'],
        'correct': 'A. 0 1 2',
        'explanation': 'Perulangan dimulai dari i = 0 dan berhenti sebelum i mencapai 3, sehingga mencetak 0, 1, dan 2.',
      },
      {
        'code': 'let s=0;\nfor(let i=1; i<=3; i++) s+=i;\nlog(s);',
        'options': ['A. 3', 'B. 5', 'C. 6', 'D. 9'],
        'correct': 'C. 6',
        'explanation': 'Variabel s mengakumulasi nilai i dari 1 sampai 3 (0 + 1 + 2 + 3), menghasilkan total 6.',
      },
      {
        'code': 'for(let i=3; i>0; i--){\n log(i);\n}',
        'options': ['A. 3 2 1', 'B. 3 2 1 0', 'C. 2 1 0', 'D. 1 2 3'],
        'correct': 'A. 3 2 1',
        'explanation': 'Pencacah i berkurang satu per iterasi (i--) mulai dari 3 selama i > 0, menghasilkan 3, 2, 1.',
      },
      {
        'code': 'for(let i=0; i<5; i+=2){\n log(i);\n}',
        'options': ['A. 0 1 2', 'B. 0 2 4', 'C. 2 4', 'D. 0 2 4 6'],
        'correct': 'B. 0 2 4',
        'explanation': 'Pencacah i bertambah 2 setiap langkah (i += 2) di bawah batas 5, sehingga mencetak 0, 2, dan 4.',
      },
      {
        'code': 'let x=0;\nfor(let i=0; i<10; i++){ x++; break; }',
        'options': ['A. 1', 'B. 10', 'C. 0', 'D. Error'],
        'correct': 'A. 1',
        'explanation': 'Pada iterasi pertama x bertambah menjadi 1, lalu perintah break langsung menghentikan perulangan.',
      },
    ],
    // Level 9: Perulangan while & do-while
    [
      {
        'code': 'let i=0;\nwhile(i<2){\n log(i); i++;\n}',
        'options': ['A. 0 1', 'B. 1 2', 'C. 0 1 2', 'D. 0'],
        'correct': 'A. 0 1',
        'explanation': 'Perulangan while berjalan selama i < 2, sehingga mencetak nilai 0 dan 1 lalu berhenti saat i = 2.',
      },
      {
        'code': 'let a=3;\nwhile(a>1){\n log(a); a--;\n}',
        'options': ['A. 3 2 1', 'B. 3 2', 'C. 2 1', 'D. 3'],
        'correct': 'B. 3 2',
        'explanation': 'Syarat perulangan adalah a > 1; saat a bernilai 1 kondisi menjadi salah sehingga hanya mencetak 3 dan 2.',
      },
      {
        'code': 'let x=0;\ndo { x++; } while(x<0);\nlog(x);',
        'options': ['A. 0', 'B. 1', 'C. -1', 'D. Error'],
        'correct': 'B. 1',
        'explanation': 'Struktur do-while selalu mengeksekusi blok kode minimal satu kali sebelum memeriksa syarat perulangan.',
      },
      {
        'code': 'let k=0;\nwhile(false){\n k++;\n}\nlog(k);',
        'options': ['A. 0', 'B. 1', 'C. Infinity', 'D. Error'],
        'correct': 'A. 0',
        'explanation': 'Karena syarat while langsung bernilai false sejak awal, blok k++ tidak pernah dijalankan sehingga k tetap 0.',
      },
      {
        'code': 'let i=5;\nwhile(i<5){\n log(i);\n}',
        'options': ['A. 5', 'B. Kosong', 'C. Error', 'D. Infinity'],
        'correct': 'B. Kosong',
        'explanation': 'Syarat 5 < 5 bernilai false sehingga badan perulangan dilewati dan tidak ada keluaran yang dicetak.',
      },
    ],
    // Level 10: Dasar Array
    [
      {
        'code': 'let a = [10, 20, 30];\nlog(a[0]);',
        'options': ['A. 10', 'B. 20', 'C. 30', 'D. undefined'],
        'correct': 'A. 10',
        'explanation': 'Pengindeksan array dimulai dari indeks ke-0, sehingga a[0] merujuk pada elemen pertama yaitu 10.',
      },
      {
        'code': 'let x = ["A", "B", "C"];\nlog(x[2]);',
        'options': ['A. A', 'B. B', 'C. C', 'D. Error'],
        'correct': 'C. C',
        'explanation': 'Indeks 0 adalah "A", indeks 1 adalah "B", dan indeks 2 merujuk pada elemen ketiga yaitu "C".',
      },
      {
        'code': 'let arr = [5, 10];\nlog(arr.length);',
        'options': ['A. 1', 'B. 2', 'C. 3', 'D. 0'],
        'correct': 'B. 2',
        'explanation': 'Properti length mengembalikan jumlah total elemen di dalam larik, yaitu 2 elemen.',
      },
      {
        'code': 'let z = [1, 2];\nz[0] = 9;\nlog(z[0]);',
        'options': ['A. 1', 'B. 2', 'C. 9', 'D. Error'],
        'correct': 'C. 9',
        'explanation': 'Elemen pertama larik z pada indeks 0 diperbarui nilainya dari 1 menjadi 9.',
      },
      {
        'code': 'let a = [10, 20];\nlog(a[5]);',
        'options': ['A. Error', 'B. undefined', 'C. null', 'D. 0'],
        'correct': 'B. undefined',
        'explanation': 'Mengakses nomor indeks di luar batas panjang larik mengembalikan nilai undefined.',
      },
    ],
    // Level 11: Metode Array
    [
      {
        'code': 'let a = [1];\na.push(2);\nlog(a);',
        'options': ['A. [1]', 'B. [2]', 'C. [1, 2]', 'D. Error'],
        'correct': 'C. [1, 2]',
        'explanation': 'Metode push(2) menambahkan elemen baru ke bagian akhir larik sehingga menjadi [1, 2].',
      },
      {
        'code': 'let a = [1, 2];\na.pop();\nlog(a);',
        'options': ['A. [1]', 'B. [2]', 'C. []', 'D. Error'],
        'correct': 'A. [1]',
        'explanation': 'Metode pop() menghapus elemen terakhir dari larik sehingga menyisakan [1].',
      },
      {
        'code': 'let x = [1, 2];\nx.unshift(0);\nlog(x[0]);',
        'options': ['A. 1', 'B. 2', 'C. 0', 'D. Error'],
        'correct': 'C. 0',
        'explanation': 'Metode unshift(0) menyisipkan elemen 0 pada posisi paling depan (indeks ke-0) larik.',
      },
      {
        'code': 'let z = [1, 2];\nz.shift();\nlog(z);',
        'options': ['A. [1]', 'B. [2]', 'C. []', 'D. Error'],
        'correct': 'B. [2]',
        'explanation': 'Metode shift() menghapus elemen pertama dari larik sehingga elemen yang tersisa adalah [2].',
      },
      {
        'code': 'let a = [1, 2];\nlog(a.indexOf(2));',
        'options': ['A. 0', 'B. 1', 'C. 2', 'D. -1'],
        'correct': 'B. 1',
        'explanation': 'Metode indexOf(2) mencari posisi nilai 2 di dalam larik dan menemukan lokasinya pada indeks ke-1.',
      },
    ],
    // Level 12: Dasar Fungsi
    [
      {
        'code': 'function s() { return 5; }\nlog(s());',
        'options': ['A. 5', 'B. s', 'C. undefined', 'D. Error'],
        'correct': 'A. 5',
        'explanation': 'Pemanggilan s() mengeksekusi fungsi dan mengembalikan nilai 5 melalui pernyataan return.',
      },
      {
        'code': 'function p() { log("A"); }\np();',
        'options': ['A. A', 'B. undefined', 'C. Error', 'D. Kosong'],
        'correct': 'A. A',
        'explanation': 'Fungsi p() menjalankan instruksi di dalam tubuhnya saat dipanggil sehingga mencetak "A".',
      },
      {
        'code': 'function x() { return; }\nlog(x());',
        'options': ['A. null', 'B. undefined', 'C. 0', 'D. Error'],
        'correct': 'B. undefined',
        'explanation': 'Pernyataan return yang tidak diikuti nilai kembalian akan menghasilkan undefined.',
      },
      {
        'code': 'let f = function() { return 2; };\nlog(f());',
        'options': ['A. 2', 'B. f', 'C. undefined', 'D. Error'],
        'correct': 'A. 2',
        'explanation': 'Function expression yang disimpan ke dalam variabel f dapat dipanggil dengan f() dan mengembalikan 2.',
      },
      {
        'code': 'function a() { return 1+1; }\nlog(a);',
        'options': ['A. 2', 'B. [Function]', 'C. undefined', 'D. Error'],
        'correct': 'B. [Function]',
        'explanation': 'Penulisan a tanpa tanda kurung () merujuk pada referensi objek fungsinya, bukan hasil eksekusinya.',
      },
    ],
    // Level 13: Parameter Fungsi
    [
      {
        'code': 'function t(a, b) { return a+b; }\nlog(t(2,3));',
        'options': ['A. 23', 'B. 5', 'C. NaN', 'D. Error'],
        'correct': 'B. 5',
        'explanation': 'Argumen 2 dan 3 diteruskan ke parameter a dan b, lalu dijumlahkan menghasilkan 5.',
      },
      {
        'code': 'function h(n) { return "Hai "+n; }\nlog(h("Al"));',
        'options': ['A. Hai Al', 'B. Hai n', 'C. Error', 'D. Hai'],
        'correct': 'A. Hai Al',
        'explanation': 'Operator + menggabungkan string "Hai " dengan nilai parameter n ("Al") menjadi "Hai Al".',
      },
      {
        'code': 'function m(x) { return x*2; }\nlog(m(4));',
        'options': ['A. 8', 'B. 6', 'C. 2', 'D. Error'],
        'correct': 'A. 8',
        'explanation': 'Parameter x menerima nilai 4 lalu dikalikan 2 menghasilkan nilai kembalian 8.',
      },
      {
        'code': 'function a(x,y=2){ return x+y; }\nlog(a(5));',
        'options': ['A. 5', 'B. 7', 'C. NaN', 'D. Error'],
        'correct': 'B. 7',
        'explanation': 'Karena argumen kedua tidak dikirim, parameter y menggunakan nilai bawaan (default) 2 sehingga 5 + 2 = 7.',
      },
      {
        'code': 'function k(a) { return a; }\nlog(k());',
        'options': ['A. null', 'B. 0', 'C. undefined', 'D. Error'],
        'correct': 'C. undefined',
        'explanation': 'Parameter a yang tidak menerima argumen saat pemanggilan fungsi bernilai undefined.',
      },
    ],
    // Level 14: Arrow Function
    [
      {
        'code': 'const f = () => 5;\nlog(f());',
        'options': ['A. 5', 'B. undefined', 'C. Error', 'D. null'],
        'correct': 'A. 5',
        'explanation': 'Arrow function satu baris tanpa kurung kurawal otomatis mengembalikan nilai ekspresi di sebelah kanan panah.',
      },
      {
        'code': 'const k = (x) => x*2;\nlog(k(3));',
        'options': ['A. 6', 'B. 5', 'C. Error', 'D. undefined'],
        'correct': 'A. 6',
        'explanation': 'Parameter x bernilai 3 dikalikan 2 dan dikembalikan secara implisit menghasilkan 6.',
      },
      {
        'code': 'const a = (x,y) => x+y;\nlog(a(1,2));',
        'options': ['A. 3', 'B. 12', 'C. Error', 'D. undefined'],
        'correct': 'A. 3',
        'explanation': 'Arrow function menerima dua parameter (1 dan 2) serta mengembalikan hasil penjumlahannya yaitu 3.',
      },
      {
        'code': 'const n = () => { return "X"; };\nlog(n());',
        'options': ['A. X', 'B. return X', 'C. Error', 'D. undefined'],
        'correct': 'A. X',
        'explanation': 'Jika menggunakan blok kurung kurawal {}, kata kunci return diperlukan untuk mengembalikan nilai "X".',
      },
      {
        'code': 'const c = x => x;\nlog(c("Y"));',
        'options': ['A. x', 'B. Y', 'C. Error', 'D. undefined'],
        'correct': 'B. Y',
        'explanation': 'Arrow function dengan satu parameter boleh ditulis tanpa tanda kurung dan mengembalikan argumen "Y".',
      },
    ],
    // Level 15: Dasar Objek
    [
      {
        'code': 'let o = {a: 1};\nlog(o.a);',
        'options': ['A. 1', 'B. a', 'C. undefined', 'D. Error'],
        'correct': 'A. 1',
        'explanation': 'Notasi titik (o.a) mengakses nilai yang tersimpan pada kunci properti a di dalam objek o.',
      },
      {
        'code': 'let u = {nama: "Z"};\nlog(u["nama"]);',
        'options': ['A. nama', 'B. Z', 'C. undefined', 'D. Error'],
        'correct': 'B. Z',
        'explanation': 'Bracket notation u["nama"] mengakses properti objek menggunakan nama kunci bertipe string.',
      },
      {
        'code': 'let d = {x: 5};\nd.x = 9;\nlog(d.x);',
        'options': ['A. 5', 'B. 9', 'C. undefined', 'D. Error'],
        'correct': 'B. 9',
        'explanation': 'Nilai properti di dalam objek dapat diperbarui secara langsung; d.x berubah dari 5 menjadi 9.',
      },
      {
        'code': 'let k = {};\nk.id = 1;\nlog(k.id);',
        'options': ['A. null', 'B. 1', 'C. undefined', 'D. Error'],
        'correct': 'B. 1',
        'explanation': 'Properti baru id dapat ditambahkan secara dinamis ke objek kosong k dengan nilai 1.',
      },
      {
        'code': 'let p = {a: 1};\nlog(p.b);',
        'options': ['A. null', 'B. 0', 'C. undefined', 'D. Error'],
        'correct': 'C. undefined',
        'explanation': 'Mengakses properti b yang belum didefinisikan pada objek p menghasilkan undefined.',
      },
    ],
    // Level 16: Metode Objek & this
    [
      {
        'code': 'let o = { x:1, g:function(){return 2;} };\nlog(o.g());',
        'options': ['A. 1', 'B. 2', 'C. undefined', 'D. Error'],
        'correct': 'B. 2',
        'explanation': 'Properti g berisi fungsi (metode objek) yang ketika dipanggil mengembalikan nilai 2.',
      },
      {
        'code': 'let u = { n:"A", s(){return this.n;} };\nlog(u.s());',
        'options': ['A. A', 'B. n', 'C. undefined', 'D. Error'],
        'correct': 'A. A',
        'explanation': 'Kata kunci this di dalam metode reguler merujuk pada objek pemiliknya (u), sehingga this.n bernilai "A".',
      },
      {
        'code': 'let c = { v:5, ad(){this.v++;} };\nc.ad(); log(c.v);',
        'options': ['A. 5', 'B. 6', 'C. undefined', 'D. Error'],
        'correct': 'B. 6',
        'explanation': 'Metode ad() menaikkan nilai properti this.v milik objek c dari 5 menjadi 6.',
      },
      {
        'code': 'let m = { a:1, b:()=>this.a };\nlog(m.b());',
        'options': ['A. 1', 'B. undefined', 'C. Error', 'D. null'],
        'correct': 'B. undefined',
        'explanation': 'Arrow function tidak memiliki konteks this sendiri sehingga this.a tidak merujuk ke properti objek m.',
      },
      {
        'code': 'let o = { f(){return "O";} };\nlog(o["f"]());',
        'options': ['A. f', 'B. O', 'C. undefined', 'D. Error'],
        'correct': 'B. O',
        'explanation': 'Metode objek dapat diakses menggunakan bracket notation o["f"] lalu dieksekusi dengan tanda kurung ().',
      },
    ],
    // Level 17: Array of Objects
    [
      {
        'code': 'let a = [{id:1}, {id:2}];\nlog(a[1].id);',
        'options': ['A. 1', 'B. 2', 'C. undefined', 'D. Error'],
        'correct': 'B. 2',
        'explanation': 'a[1] mengambil objek kedua pada larik, kemudian .id membaca nilai propertinya yaitu 2.',
      },
      {
        'code': 'let d = [{x:"A"}];\nlog(d[0].x);',
        'options': ['A. A', 'B. x', 'C. undefined', 'D. Error'],
        'correct': 'A. A',
        'explanation': 'Elemen indeks ke-0 berupa objek {x: "A"}, sehingga properti x bernilai "A".',
      },
      {
        'code': 'let a = [{n:"A"}];\na.push({n:"B"});\nlog(a.length);',
        'options': ['A. 1', 'B. 2', 'C. 3', 'D. Error'],
        'correct': 'B. 2',
        'explanation': 'Metode push menambahkan satu objek baru ke dalam larik sehingga jumlah elemennya menjadi 2.',
      },
      {
        'code': 'let x = [{v:1}];\nx[0].v = 5;\nlog(x[0].v);',
        'options': ['A. 1', 'B. 5', 'C. undefined', 'D. Error'],
        'correct': 'B. 5',
        'explanation': 'Properti v pada objek pertama (x[0]) diubah nilainya dari 1 menjadi 5.',
      },
      {
        'code': 'let arr = [{a:1}];\nlog(arr[1]);',
        'options': ['A. 1', 'B. null', 'C. undefined', 'D. Error'],
        'correct': 'C. undefined',
        'explanation': 'Larik hanya memiliki 1 elemen di indeks 0, sehingga elemen pada indeks 1 bernilai undefined.',
      },
    ],
    // Level 18: Manipulasi String
    [
      {
        'code': 'let s = "Halo";\nlog(s.length);',
        'options': ['A. 3', 'B. 4', 'C. 5', 'D. Error'],
        'correct': 'B. 4',
        'explanation': 'Properti length pada tipe data string menghitung banyaknya karakter penyusun kata "Halo", yaitu 4.',
      },
      {
        'code': 'let a = "ab";\nlog(a.toUpperCase());',
        'options': ['A. AB', 'B. ab', 'C. Ab', 'D. Error'],
        'correct': 'A. AB',
        'explanation': 'Metode toUpperCase() mengonversi seluruh huruf pada string menjadi huruf kapital ("AB").',
      },
      {
        'code': 'let x = "A,B";\nlog(x.split(",")[0]);',
        'options': ['A. A,B', 'B. A', 'C. B', 'D. Error'],
        'correct': 'B. A',
        'explanation': 'Metode split(",") memecah teks menjadi larik ["A", "B"], dan indeks ke-0 mengambil elemen "A".',
      },
      {
        'code': 'let k = "Code";\nlog(k.charAt(1));',
        'options': ['A. C', 'B. o', 'C. d', 'D. e'],
        'correct': 'B. o',
        'explanation': 'Metode charAt(1) mengambil karakter pada indeks ke-1 (karakter kedua) dari kata "Code", yaitu "o".',
      },
      {
        'code': 'let w = "  hi  ";\nlog(w.trim().length);',
        'options': ['A. 6', 'B. 4', 'C. 2', 'D. Error'],
        'correct': 'C. 2',
        'explanation': 'Metode trim() menghapus spasi kosong di awal dan akhir teks sehingga tersisa "hi" dengan panjang 2 karakter.',
      },
    ],
    // Level 19: Penanganan Eksepsi try-catch
    [
      {
        'code': 'try { throw "Err"; } catch(e) { log(e); }',
        'options': ['A. Err', 'B. undefined', 'C. Error', 'D. Kosong'],
        'correct': 'A. Err',
        'explanation': 'Pernyataan throw melempar nilai "Err" yang kemudian ditangkap oleh parameter e pada blok catch.',
      },
      {
        'code': 'try { log("A"); } catch(e) { log("B"); }',
        'options': ['A. A', 'B. B', 'C. A B', 'D. Error'],
        'correct': 'A. A',
        'explanation': 'Karena tidak terjadi kesalahan di dalam blok try, blok catch tidak dijalankan dan keluaran hanya "A".',
      },
      {
        'code': 'try { log(a); } catch(e) { log("C"); }',
        'options': ['A. undefined', 'B. a', 'C. C', 'D. Error'],
        'correct': 'C. C',
        'explanation': 'Variabel a belum dideklarasikan sehingga memicu ReferenceError yang ditangani oleh blok catch ("C").',
      },
      {
        'code': 'try { throw 1; } catch(e) { log(e+1); }',
        'options': ['A. 1', 'B. 2', 'C. undefined', 'D. Error'],
        'correct': 'B. 2',
        'explanation': 'Nilai numerik 1 dilempar ke parameter e pada catch, kemudian dijumlahkan dengan 1 menghasilkan 2.',
      },
      {
        'code': 'try { log("X"); } finally { log("Y"); }',
        'options': ['A. X', 'B. Y', 'C. X Y', 'D. Error'],
        'correct': 'C. X Y',
        'explanation': 'Blok finally selalu dijalankan setelah blok try selesai dieksekusi, sehingga mencetak "X" lalu "Y".',
      },
    ],
    // Level 20: Integrasi & Logika Lanjutan
    [
      {
        'code': 'let x=0;\nfor(let i=1;i<4;i++) x+=i;\nlog(x);',
        'options': ['A. 3', 'B. 6', 'C. 4', 'D. 10'],
        'correct': 'B. 6',
        'explanation': 'Perulangan menjumlahkan angka 1 + 2 + 3 ke dalam variabel x sehingga menghasilkan nilai akhir 6.',
      },
      {
        'code': 'let a=[1,2,3];\nlog(a.reduce((s,c)=>s+c,0));',
        'options': ['A. 3', 'B. 5', 'C. 6', 'D. Error'],
        'correct': 'C. 6',
        'explanation': 'Metode reduce mengakumulasi seluruh elemen larik [1, 2, 3] dimulai dari nilai awal 0 menjadi 6.',
      },
      {
        'code': 'let s="121";\nlog(s===s.split("").reverse().join(""));',
        'options': ['A. true', 'B. false', 'C. Error', 'D. null'],
        'correct': 'A. true',
        'explanation': 'String "121" dipecah, dibalik urutannya, dan digabung kembali tetap menghasilkan "121" (palindrom -> true).',
      },
      {
        'code': 'let f = n => n<2 ? 1 : n*f(n-1);\nlog(f(3));',
        'options': ['A. 3', 'B. 6', 'C. 9', 'D. Error'],
        'correct': 'B. 6',
        'explanation': 'Fungsi rekursif menghitung faktorial 3! (3 * 2 * 1) dan berhenti pada basis n < 2, menghasilkan 6.',
      },
      {
        'code': 'let a=[1,2];\nlet b=[...a,3];\nlog(b.length);',
        'options': ['A. 2', 'B. 3', 'C. 4', 'D. Error'],
        'correct': 'B. 3',
        'explanation': 'Spread operator (...a) menyalin seluruh isi larik a dan menambahkan 3 sehingga larik b memiliki 3 elemen.',
      },
    ],
  ];

  @override
  void initState() {
    super.initState();
    _initGame();
  }

  void _initGame() {
    _game = CodeHunterGame(
      levelName: widget.levelFile,
      onLevelCompleted: _showWinDialog,
      onQuizEncounter: _showQuizDialog,
      onGameOver: _showGameOverDialog,
    );
  }

  // =========================================================
  // FUNGSI KENDALI SENTUH (ENGINE INPUT BRIDGE)
  // =========================================================
  void _moveLeft() {
    try {
      (_game.player as dynamic).moveLeft();
    } catch (_) {}
  }

  void _moveRight() {
    try {
      (_game.player as dynamic).moveRight();
    } catch (_) {}
  }

  void _stopMove() {
    try {
      (_game.player as dynamic).stopMoving();
    } catch (_) {}
  }

  void _jump() {
    try {
      (_game.player as dynamic).jump();
    } catch (_) {}
  }

  void _action() {
    try {
      (_game.player as dynamic).attack();
    } catch (_) {}
  }

  // =========================================================
  // DIALOG PAUSE MENU
  // =========================================================
  void _showPauseDialog() {
    _stopMove();
    _game.pauseEngine();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E2430),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFF38BDF8), width: 2.5),
        ),
        title: Column(
          children: [
            const Icon(
              Icons.pause_circle_filled_rounded,
              color: Color(0xFF38BDF8),
              size: 42,
            ),
            const SizedBox(height: 8),
            const Text(
              'PERMAINAN DIJEDA',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 18,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Level ${widget.levelIndex + 1}',
              style: const TextStyle(
                color: Colors.white60,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow_rounded, color: Colors.white),
                label: const Text(
                  'LANJUTKAN',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                  _game.resumeEngine();
                },
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.replay_rounded, color: Colors.black87),
                label: const Text(
                  'ULANGI LEVEL',
                  style: TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB800),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                  setState(() {
                    _initGame();
                  });
                },
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(
                  Icons.exit_to_app_rounded,
                  color: Colors.redAccent,
                ),
                label: const Text(
                  'KELUAR KE PETA LEVEL',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.redAccent, width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // DIALOG KUIS & UMPAN BALIK PEMBAHASAN KODE (CODE EXPLANATION)
  // =========================================================
  void _showQuizDialog(EnemyComponent enemy) {
    _stopMove();
    final List levelQuestions = _allQuestions[widget.levelIndex] as List;
    final Map q =
        levelQuestions[enemy.questionIndex % levelQuestions.length] as Map;
    final List options = q['options'] as List;
    final String correct = q['correct'] as String;
    final String code = q['code'] as String;
    final String explanation = q['explanation'] as String;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF6FF),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xFFBFDBFE)),
                        ),
                        child: Text(
                          'EVALUASI LEVEL ${widget.levelIndex + 1}',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF2563EB),
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Soal #${enemy.questionIndex + 1}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Tentukan keluaran (output) dari potongan kode berikut:',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      code,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 13.5,
                        color: Color(0xFFF8FAFC),
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _buildAnswerBtn(
                          options[0] as String,
                          options[0] == correct,
                          correct,
                          explanation,
                          enemy,
                          dialogCtx,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildAnswerBtn(
                          options[1] as String,
                          options[1] == correct,
                          correct,
                          explanation,
                          enemy,
                          dialogCtx,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _buildAnswerBtn(
                          options[2] as String,
                          options[2] == correct,
                          correct,
                          explanation,
                          enemy,
                          dialogCtx,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildAnswerBtn(
                          options[3] as String,
                          options[3] == correct,
                          correct,
                          explanation,
                          enemy,
                          dialogCtx,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnswerBtn(
    String selectedOption,
    bool isCorrect,
    String correctOption,
    String explanation,
    EnemyComponent enemy,
    BuildContext dialogCtx,
  ) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF1E293B),
        backgroundColor: const Color(0xFFF8FAFC),
        side: const BorderSide(color: Color(0xFFCBD5E1), width: 1.5),
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: () {
        Navigator.pop(dialogCtx);

        if (isCorrect) {
          AudioManager.instance.playQuizCorrect();
        } else {
          AudioManager.instance.playQuizWrong();
        }

        // Catat progres misi harian otomatis (Konsistensi Logika: 5 jawaban benar beruntun)
        GlobalState.instance.recordQuizAnswer(isCorrect);

        // Tampilkan umpan balik pembahasan kode sebelum permainan dilanjutkan
        _showExplanationDialog(
          isCorrect: isCorrect,
          selectedOption: selectedOption,
          correctOption: correctOption,
          explanation: explanation,
          enemy: enemy,
        );
      },
      child: Text(
        selectedOption,
        textAlign: TextAlign.center,
        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5),
      ),
    );
  }

  void _showExplanationDialog({
    required bool isCorrect,
    required String selectedOption,
    required String correctOption,
    required String explanation,
    required EnemyComponent enemy,
  }) {
    final Color statusColor = isCorrect
        ? const Color(0xFF10B981)
        : const Color(0xFFEF4444);
    final Color statusBg = isCorrect
        ? const Color(0xFFECFDF5)
        : const Color(0xFFFEF2F2);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (expCtx) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Status Jawaban
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: statusBg,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: statusColor.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isCorrect
                              ? Icons.check_circle_rounded
                              : Icons.cancel_rounded,
                          color: statusColor,
                          size: 24,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isCorrect
                                    ? 'JAWABAN TEPAT (+100 SKOR)'
                                    : 'JAWABAN KURANG TEPAT (NYAWA -1)',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  color: statusColor,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                isCorrect
                                    ? 'Pilihan Anda: $selectedOption'
                                    : 'Pilihan Anda: $selectedOption  •  Kunci: $correctOption',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF475569),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Kotak Pembahasan Konsep (Gaya Clean EdTech)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.menu_book_rounded,
                              size: 15,
                              color: Color(0xFF2563EB),
                            ),
                            SizedBox(width: 6),
                            Text(
                              'PEMBAHASAN KONSEP',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF2563EB),
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          explanation,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF334155),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(expCtx);
                        if (isCorrect) {
                          enemy.onDefeated();
                          _game.addScore(100);
                        } else {
                          _game.player.takeDamage();
                        }
                        _game.resumeEngine();
                      },
                      child: const Text(
                        'LANJUTKAN PERMAINAN',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showGameOverDialog() {
    AudioManager.instance.playGameOver();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E2430),
        shape: Border.all(color: Colors.redAccent, width: 4),
        title: const Text(
          'GAME OVER',
          style: TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.w900,
            fontSize: 20,
          ),
        ),
        content: const Text(
          'Nyawamu telah habis. Ingin mencoba kembali?',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFB800),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              setState(() {
                _initGame();
              });
            },
            child: const Text(
              'COBA LAGI',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text(
              'KELUAR',
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showWinDialog() {
    AudioManager.instance.playLevelWin();

    // Simpan bonus koin dan catat penyelesaian level ke misi harian otomatis
    GlobalState.instance.addCoins(100);
    GlobalState.instance.recordLevelCompleted(
      widget.levelIndex + 1,
      remainingLives: _game.lives,
    );

    if (widget.levelIndex + 1 == globalUnlockedLevel &&
        globalUnlockedLevel < 20) {
      globalUnlockedLevel++;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFFFEF3C7),
        shape: Border.all(color: const Color(0xFFD97706), width: 4),
        title: const Text(
          'LEVEL SELESAI!',
          style: TextStyle(
            color: Color(0xFFD97706),
            fontWeight: FontWeight.w900,
            fontSize: 22,
          ),
        ),
        content: Text(
          'Luar biasa! Kamu berhasil menaklukkan Level ${widget.levelIndex + 1}.\nKamu mendapatkan bonus +100 Koin Emas dan level selanjutnya sekarang terbuka!',
          style: const TextStyle(
            color: Color(0xFF92400E),
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text(
              'LANJUT',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. LAYAR UTAMA FLAME ENGINE
          GameWidget(game: _game),

          // 2. LAPISAN PAUSE BUTTON & VIRTUAL ON-SCREEN GAMEPAD
          SafeArea(
            child: Stack(
              children: [
                // --- POJOK KANAN ATAS: TOMBOL PAUSE ---
                Positioned(
                  top: 52,
                  right: 20,
                  child: Listener(
                    behavior: HitTestBehavior.opaque,
                    onPointerDown: (_) => _showPauseDialog(),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F172A).withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.4),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.25),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.pause_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),

                // --- KIRI BAWAH: TOMBOL ARAH (KIRI & KANAN) ---
                Positioned(
                  left: 28,
                  bottom: 24,
                  child: Row(
                    children: [
                      _buildHoldButton(
                        icon: Icons.keyboard_arrow_left_rounded,
                        label: 'KIRI',
                        onHoldStart: _moveLeft,
                        onHoldEnd: _stopMove,
                      ),
                      const SizedBox(width: 16),
                      _buildHoldButton(
                        icon: Icons.keyboard_arrow_right_rounded,
                        label: 'KANAN',
                        onHoldStart: _moveRight,
                        onHoldEnd: _stopMove,
                      ),
                    ],
                  ),
                ),

                // --- KANAN BAWAH: TOMBOL AKSI & LOMPAT ---
                Positioned(
                  right: 28,
                  bottom: 24,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildTapButton(
                        icon: Icons.flash_on_rounded,
                        label: 'AKSI',
                        accentColor: const Color(0xFFF59E0B),
                        size: 64,
                        onTap: _action,
                      ),
                      const SizedBox(width: 18),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 14.0),
                        child: _buildTapButton(
                          icon: Icons.keyboard_double_arrow_up_rounded,
                          label: 'LOMPAT',
                          accentColor: const Color(0xFF10B981),
                          size: 74,
                          onTap: _jump,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET TOMBOL TAHAN (KIRI / KANAN) DENGAN ISOLASI SENTUHAN
  Widget _buildHoldButton({
    required IconData icon,
    required String label,
    required VoidCallback onHoldStart,
    required VoidCallback onHoldEnd,
  }) {
    return Listener(
      behavior: HitTestBehavior.opaque,
      onPointerDown: (_) => onHoldStart(),
      onPointerUp: (_) => onHoldEnd(),
      onPointerCancel: (_) => onHoldEnd(),
      child: Container(
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A).withValues(alpha: 0.55),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.35),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 34),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 8,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET TOMBOL KETUK (LOMPAT / AKSI) DENGAN ISOLASI SENTUHAN
  Widget _buildTapButton({
    required IconData icon,
    required String label,
    required Color accentColor,
    required double size,
    required VoidCallback onTap,
  }) {
    return Listener(
      behavior: HitTestBehavior.opaque,
      onPointerDown: (_) => onTap(),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: accentColor.withValues(alpha: 0.25),
          shape: BoxShape.circle,
          border: Border.all(
            color: accentColor.withValues(alpha: 0.8),
            width: 2.5,
          ),
          boxShadow: [
            BoxShadow(
              color: accentColor.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: size * 0.45),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
