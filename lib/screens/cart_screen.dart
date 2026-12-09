import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/local_storage_service.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Map<String,dynamic>> cartItems=[];
  @override
  void initState(){
    super.initState();
    _loadCart();
  }

  Future<void> _loadCart() async{
    final items=await LocalStorageService.getCart();
    setState(()=>cartItems=items);
  }
  double get totalAmount{
    double sum=0;
    for(var item in cartItems){
      final p=Product.fromJson(item['product']);
      sum+=p.price*(item['quantity']as int);
    }
    return sum;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: cartItems.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      final product = Product.fromJson(item['product']);
                      final qty = item['quantity'] as int;

                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: ListTile(
                          title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('Color: ${item['color']} • Rs ${product.price.toStringAsFixed(0)}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () async {
                                  await LocalStorageService.updateQuantity(index, -1);
                                  _loadCart();
                                },
                              ),
                              Text('$qty', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () async {
                                  await LocalStorageService.updateQuantity(index, 1);
                                  _loadCart();
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total: Rs ${totalAmount.toStringAsFixed(0)}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      ElevatedButton(
                        onPressed: () async{
                          final orderPlaced=await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:(_)=>CheckoutScreen(itemCount: cartItems.length, totalAmount: totalAmount),
                            ),
                          );
                          if(orderPlaced==true){
                            _loadCart();
                            if(!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('order Placed Successfully')),
                            );
                          }
                        },
                        child: const Text('Place Order'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
  