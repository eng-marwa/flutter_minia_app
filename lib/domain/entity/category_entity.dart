class CategoryEntity {
  final String name;
  final String image;
  final bool isSelected;

  CategoryEntity({
    required this.name,
    required this.image,
    this.isSelected = false,
  });
}

final Map<String, String> categoryNetworkImages = {
  "beauty": "https://images.pexels.com/photos/457704/pexels-photo-457704.jpeg",
  "fragrances":
      "https://images.pexels.com/photos/21008920/pexels-photo-21008920.jpeg",
  "furniture":
      "https://images.pexels.com/photos/276534/pexels-photo-276534.jpeg",
  "groceries":
      "https://images.pexels.com/photos/7342216/pexels-photo-7342216.jpeg",
  "home-decoration":
      "https://images.pexels.com/photos/1643383/pexels-photo-1643383.jpeg",
  "kitchen-accessories":
      "https://images.pexels.com/photos/1271940/pexels-photo-1271940.jpeg",
  "laptops":
      "https://images.pexels.com/photos/3228418/pexels-photo-3228418.jpeg",
  "mens-shirts":
      "https://images.pexels.com/photos/5531540/pexels-photo-5531540.jpeg",
  "mens-shoes":
      "https://images.pexels.com/photos/1478442/pexels-photo-1478442.jpeg",
  "mens-watches":
      "https://images.pexels.com/photos/2113994/pexels-photo-2113994.jpeg",
  "mobile-accessories":
      "https://images.pexels.com/photos/351073/pexels-photo-351073.jpeg",
  "motorcycle":
      "https://images.pexels.com/photos/104842/bmw-vehicle-ride-bike-104842.jpeg",
  "skin-care":
      "https://images.pexels.com/photos/6683151/pexels-photo-6683151.jpeg",
  "smartphones":
      "https://images.pexels.com/photos/6427919/pexels-photo-6427919.jpeg",
  "sports-accessories":
      "https://images.pexels.com/photos/13789945/pexels-photo-13789945.jpeg",
  "sunglasses":
      "https://images.pexels.com/photos/46710/pexels-photo-46710.jpeg",
  "tablets":
      "https://images.pexels.com/photos/28461044/pexels-photo-28461044.jpeg",
  "tops":
      "https://images.pexels.com/photos/12532620/pexels-photo-12532620.jpeg",
  "vehicle":
      "https://images.pexels.com/photos/1335077/pexels-photo-1335077.jpeg",
  "womens-bags":
      "https://images.pexels.com/photos/8801073/pexels-photo-8801073.jpeg",
  "womens-dresses":
      "https://images.pexels.com/photos/6925410/pexels-photo-6925410.jpeg",
  "womens-jewellery":
      "https://images.pexels.com/photos/6358514/pexels-photo-6358514.jpeg",
  "womens-shoes":
      "https://images.pexels.com/photos/11813837/pexels-photo-11813837.jpeg",
  "womens-watches":
      "https://images.pexels.com/photos/1162519/pexels-photo-1162519.jpeg",
};
