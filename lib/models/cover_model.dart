class CoverModel {
  final String name;
  final String image;

  CoverModel({required this.name, required this.image});

  static List<CoverModel> coverModels = [
    CoverModel(name: "Black collection", image: "assets/cover/cover3.png"),
    CoverModel(name: "Whait collection", image: "assets/cover/cover2.png"),
    CoverModel(name: "Red collection", image: "assets/cover/cover1.png"),
  ];
}
