//  A. Kendaraan sedang berjalan
//     Mobil membunyikan klakson: Tin tin!
//  B. Perbedaan pada method. yg soal a menggunakan method dari parent apa adanya sedangakn yg b method turunan mengganti perilaku parent
//  C.(jawaban di no1B)
//  D. ya karena bisa hindari duplikasi kode, lebih terstruktur & modular, mudah dikembangkan

class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

class Mobil extends Kendaraan {
  void klakson() {
    print("Mobil membunyikan klakson: Tin tin!");
  }
}

void main() {
  var k = Kendaraan();
  k.jalan();
  var m = Mobil();
  m.jalan();
  m.klakson();
}
