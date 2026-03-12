import 'dart:io';
import 'dart:math';

void main() {
  bool isRunning = true;

  while (isRunning) {
    print('\n=== MENU TUGAS LATIHAN 2 ===');
    print('1. Syarat Memilih (Berdasarkan Usia)');
    print('2. Tentukan Angka Positif/Negatif/Nol');
    print('3. Hitung Faktorial');
    print('4. Tebak Angka (1-10)');
    print('5. Balik Urutan Daftar Angka');
    print('6. Cek Tahun Kabisat');
    print('7. Cek Hari Kerja atau Akhir Pekan');
    print('8. Hitung Jumlah Digit Angka');
    print('9. Tebak Angka (1-100)');
    print('10. Hitung Panjang Kata dalam Daftar');
    print('0. Keluar');
    stdout.write('Pilih menu (0-10): ');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        cekSyaratMemilih();
        break;
      case '2':
        cekAngkaPositifNegatif();
        break;
      case '3':
        hitungFaktorial();
        break;
      case '4':
        tebakAngka10();
        break;
      case '5':
        balikUrutanDaftar();
        break;
      case '6':
        cekTahunKabisat();
        break;
      case '7':
        cekHariKerjaAkhirPekan();
        break;
      case '8':
        hitungJumlahDigit();
        break;
      case '9':
        tebakAngka100();
        break;
      case '10':
        hitungPanjangKata();
        break;
      case '0':
        isRunning = false;
        print('Keluar dari program. Terima kasih!');
        break;
      default:
        print('Pilihan tidak valid. Silakan coba lagi.');
    }
  }
}

void cekSyaratMemilih() {
  print('\n-- 1. Syarat Memilih --');
  stdout.write('Masukkan usia Anda: ');
  String? input = stdin.readLineSync();
  if (input != null) {
    int? age = int.tryParse(input);
    if (age != null) {
      if (age >= 17) {
        print('Anda memenuhi syarat untuk memilih.');
      } else {
        print('Anda belum memenuhi syarat untuk memilih.');
      }
    } else {
      print('Input tidak valid. Harap masukkan angka.');
    }
  }
}

void cekAngkaPositifNegatif() {
  print('\n-- 2. Tentukan Angka Positif/Negatif/Nol --');
  stdout.write('Masukkan sebuah angka: ');
  String? input = stdin.readLineSync();
  if (input != null) {
    int? number = int.tryParse(input);
    if (number != null) {
      switch (number.sign) {
        case 1:
          print('Angka $number adalah angka positif.');
          break;
        case -1:
          print('Angka $number adalah angka negatif.');
          break;
        case 0:
          print('Angka tersebut adalah nol.');
          break;
      }
    } else {
      print('Input tidak valid. Harap masukkan angka.');
    }
  }
}

void hitungFaktorial() {
  print('\n-- 3. Hitung Faktorial --');
  stdout.write('Masukkan sebuah angka untuk dihitung faktorialnya: ');
  String? input = stdin.readLineSync();
  if (input != null) {
    int? n = int.tryParse(input);
    if (n != null && n >= 0) {
      int factorial = 1;
      int i = n;
      while (i > 0) {
        factorial *= i;
        i--;
      }
      print('Faktorial dari $n adalah $factorial');
    } else {
      print('Input tidak valid. Harap masukkan bilangan bulat positif (>= 0).');
    }
  }
}

void tebakAngka10() {
  print('\n-- 4. Tebak Angka (1-10) --');
  int target = Random().nextInt(10) + 1;
  int guess = 0;

  do {
    stdout.write('Tebak angka antara 1 dan 10: ');
    String? input = stdin.readLineSync();
    if (input != null) {
      guess = int.tryParse(input) ?? 0;
      if (guess != target && guess != 0) {
        print('Tebakan salah, coba lagi!');
      } else if (guess == 0) {
        print('Input tidak valid. Masukkan angka!');
      }
    }
  } while (guess != target);

  print('Selamat! Anda menebak angka yang benar: $target');
}

void balikUrutanDaftar() {
  print('\n-- 5. Balik Urutan Daftar Angka --');
  List<int> numbers = [10, 20, 30, 40, 50];
  print('Daftar awal: $numbers');
  print('Elemen dalam urutan terbalik menggunakan for-in:');
  for (var element in numbers.reversed) {
    print(element);
  }
}

void cekTahunKabisat() {
  print('\n-- 6. Cek Tahun Kabisat --');
  stdout.write('Masukkan tahun: ');
  String? input = stdin.readLineSync();
  if (input != null) {
    int? year = int.tryParse(input);
    if (year != null) {
      if ((year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)) {
        print('$year adalah tahun kabisat.');
      } else {
        print('$year bukan tahun kabisat.');
      }
    } else {
      print('Input tidak valid. Harap masukkan angka tahun.');
    }
  }
}

void cekHariKerjaAkhirPekan() {
  print('\n-- 7. Cek Hari Kerja atau Akhir Pekan --');
  stdout.write('Masukkan nama hari (contoh: Senin, Selasa): ');
  String? input = stdin.readLineSync();
  if (input != null) {
    String hari = input.trim().toLowerCase();
    switch (hari) {
      case 'senin':
      case 'selasa':
      case 'rabu':
      case 'kamis':
      case 'jumat':
        print('${input.trim()} adalah hari kerja.');
        break;
      case 'sabtu':
      case 'minggu':
        print('${input.trim()} adalah akhir pekan.');
        break;
      default:
        print('Hari tidak dikenali. Harap masukkan nama hari yang valid.');
    }
  }
}

void hitungJumlahDigit() {
  print('\n-- 8. Hitung Jumlah Digit Angka --');
  stdout.write('Masukkan sebuah angka: ');
  String? input = stdin.readLineSync();
  if (input != null) {
    int? number = int.tryParse(input);
    if (number != null) {
      int temp = number.abs();
      int sum = 0;
      while (temp > 0) {
        sum += temp % 10;
        temp ~/= 10;
      }
      print('Jumlah digit dari bilangan $number adalah $sum');
    } else {
      print('Input tidak valid. Harap masukkan angka bulat.');
    }
  }
}

void tebakAngka100() {
  print('\n-- 9. Tebak Angka (1-100) --');
  int target = Random().nextInt(100) + 1;
  int guess = 0;

  do {
    stdout.write('Tebak angka antara 1 dan 100: ');
    String? input = stdin.readLineSync();
    if (input != null) {
      guess = int.tryParse(input) ?? 0;
      if (guess == 0) {
        print('Input tidak valid. Masukkan angka!');
      } else if (guess < target) {
        print('Terlalu rendah, coba lagi!');
      } else if (guess > target) {
        print('Terlalu tinggi, coba lagi!');
      }
    }
  } while (guess != target);

  print('Selamat! Anda menebak angka yang benar: $target');
}

void hitungPanjangKata() {
  print('\n-- 10. Hitung Panjang Kata dalam Daftar --');
  List<String> words = ['Dart', 'Pemrograman', 'Flutter', 'Aplikasi', 'OpenSource'];
  print('Daftar kata: $words\n');
  for (String word in words) {
    print('Kata: "$word" memiliki panjang ${word.length} karakter.');
  }
}
