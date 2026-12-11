import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/models/products_model.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({
    super.key,
    required this.findProduct,
    required this.cartItems,
  });

  final Data findProduct;
  final Set<int> cartItems;

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  @override
  Widget build(BuildContext context) {
    final specEntries =
        widget.findProduct.specs
            ?.toJson()
            .entries
            .where(
              (entry) =>
                  entry.value != null &&
                  entry.value.toString().trim().isNotEmpty,
            )
            .toList() ??
        [];

    return Scaffold(
      appBar: AppBar(title: Text('Product Details')),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: SizedBox.expand(
              child: Image.network(
                widget.findProduct.image ?? '',
                fit: BoxFit.contain,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.findProduct.name ?? '',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      widget.findProduct.tagline ?? '',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    SizedBox(height: 8),
                    Text(
                      widget.findProduct.description ?? '',
                      style: TextStyle(fontSize: 16),
                    ),
                    if (specEntries.isNotEmpty) ...[
                      SizedBox(height: 16),
                      Text(
                        'Specifications:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Table(
                        border: TableBorder.all(
                          color: Colors.grey.shade500,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        children: [
                          for (final entry in specEntries)
                            TableRow(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Text(
                                    entry.key.toUpperCase(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Text(entry.value.toString()),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (widget.cartItems.contains(widget.findProduct.id)) {
                        widget.cartItems.remove(widget.findProduct.id);
                      } else {
                        widget.cartItems.add(widget.findProduct.id!);
                      }
                    });
                  },
                  child: Text(
                    widget.cartItems.contains(widget.findProduct.id)
                        ? 'Remove from Cart'
                        : 'Add to Cart',
                    style: TextStyle(color: Colors.blue.shade600),
                  ),
                ),
              ),
              SizedBox(width: 16),
              Text(
                widget.findProduct.price ?? '',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
