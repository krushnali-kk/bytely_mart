import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';

class CheckoutScreen extends StatefulWidget {
  final int itemCount;
  final double totalAmount;
  const CheckoutScreen({
    super.key,
    required this.itemCount,
    required this.totalAmount,
  });
  

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final nameController=TextEditingController();
  final addressController=TextEditingController();
  String paymentmethod='UPI';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title:const Text("Checkedout")),
      body:Padding(
        padding:const EdgeInsets.all(16),
        child:Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children:[
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Full Name"),
            ),
            const SizedBox(height:12),
            TextField(
              controller: addressController,
              decoration: const InputDecoration(labelText: 'Delivery Address'),
            ),
            const SizedBox(height:20),
            const Text('Payment Method',style:TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile(
              title:const Text('UPI'),
              value:'UPI',
              groupValue: paymentmethod,
              onChanged: (val)=>setState(()=>paymentmethod=val!),
            ),
            RadioListTile(
              title:const Text('Cash on Delivery'),
              value:'COD',
              groupValue: paymentmethod,
              onChanged: (val)=>setState(()=>paymentmethod=val!),
            ),
            const Spacer(),
            Text(
              'Total Payable: Rs ${widget.totalAmount.toStringAsFixed(0)}',
              style:const TextStyle(fontSize:18,fontWeight: FontWeight.bold),
            ),
            const SizedBox(height:12),
            SizedBox(
              width:double.infinity,
              child:ElevatedButton(
                onPressed: () async{
                  if(nameController.text.isEmpty|| addressController.text.isEmpty){
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter name and address')),
                    );
                    return;
                  }
                  await LocalStorageService.placeOrder({
                    'orderId':'BM${DateTime.now().millisecond}',
                    'Customer':nameController.text,
                    'address':addressController.text,
                    'payment':paymentmethod,
                    'total':widget.totalAmount,
                    'itemCount':widget.itemCount,
                    'date':DateTime.now().toString().substring(0,10),

                  });
                  if(!context.mounted) return;
                  Navigator.pop(context,true);
                },
                child:const Text('Confirm order'),
              ),
            ),

          ],
        ),

      ),
    );
  }
}