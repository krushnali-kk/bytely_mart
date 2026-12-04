import 'package:bytely_mart/screens/detail_screen.dart';
import 'package:flutter/material.dart';
import '../data/dummy_products.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bytely Mart'),
        actions:[
          IconButton(
            icon:const Icon(Icons.shopping_cart),
            onPressed:(){
              Navigator.push(context,
              MaterialPageRoute(builder: (_)=>const CartScreen()),);
            },
          ),
        ],),
      
      body: ListView.builder(
        itemCount: bytelyproducts.length,
        itemBuilder: (context,index){
          final product=bytelyproducts[index];
          return Card(
           margin:const EdgeInsets.symmetric(horizontal:10,vertical:5),
           child: ListTile(
            leading:const Icon(Icons.devices),
            title:Text(product.name),
            subtitle:Text('${product.brand}  Rs${product.price.toStringAsFixed(0)}'),
            trailing:const Icon(Icons.arrow_forward_ios,size:16),
            onTap:(){
              Navigator.push(context,MaterialPageRoute(builder: (_)=>DetailScreen(product: product)),);
            },
           ),);
        },
      ),
    );
  }
}