import 'package:flutter/material.dart';
import 'package:provider_compoent/main.dart';
import 'package:provider_compoent/pages/cart_page.dart';
import 'package:provider_compoent/product.dart';
import 'package:provider_compoent/provider/cart_provider.dart';
import 'package:provider/provider.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
      final List<Product> PRODUCTS =[];
    return Scaffold(
      appBar: AppBar(
        title: Row(
            mainAxisAlignment : MainAxisAlignment.spaceBetween,
            children:[
          Text("Product Page"),
         InkWell(
             onTap:(){
               Navigator.push(context,MaterialPageRoute(builder: (context)=>CartPage()));
             },
             child: Icon(Icons.shopping_cart)),
        ]
        ),

      ),
    body: _buildUI(context),

    );
  }
  Widget _buildUI(BuildContext context){
    CartProvider cartProvider = Provider.of<CartProvider>(context);
    return ListView.builder(
      itemCount: PRODUCTS.length,
      itemBuilder: (context,index){
        Product product = PRODUCTS[index];
        return ListTile(
          leading: Container(
            height: 25,
            width: 25,
            color: product.color,
          ),
          title: Text(
            product.name,
          ),
          trailing: Checkbox(
              value:cartProvider.items.contains(product),
              onChanged: (value){
                if(value==true){
                  cartProvider.add(product);
                }else{
                  cartProvider.remove(product);
                }
              }),
        );
        },
    );
  }
}
