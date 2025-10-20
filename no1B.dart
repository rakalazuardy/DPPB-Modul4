//  A. Motor melaju di jalan raya
//     Motor berbunyi: Brummm!
//  B. Perbedaan pada method. yg soal a menggunakan method dari parent apa adanya sedangakn yg b method turunan mengganti perilaku parent
//  C.(codingan dibahaw udah di tambah jalan() dan terbang())
//  D. ya karena bisa hindari duplikasi kode, lebih terstruktur & modular, mudah dikembangkan

class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

class Motor extends Kendaraan {
  @override
  void jalan() {
    print("Motor melaju di jalan raya");
  }

  void bunyiMesin() {
    print("Motor berbunyi: Brummm!");
  }
}

class Pesawat extends Kendaraan {
  void terbang() {
    print("Pesawat sedang terbang di udara");
  }
}

void main() {
  var p = Pesawat();
  p.jalan();
  p.terbang();
}
