import 'dart:io';

// Kelas Pohon
class Pohon {
  int tinggi;
  Pohon(this.tinggi);
}

// Kelas PohonTebang (inherit dari Pohon)
class PohonTebang extends Pohon {
  PohonTebang(int tinggi) : super(tinggi);

  int potong(int batas) {
    return tinggi > batas ? tinggi - batas : 0;
  }
}

// Kelas Hutan
class Hutan {
  List<PohonTebang> daftarPohon = [];

  void tambahPohon(PohonTebang p) {
    daftarPohon.add(p);
  }

  int totalKayu(int batas) {
    int total = 0;
    for (var p in daftarPohon) {
      total += p.potong(batas);
    }
    return total;
  }
}

// Kelas TebangController
class TebangController {
  final Hutan _hutan;
  TebangController(this._hutan);

  int cariBatasTertinggi(int kebutuhanKayu) {
    int low = 0;
    int high = _hutan.daftarPohon
        .map((p) => p.tinggi)
        .reduce((a, b) => a > b ? a : b);
    int hasil = -1;

    while (low <= high) {
      int mid = (low + high) ~/ 2;
      int total = _hutan.totalKayu(mid);

      if (total >= kebutuhanKayu) {
        hasil = mid;
        low = mid + 1;
      } else {
        high = mid - 1;
      }
    }

    return hasil;
  }
}

void main() {
  // Input dari terminal
  print("Masukkan N dan M (pisahkan dengan spasi):");
  var input1 = stdin.readLineSync()!.split(' ');
  int N = int.parse(input1[0]);
  int M = int.parse(input1[1]);

  print("Masukkan tinggi pohon (pisahkan dengan spasi):");
  var input2 = stdin.readLineSync()!
      .split(' ')
      .map(int.parse)
      .toList();

  var hutan = Hutan();
  for (var tinggi in input2) {
    hutan.tambahPohon(PohonTebang(tinggi));
  }

  var controller = TebangController(hutan);
  int batas = controller.cariBatasTertinggi(M);

  print("\nBatas tinggi maksimum: $batas");
}
