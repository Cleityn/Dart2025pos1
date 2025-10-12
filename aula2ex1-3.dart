import 'package:flutter/material.dart';

void main() => runApp(CarrinhoApp());

class CarrinhoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carrinho de Compras',
      theme: ThemeData(fontFamily: 'Roboto'),
      home: CarrinhoPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CarrinhoPage extends StatefulWidget {
  @override
  _CarrinhoPageState createState() => _CarrinhoPageState();
}

class _CarrinhoPageState extends State<CarrinhoPage> {
  List<Map<String, dynamic>> itens = [
    {
      'nome': 'Air Max 270 React (Tênis)',
      'preco': 150.0,
      'tamanho': 'M',
      'quantidade': 1,
      'cor': Colors.purple[100],
    },
    {
      'nome': 'Air Max 270 React (Moletom)',
      'preco': 150.0,
      'tamanho': 'M',
      'quantidade': 1,
      'cor': Colors.orange[100],
    },
  ];

  void removerItem(int index) {
    setState(() {
      itens.removeAt(index);
    });
  }

  void limparCarrinho() {
    setState(() {
      itens.clear();
    });
  }

  double calcularSubtotal() {
    return itens.fold(0.0, (total, item) => total + item['preco'] * item['quantidade']);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // Topo com botões voltar e menu
            Container(
              color: Colors.purple[200],
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  Text('Meu Carrinho', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(Icons.menu, color: Colors.black),
                      onPressed: () {
                        // ação de menu
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Botão excluir tudo
            Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(right: 16, top: 8),
              child: TextButton(
                onPressed: limparCarrinho,
                child: Text('Excluir tudo', style: TextStyle(color: Colors.red)),
              ),
            ),

            // Lista de itens
            Expanded(
              child: ListView.builder(
                itemCount: itens.length,
                itemBuilder: (context, index) {
                  final item = itens[index];
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: item['cor'],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.image, size: 60, color: Colors.grey[700]),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item['nome'], style: TextStyle(fontWeight: FontWeight.bold)),
                              Text('Tamanho: ${item['tamanho']}'),
                              Text('Preço: \$${item['preco'].toStringAsFixed(2)}'),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.remove_circle_outline),
                                  onPressed: () {
                                    setState(() {
                                      if (item['quantidade'] > 1) item['quantidade']--;
                                    });
                                  },
                                ),
                                Text('${item['quantidade']}'),
                                IconButton(
                                  icon: Icon(Icons.add_circle_outline),
                                  onPressed: () {
                                    setState(() {
                                      item['quantidade']++;
                                    });
                                  },
                                ),
                              ],
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => removerItem(index),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Subtotal e botão de checkout
            Container(
              color: Colors.purple[50],
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Subtotal', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('\$${calcularSubtotal().toStringAsFixed(2)}',
                          style: TextStyle(fontSize: 18, color: Colors.green[700])),
                    ],
                  ),
                  SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      // ação de checkout
                    },
                    icon: Icon(Icons.shopping_cart_checkout),
                    label: Text('Finalizar Compra'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      textStyle: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
