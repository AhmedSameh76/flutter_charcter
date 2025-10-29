class Character {
  late int id;
  late String name;
  late String status;
  late String species;
  late String image;
  late List<dynamic> episodes;
  late String gender;

  Character.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
    species = json['species'];
    image = json['image'];
    episodes = json["episode"];
    gender = json["gender"];
  }
}
