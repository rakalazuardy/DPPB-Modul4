//  A. setiap objek memanggil method kerja() sesuai tipe aslinya (polimorfisme runtime).
//     Programmer menulis kode...
//     Designer membuat UI/UX...
//     Pegawai bekerja...
//  B. Codingan sudah ditambahkan class Manager dengan implementasi kerja() yang berbeda.
//  C. Karena bisa menyimpan berbagai objek dalam satu list mudah ditambah jenis baru
class Pegawai {
  void kerja() {
    print("Pegawai bekerja...");
  }
}

class Programmer extends Pegawai {
  @override
  void kerja() {
    print("Programmer menulis kode...");
  }
}

class Designer extends Pegawai {
  @override
  void kerja() {
    print("Designer membuat UI/UX...");
  }
}

class Manager extends Pegawai {
  @override
  void kerja() {
    print("Manager mengatur tim dan membuat strategi...");
  }
}

void main() {
  List<Pegawai> daftar = [Programmer(), Designer(), Manager(), Pegawai()];
  for (var p in daftar) {
    p.kerja();
  }
}
