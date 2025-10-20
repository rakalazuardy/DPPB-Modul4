//  B. agregasi: Saat Universitas dihapus (u = null), m1 dan m2 masih hidup karena mereka dibuat di luar Universitas
//     Mobil menciptakan Mesin di dalam dirinya (final Mesin mesin = Mesin()) jadi jika Mobil dihapus, maka Mesin tidak punya tempat lagi, dianggap ikut hilang.
//  C. Agregasi adalah hubungan longgar, di mana objek anak tetap ada meski induknya dihapus. Contohnya, mahasiswa tetap ada walau universitas dihapus.
//     Komposisi adalah hubungan kuat, di mana objek anak ikut hilang saat induknya dihapus, seperti mesin yang ikut hilang saat mobil dihapus.
class Mahasiswa {
  String nama;
  Mahasiswa(this.nama);
}

class Universitas {
  List<Mahasiswa> daftarMhs = [];
}

class Mesin {
  void nyala() {
    print("Mesin menyala...");
  }
}

class Mobil {
  final Mesin mesin = Mesin(); // Komposisi
  void nyalakanMobil() {
    mesin.nyala();
    print("Mobil siap jalan!");
  }
}

void main() {
  print("=== AGREGASI ===");
  Universitas? u = Universitas();
  var m1 = Mahasiswa("Budi");
  var m2 = Mahasiswa("Ani");
  u.daftarMhs.addAll([m1, m2]);
  print("Mahasiswa: ${u.daftarMhs.map((m) => m.nama).toList()}");

  u = null;
  print("Setelah Universitas dihapus, Mahasiswa tetap ada:");
  print("Nama Mahasiswa: ${m1.nama}, ${m2.nama}");

  print("\n=== KOMPOSISI ===");
  Mobil? mobil = Mobil();
  mobil.nyalakanMobil();
  mobil = null;
  print(
    "Jika Mobil dihapus, Mesin di dalamnya juga ikut dianggap tidak berguna.",
  );
}
