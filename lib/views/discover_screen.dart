import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/models/products_model.dart';
import 'package:mini_catalog_app/services/api_service.dart';
import 'package:mini_catalog_app/views/cart_screen.dart';
import 'package:mini_catalog_app/views/product_details_screen.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final ApiService apiService = ApiService();
  List<Data> allProducts = [];
  String searchQuery = '';
  Set<int> cartItems = {};
  bool isLoading = false;
  String errMessage = 'Unspecified error';

  Future<void> loadProducts() async {
    try {
      setState(() {
        isLoading = true;
      });
      final allList = await apiService.fetchProducts();

      setState(() {
        allProducts = allList.data ?? [];
      });
    } catch (e) {
      setState(() {
        errMessage = 'Failed to load products';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = searchQuery.trim().toLowerCase();
    final visibleProducts = allProducts.where((product) {
      return (product.name ?? '').toLowerCase().contains(normalizedQuery);
    }).toList();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            spacing: 8,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Discover',
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.shopping_cart_sharp),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CartPage(
                            cartItems: cartItems,
                            allProducts: allProducts,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              TextField(
                decoration: InputDecoration(
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                onTapOutside: (event) =>
                    FocusManager.instance.primaryFocus?.unfocus(),
              ),
              Image.network('https://wantapi.com/assets/banner.png'),
              Expanded(
                child: Container(
                  isAntiAlias: true,
                  color: Colors.white24,
                  child: normalizedQuery.isNotEmpty && visibleProducts.isEmpty
                      ? Center(child: Text('No products match "$searchQuery".'))
                      : GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 9 / 16,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                          itemCount: visibleProducts.length,
                          itemBuilder: (BuildContext context, int itemIndex) {
                            final findProduct = visibleProducts[itemIndex];
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProductPage(
                                      findProduct: findProduct,
                                      cartItems: cartItems,
                                    ),
                                  ),
                                );
                              },
                              child: Card(
                                shadowColor: Colors.grey.shade500,
                                clipBehavior: Clip.antiAlias,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Image.network(
                                        findProduct.image!,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            findProduct.name.toString(),
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            findProduct.tagline.toString(),
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                          Text(
                                            findProduct.price.toString(),
                                            style: TextStyle(
                                              color: Colors.blue.shade400,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
