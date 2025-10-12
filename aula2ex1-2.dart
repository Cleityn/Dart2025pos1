import 'package:flutter/material.dart';

void main() => runApp(ProdutoApp());

class ProdutoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Air Max 270 React',
      theme: ThemeData(fontFamily: 'Roboto'),
      home: ProdutoPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProdutoPage extends StatefulWidget {
  @override
  _ProdutoPageState createState() => _ProdutoPageState();
}

class _ProdutoPageState extends State<ProdutoPage> {
  int selectedSize = 8;
  bool isFavorited = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // Topo com imagem e botões
            Container(
              height: 250,
              color: Colors.purple[100],
              child: Stack(
                children: [
                  Center(
                    child: Icon(Icons.image, size: 120, color: Colors.purple[400]),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: Icon(
                          isFavorited ? Icons.favorite : Icons.favorite_border,
                          color: Colors.redAccent,
                        ),
                        onPressed: () {
                          setState(() {
                            isFavorited = !isFavorited;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Nome e preço
            Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Air Max 270 React', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('\$150', style: TextStyle(fontSize: 20, color: Colors.green[700])),
                ],
              ),
            ),

            // Avaliação
            Container(
              color: Colors.yellow[100],
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        Icons.star,
                        color: index < 4 ? Colors.amber : Colors.amber.withOpacity(0.5),
                        size: 20,
                      );
                    }),
                  ),
                  SizedBox(width: 8),
                  Text('4.7 (147 reviews)', style: TextStyle(color: Colors.black87)),
                ],
              ),
            ),

            // Seleção de tamanho
            Container(
              color: Colors.blue[50],
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Selecione o tamanho', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    children: [7, 8, 9, 10, 11, 12].map((size) {
                      final isSelected = size == selectedSize;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedSize = size;
                          });
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.purple : Colors.white,
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              '$size',
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            Spacer(),

            // Botão "Add to Bag"
            Container(
              color: Colors.purple[200],
              padding: EdgeInsets.all(16),
              child: ElevatedButton.icon(
                onPressed: () {
                  // ação de adicionar ao carrinho
                },
                icon: Icon(Icons.shopping_bag),
                label: Text('Add to Bag'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  textStyle: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
