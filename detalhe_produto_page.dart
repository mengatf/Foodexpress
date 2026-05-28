import 'package:flutter/material.dart';
import 'dados.dart';
import 'carrinho_page.dart';

class DetalheProdutoPage extends StatefulWidget {
  final Map<String, dynamic> produto;
  DetalheProdutoPage({required this.produto});

  @override
  State<DetalheProdutoPage> createState() => _DetalheProdutoPageState();
}

class _DetalheProdutoPageState extends State<DetalheProdutoPage> {
  int qtd = 1;

  void adicionarAoCarrinho() {
    var p = widget.produto;

    // verifica se o item ja esta no carrinho
    int indexExistente = carrinho.indexWhere((item) => item["produto"]["nome"] == p["nome"]);

    if (indexExistente >= 0) {
      // ja existe, so soma a quantidade
      carrinho[indexExistente]["qtd"] += qtd;
    } else {
      carrinho.add({"produto": p, "qtd": qtd});
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("$qtd x ${p["nome"]} adicionado ao carrinho!"),
        backgroundColor: Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        action: SnackBarAction(
          label: "Ver carrinho",
          textColor: Colors.white,
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (c) => CarrinhoPage()));
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var p = widget.produto;
    double preco = double.tryParse(p["preco"].toString()) ?? 0;
    double totalPedido = preco * qtd;

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: Colors.red,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF8B0000), Color(0xFFE53935)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Container(
                      width: 100, height: 100,
                      decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
                      child: Icon(p["icone"] ?? Icons.fastfood, size: 60, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p["nome"], style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                            SizedBox(height: 4),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(color: Color(0xFFFFE0E0), borderRadius: BorderRadius.circular(20)),
                              child: Text(p["categoria"] ?? "Produto", style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                      ),
                      Text("R\$ ${p["preco"]}", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red)),
                    ],
                  ),

                  SizedBox(height: 12),

                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      SizedBox(width: 4),
                      Text(p["nota"] ?? "5.0", style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(width: 16),
                      Icon(Icons.access_time, color: Colors.blue, size: 16),
                      SizedBox(width: 4),
                      Text(p["tempo"] ?? "--", style: TextStyle(color: Colors.grey)),
                    ],
                  ),

                  SizedBox(height: 16),
                  Divider(),
                  SizedBox(height: 10),

                  Text("Descricao", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text(p["descricao"] ?? "Sem descricao.", style: TextStyle(fontSize: 14, color: Colors.grey.shade700, height: 1.6)),

                  SizedBox(height: 24),

                  Text("Quantidade", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),

                  Row(
                    children: [
                      GestureDetector(
                        onTap: () { if (qtd > 1) setState(() { qtd--; }); },
                        child: Container(
                          width: 38, height: 38,
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade300)),
                          child: Icon(Icons.remove, size: 18),
                        ),
                      ),
                      SizedBox(width: 14),
                      Text("$qtd", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      SizedBox(width: 14),
                      GestureDetector(
                        onTap: () => setState(() { qtd++; }),
                        child: Container(
                          width: 38, height: 38,
                          decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                          child: Icon(Icons.add, color: Colors.white, size: 18),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 28),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: adicionarAoCarrinho,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.shopping_cart, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            "Adicionar  •  R\$ ${totalPedido.toStringAsFixed(2)}",
                            style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
