import 'package:flutter/material.dart';
import 'dados.dart';

class CarrinhoPage extends StatefulWidget {
  @override
  State<CarrinhoPage> createState() => _CarrinhoPageState();
}

class _CarrinhoPageState extends State<CarrinhoPage> {

  double get totalGeral {
    double total = 0;
    for (var item in carrinho) {
      double preco = double.tryParse(item["produto"]["preco"].toString()) ?? 0;
      total += preco * (item["qtd"] as int);
    }
    return total;
  }

  void alterarQtd(int index, int delta) {
    setState(() {
      carrinho[index]["qtd"] += delta;
      if (carrinho[index]["qtd"] <= 0) {
        carrinho.removeAt(index);
      }
    });
  }

  void finalizarPedido() {
    if (carrinho.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text("Pedido feito!"),
          ],
        ),
        content: Text("Seu pedido foi enviado para a cozinha.\nTempo estimado: 30-45 min."),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() { carrinho.clear(); });
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text("Ok", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Carrinho", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.red,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: carrinho.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey.shade300),
                  SizedBox(height: 16),
                  Text("Carrinho vazio", style: TextStyle(color: Colors.grey, fontSize: 18)),
                  SizedBox(height: 8),
                  Text("Adicione itens do cardapio", style: TextStyle(color: Colors.grey.shade400, fontSize: 14)),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.all(12),
                    itemCount: carrinho.length,
                    itemBuilder: (context, index) {
                      var item = carrinho[index];
                      var produto = item["produto"];
                      int qtd = item["qtd"];
                      double preco = double.tryParse(produto["preco"].toString()) ?? 0;

                      return Card(
                        margin: EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Container(
                                width: 48, height: 48,
                                decoration: BoxDecoration(color: Color(0xFFFFEBEE), borderRadius: BorderRadius.circular(10)),
                                child: Icon(produto["icone"] ?? Icons.fastfood, color: Colors.red, size: 24),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(produto["nome"], style: TextStyle(fontWeight: FontWeight.bold)),
                                    Text("R\$ ${(preco * qtd).toStringAsFixed(2)}", style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () => alterarQtd(index, -1),
                                    child: Container(
                                      width: 30, height: 30,
                                      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
                                      child: Icon(Icons.remove, size: 16),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 10),
                                    child: Text("$qtd", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  ),
                                  GestureDetector(
                                    onTap: () => alterarQtd(index, 1),
                                    child: Container(
                                      width: 30, height: 30,
                                      decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)),
                                      child: Icon(Icons.add, color: Colors.white, size: 16),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // rodape com total e botao finalizar
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -3))],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total do pedido:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          Text("R\$ ${totalGeral.toStringAsFixed(2)}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red)),
                        ],
                      ),
                      SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: finalizarPedido,
                          child: Text("Finalizar pedido", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
