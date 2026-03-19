class ProductModel {
  String name;
  String imageUrl;
  int qty;
  double price;

  ProductModel({
    required this.name,
    required this.qty,
    required this.price,
    required this.imageUrl,
  });
}

List<ProductModel> product = [
  ProductModel(
    name: "FC Barcelona Home T-Shirt",
    qty: 1,
    price: 89.99,
    imageUrl:
        "https://jerseydor.com/cdn/shop/files/rashford-UCL_Background_Removed_grande.png?v=1753628683",
  ),
  ProductModel(
    name: "Real Madrid Away T-Shirt",
    qty: 1,
    price: 92.50,
    imageUrl:
        "https://www.pngkey.com/png/full/963-9638047_real-madrid-home-jersey-first-grade-replica-real.png",
  ),
  ProductModel(
    name: "Manchester United Home T-Shirt",
    qty: 1,
    price: 85.00,
    imageUrl:
        "https://europeansports.com/cdn/shop/files/JI7428_1_APPAREL_Photography_FrontCenterView_transparent.png?v=1751310957",
  ),
  ProductModel(
    name: "Liverpool FC Home T-Shirt",
    qty: 1,
    price: 88.75,
    imageUrl:
        "https://www.pngkey.com/png/full/90-904299_mens-liverpool-away-shirt-2018-19-stadium-version.png",
  ),
  ProductModel(
    name: "Chelsea FC Third T-Shirt",
    qty: 1,
    price: 87.40,
    imageUrl:
        "https://footballcentral.co.nz/cdn/shop/files/AURORA_HJ4589-496_PHSFH001-1500_700x700.png?v=1756686678",
  ),
  ProductModel(
    name: "Paris Saint-Germain Home T-Shirt",
    qty: 1,
    price: 93.20,
    imageUrl:
        "https://www.jerseystation.in/cdn/shop/files/9257602e-removebg-preview.png?v=1760815928",
  ),
  ProductModel(
    name: "Bayern Munich Home T-Shirt",
    qty: 1,
    price: 90.00,
    imageUrl:
        "https://europeansports.com/cdn/shop/files/JJ2137_1_APPAREL_Photography_FrontCenterView_transparent.png?v=1749586910",
  ),
  ProductModel(
    name: "Juventus Home T-Shirt",
    qty: 1,
    price: 86.30,
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRLXU-vCqPqQhm6F6cHGQQJuHVQWrWQOK281g&s",
  ),
  ProductModel(
    name: "AC Milan Home T-Shirt",
    qty: 1,
    price: 84.90,
    imageUrl:
        "https://mwsprod.imgix.net/imgix/kits/3a146289-8889-7c94-cb29-e6f45b7fd1d3/default/player-front-7899ac09-c798-479e-9b3b-2de783382705.png?auto=format&w=960&h=960&fit=fill",
  ),
  ProductModel(
    name: "Arsenal Home T-Shirt",
    qty: 1,
    price: 87.99,
    imageUrl:
        "https://soccerpost.com/cdn/shop/files/ScreenShot2024-05-28at4.18.20PM_clipped_rev_1.png?v=1717791787",
  ),
];
