import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_compoent/product.dart';
import 'package:provider_compoent/provider/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart Page")),
      body: _buildUI(),
    );
  }

  Widget _buildUI(){
    return Consumer<CartProvider>(builder: (context,provider,_){
      return Column(
        children: [
          SizedBox(
            height: MediaQuery.sizeOf(context).height*0.80,
            child: ListView.builder(
                itemCount: provider.items.length,
                itemBuilder: (context,index){
                  Product product = provider.items[index];
              return ListTile(
                title: Text(product.name),
                onLongPress: (){
                  provider.remove(product);
                },
              );
            }),
          ),
          Text("Cart Total: \$ ${provider.getCartTotal()}")
        ],
      );
    });
  }
}
