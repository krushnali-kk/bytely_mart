import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/local_storage_service.dart';
class DetailScreen extends StatefulWidget {
  final Product product;
  const DetailScreen({super.key,required this.product});
  

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late String selectedColor;
  @override
  void initState(){
    super.initState();
    selectedColor=widget.product.colors.first;
  }
  @override
  Widget build(BuildContext context) {
      
    final p = widget.product;
    return Scaffold(
      appBar: AppBar(title: Text(p.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(child: Icon(Icons.devices_other, size: 80, color: Colors.blue)),
            const SizedBox(height: 16),
            Text('${p.brand} • ${p.category}', style: const TextStyle(color: Colors.grey)),
            Text(p.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('Rs ${p.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 20, color: Colors.blue)),
            const Divider(height: 24),
            Text('Specs: ${p.specs}'),
            const SizedBox(height: 8),
            Text('Warranty: ${p.warranty}'),
            const SizedBox(height: 16),
            DropdownButton<String>(
              value: selectedColor,
              items: p.colors.map((c) => DropdownMenuItem(value: c, child: Text('Color: $c'))).toList(),
              onChanged: (val) => setState(() => selectedColor = val!),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await LocalStorageService.addToCart(p, selectedColor);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added to Cart!')),
                  );
                },
                child: const Text('Add to Cart'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
