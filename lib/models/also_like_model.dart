class AlsoLikeModel {
  final String image;
  final String title;

  AlsoLikeModel({required this.image, required this.title});

  static List<AlsoLikeModel> model = [
    AlsoLikeModel(image: "assets/models/model4.jpg", title: "Black collection"),
    AlsoLikeModel(image: "assets/models/model3.jpg", title: "HAE BY HAEKIM"),
    AlsoLikeModel(image: "assets/models/model2.jpg", title: "Black collection"),
  ];
}
