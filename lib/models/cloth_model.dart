class ClothModel {
  final String image;
  final String title;
  final String subTitle;
  final String price;

  ClothModel({
    required this.image,
    required this.title,
    required this.subTitle,
    required this.price,
  });

  static List<ClothModel> cloth = [
    ClothModel(
      image: "assets/clothes/cloth1.png",
      title: "lamerei",
      subTitle: "reversible angora cardigan",
      price: r"$100",
    ),
    ClothModel(
      image: "assets/clothes/cloth2.png",
      title: "lamerei",
      subTitle: "reversible angora cardigan",
      price: r"$100",
    ),
    ClothModel(
      image: "assets/clothes/cloth3.png",
      title: "lamerei",
      subTitle: "reversible angora cardigan",
      price: r"$100",
    ),
    ClothModel(
      image: "assets/clothes/cloth4.png",
      title: "lamerei",
      subTitle: "reversible angora cardigan",
      price: r"$100",
    ),
    ClothModel(
      image: "assets/clothes/cloth5.png",
      title: "lamerei",
      subTitle: "reversible angora cardigan",
      price: r"$100",
    ),
    ClothModel(
      image: "assets/clothes/cloth6.png",
      title: "lamerei",
      subTitle: "reversible angora cardigan",
      price: r"$100",
    ),
  ];
}
