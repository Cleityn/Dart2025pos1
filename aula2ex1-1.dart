import 'package:flutter/material.dart';

void main() => runApp(NovaStoreApp());

class NovaStoreApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NOVA Store',
      theme: ThemeData(fontFamily: 'Roboto'),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  final List<String> categories = ['Men', 'Woman', 'Kids', 'New', 'Sale'];
  final List<Map<String, dynamic>> products = [
    {'name': 'Hoodie', 'price': '\$80', 'color': Colors.orange[100]},
    {'name': 'Cargo Pants', 'price': '\$80', 'discount': '23%', 'color': Colors.green[100]},
    {'name': 'Puffer Jacket', 'price': '\$80', 'color': Colors.red[100]},
    {'name': 'White Sneakers', 'price': '\$80', 'color': Colors.blue[100]},
    {'name': 'Yellow Sneakers', 'price': '\$80', 'color': Colors.yellow[100]},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // Banner
            Container(
              color: Colors.purple[100],
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Step Into Style', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('New AirMax 270 React brings bold design'),
                  SizedBox(height: 8),
                  Text('Show more', style: TextStyle(color: Colors.blue)),
                ],
              ),
            ),

            // Categories
            Container(
              color: Colors.teal[50],
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
                    child: Chip(
                      label: Text(categories[index]),
                      backgroundColor: index == 0 ? Colors.teal : Colors.grey[300],
                      labelStyle: TextStyle(color: index == 0 ? Colors.white : Colors.black),
                    ),
                  );
                },
              ),
            ),

            // Products
            Expanded(
              child: Container(
                color: Colors.white,
                padding: EdgeInsets.all(12),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: products.map((product) {
                    return Container(
                      decoration: BoxDecoration(
                        color: product['color'],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: Icon(Icons.image, size: 60, color: Colors.grey[700])),
                          SizedBox(height: 8),
                          Text(product['name'], style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(product['price']),
                          if (product.containsKey('discount'))
                            Container(
                              margin: EdgeInsets.only(top: 4),
                              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text('${product['discount']} OFF', style: TextStyle(color: Colors.white, fontSize: 12)),
                            ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // Footer
            Container(
              color: Colors.blueGrey[50],
              padding: EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.local_shipping, color: Colors.blueGrey),
                  SizedBox(width: 8),
                  Text('Free Shipping On Orders Over \$50'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
