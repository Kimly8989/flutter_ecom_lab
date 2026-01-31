class CartData {
  static final List<Map<String, dynamic>> items = [];

  static void addToCart(Map<String, dynamic> product) {
    items.add(product);
  }
}
