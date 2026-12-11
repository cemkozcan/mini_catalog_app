import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/models/products_model.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
    required this.findProduct,
    required this.onRemove,
  });

  final Data findProduct;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Image.network(
                findProduct.image ?? '',
                width: 64,
                height: 64,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  findProduct.name ?? '',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  findProduct.price ?? '',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.delete, color: Colors.red),
            onPressed: findProduct.id == null
                ? null
                : () => onRemove(findProduct.id!),
          ),
        ],
      ),
    );
  }
}
