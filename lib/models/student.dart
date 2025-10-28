class Student {
  final String id;
  final String name;
  final String kelas;
  final String alamat;

  Student({required this.id, required this.name, required this.kelas, required this.alamat});

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        id: json['id'] as String,
        name: json['name'] as String,
        kelas: json['kelas'] as String,
        alamat: json['alamat'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'kelas': kelas,
        'alamat': alamat,
      };
}
