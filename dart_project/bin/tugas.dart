import 'dart:io';

void main() {
  print('=== 1 & 2. Cetak Nama dan Quotes ===');
  stdout.write('Masukkan nama Anda: ');
  String? name = stdin.readLineSync();
  print('Nama Anda: $name');
  print('Hello, saya "$name"');
  print('Hello, saya \'$name\'');

  print('\n=== 3. Deklarasi Konstanta ===');
  const int myConst = 7;
  print('Konstanta dengan tipe int telah dideklarasikan dengan nilai: $myConst');

  print('\n=== 4. Menghitung Bunga Sederhana ===');
  stdout.write('Masukkan p (pokok pinjaman): ');
  double? p = double.tryParse(stdin.readLineSync() ?? '0');
  stdout.write('Masukkan t (waktu dalam tahun): ');
  double? t = double.tryParse(stdin.readLineSync() ?? '0');
  stdout.write('Masukkan r (suku bunga %): ');
  double? r = double.tryParse(stdin.readLineSync() ?? '0');
  
  if (p != null && t != null && r != null) {
    double interest = (p * t * r) / 100;
    print('Bunga sederhana adalah: $interest');
  }

  print('\n=== 5. Mencetak Persegi dari Suatu Angka ===');
  stdout.write('Masukkan sebuah angka: ');
  double? num = double.tryParse(stdin.readLineSync() ?? '0');
  if (num != null) {
    print('Persegi dari $num adalah: ${num * num}');
  }

  print('\n=== 6. Mencetak Nama Lengkap ===');
  stdout.write('Masukkan nama depan: ');
  String? firstName = stdin.readLineSync()?.trim();
  stdout.write('Masukkan nama belakang: ');
  String? lastName = stdin.readLineSync()?.trim();
  print('Nama lengkap Anda adalah: $firstName $lastName');

  print('\n=== 7. Mencari Hasil Bagi dan Sisa ===');
  stdout.write('Masukkan bilangan bulat pertama (yang dibagi): ');
  int? dividend = int.tryParse(stdin.readLineSync() ?? '');
  stdout.write('Masukkan bilangan bulat kedua (pembagi): ');
  int? divisor = int.tryParse(stdin.readLineSync() ?? '');
  if (dividend != null && divisor != null && divisor != 0) {
    int quotient = dividend ~/ divisor;
    int remainder = dividend % divisor;
    print('Hasil bagi (quotient): $quotient');
    print('Sisa (remainder): $remainder');
  } else {
    print('Pembagi tidak valid (mungkin 0 atau bukan angka).');
  }

  print('\n=== 8. Menukar Dua Bilangan ===');
  stdout.write('Masukkan angka pertama (a): ');
  double? a = double.tryParse(stdin.readLineSync() ?? '0');
  stdout.write('Masukkan angka kedua (b): ');
  double? b = double.tryParse(stdin.readLineSync() ?? '0');
  if (a != null && b != null) {
    print('Sebelum ditukar: a = $a, b = $b');
    double temp = a;
    a = b;
    b = temp;
    print('Setelah ditukar: a = $a, b = $b');
  }

  print('\n=== 9. Menghapus Semua Spasi dari String ===');
  stdout.write('Masukkan sebuah kalimat/string: ');
  String? inputStr = stdin.readLineSync();
  if (inputStr != null) {
    String noSpacesStr = inputStr.replaceAll(' ', '');
    print('String tanpa spasi: $noSpacesStr');
  }

  print('\n=== 10. Mengonversi String menjadi int ===');
  stdout.write('Masukkan angka dalam format string (misal: 123): ');
  String? strNum = stdin.readLineSync();
  if (strNum != null) {
    try {
      int convertedInt = int.parse(strNum);
      print('Berhasil dikonversi ke int: $convertedInt (Tipe data: ${convertedInt.runtimeType})');
    } catch (e) {
      print('Error! String "$strNum" tidak bisa dikonversi menjadi int.');
    }
  }

  print('\n=== 11. Menghitung Pembagian Tagihan (Split Bill) ===');
  stdout.write('Masukkan total jumlah tagihan: ');
  double? totalBill = double.tryParse(stdin.readLineSync() ?? '0');
  stdout.write('Masukkan jumlah orang: ');
  int? numberOfPeople = int.tryParse(stdin.readLineSync() ?? '0');
  if (totalBill != null && numberOfPeople != null && numberOfPeople > 0) {
    double splitAmount = totalBill / numberOfPeople;
    print('Setiap orang harus membayar uang sebesar: $splitAmount');
  } else {
    print('Input tidak valid atau jumlah orang kurang dari 1.');
  }
}
