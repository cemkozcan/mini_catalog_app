import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/models/products_model.dart';
import 'package:mini_catalog_app/components/cart_item.dart';

class CartPage extends StatefulWidget {
  const CartPage({
    super.key,
    required this.cartItems,
    required this.allProducts,
  });

  final Set<int> cartItems;
  final List<Data> allProducts;

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final productsInCart = widget.allProducts
        .where((product) => widget.cartItems.contains(product.id))
        .toList();

    // Calculate the total cost of items in the cart
    int cartTotalCost = 0;
    for (var product in productsInCart) {
      final priceString = product.price ?? '0';
      final price =
          int.tryParse(priceString.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
      cartTotalCost += price;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: productsInCart.isEmpty
          ? const Center(child: Text('Your cart is empty.'))
          : ListView.builder(
              itemCount: productsInCart.length,
              itemBuilder: (context, index) => CartItem(
                findProduct: productsInCart[index],
                onRemove: (productId) {
                  setState(() {
                    widget.cartItems.remove(productId);
                  });
                },
              ),
            ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            spacing: 16,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    'Checkout',
                    style: TextStyle(color: Colors.blue.shade600),
                  ),
                ),
              ),
              Text(
                '\$$cartTotalCost',
                style: TextStyle(
                  color: Colors.blue.shade600,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
