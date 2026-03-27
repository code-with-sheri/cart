void main() {
  add_to_cart(1);
  print(cart);
}

List<Map<String, dynamic>> products = [
  {"id": 1, "name": "Blue marker", "price": 190.0},
  {"id": 2, "name": "Black marker", "price": 150.0},
  {"id": 3, "name": "Red marker", "price": 195.0},
  {"id": 4, "name": "Green marker", "price": 145.0},
];

Map<String, dynamic> cart = {"items": [], "subtotal": 0.0, "item_count": 0};

void add_to_cart(int product_id) {
  // Find product from product list
  var cart_product = products.where((single_item) {
    return single_item["id"] == product_id;
  }).toList();

  if (cart_product.isEmpty) return;

  // Check if already in cart
  var finding_existing_product = cart["items"].indexWhere((single_item) {
    return single_item["id"] == product_id;
  });

  if (finding_existing_product == -1) {
    // Add new product
    cart["items"].add({
      "id": cart_product[0]["id"],
      "name": cart_product[0]["name"],
      "price": cart_product[0]["price"],
      "qty": 1,
    });
  } else {
    // Increase quantity
    cart["items"][finding_existing_product]["qty"] += 1;
  }

  // Calculate subtotal
  var subtotal_list = cart["items"].map((cart_item) {
    return cart_item["price"] * cart_item["qty"];
  }).toList();

  var subtotal = subtotal_list.reduce((a, b) => a + b);

  cart["subtotal"] = subtotal;
  cart["item_count"] = cart["items"].length;
}
