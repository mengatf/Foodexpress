import 'package:flutter/material.dart';
import 'dados.dart';
import 'detalhe_produto_page.dart';
import 'carrinho_page.dart';

class HomePage extends StatefulWidget {
  final String nomeUsuario;
  HomePage({required this.nomeUsuario});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  void abrirFormulario({int? index}) {
    TextEditingController nomeController = TextEditingController();
    TextEditingController precoController = TextEditingController();
    TextEditingController descController = TextEditingController();

    if (index != null) {
      nomeController.text = listaProdutos[index]["nome"];
      precoController.text = listaProdutos[index]["preco"];
      descController.text = listaProdutos[index]["descricao"] ?? "";
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(index == null ? "Novo Produto" : "Editar Produto"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nomeController,
                  decoration: InputDecoration(
                    labelText: "Nome",
                    prefixIcon: Icon(Icons.fastfood, color: Colors.red),
                    filled: true, fillColor: Color(0xFFFFF5F5),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: precoController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Preco",
                    prefixIcon: Icon(Icons.attach_money, color: Colors.red),
                    filled: true, fillColor: Color(0xFFFFF5F5),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: descController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: "Descricao",
                    filled: true, fillColor: Color(0xFFFFF5F5),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancelar", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                if (index == null) {
                  listaProdutos.add({
                    "nome": nomeController.text,
                    "preco": precoController.text,
                    "descricao": descController.text,
                    "icone": Icons.fastfood,
                    "categoria": "Outros",
                    "tempo": "30-40 min",
                    "nota": "5.0",
                  });
                } else {
                  listaProdutos[index]["nome"] = nomeController.text;
                  listaProdutos[index]["preco"] = precoController.text;
                  listaProdutos[index]["descricao"] = descController.text;
                }
                setState(() {});
                Navigator.pop(context);
              },
              child: Text("Salvar", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void excluirProduto(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Text("Confirmar exclusao"),
        content: Text('Quer mesmo excluir "${listaProdutos[index]["nome"]}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Nao", style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() { listaProdutos.removeAt(index); });
              Navigator.pop(context);
            },
            child: Text("Sim, excluir", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  int get totalItensCarrinho {
    int total = 0;
    for (var item in carrinho) {
      total += item["qtd"] as int;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text("FoodExpress", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.red,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_outlined, color: Colors.white),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (c) => CarrinhoPage()))
                    .then((_) => setState(() {}));
                },
              ),
              if (totalItensCarrinho > 0)
                Positioned(
                  right: 6, top: 6,
                  child: Container(
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(color: Colors.yellow.shade700, shape: BoxShape.circle),
                    child: Text("$totalItensCarrinho", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(16, 14, 16, 20),
            color: Colors.red,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Ola, ${widget.nomeUsuario}! 👋", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                SizedBox(height: 4),
                Text("${listaProdutos.length} itens no cardapio", style: TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text("Cardapio", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
          ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 12),
              itemCount: listaProdutos.length,
              itemBuilder: (context, index) {
                var produto = listaProdutos[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 10),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => DetalheProdutoPage(produto: produto)),
                      ).then((_) => setState(() {}));
                    },
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Container(
                            width: 55, height: 55,
                            decoration: BoxDecoration(color: Color(0xFFFFEBEE), borderRadius: BorderRadius.circular(12)),
                            child: Icon(produto["icone"] ?? Icons.fastfood, color: Colors.red, size: 28),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(produto["nome"], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                SizedBox(height: 2),
                                Text(produto["categoria"] ?? "", style: TextStyle(color: Colors.grey, fontSize: 12)),
                                SizedBox(height: 5),
                                Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.amber, size: 13),
                                    SizedBox(width: 2),
                                    Text(produto["nota"] ?? "5.0", style: TextStyle(fontSize: 12)),
                                    SizedBox(width: 8),
                                    Icon(Icons.access_time, color: Colors.grey, size: 13),
                                    SizedBox(width: 2),
                                    Text(produto["tempo"] ?? "", style: TextStyle(fontSize: 12, color: Colors.grey)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text("R\$ ${produto["preco"]}", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15)),
                              SizedBox(height: 8),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () => abrirFormulario(index: index),
                                    child: Container(
                                      padding: EdgeInsets.all(5),
                                      decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(8)),
                                      child: Icon(Icons.edit, color: Colors.orange, size: 16),
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  GestureDetector(
                                    onTap: () => excluirProduto(index),
                                    child: Container(
                                      padding: EdgeInsets.all(5),
                                      decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8)),
                                      child: Icon(Icons.delete, color: Colors.red, size: 16),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.red,
        onPressed: () => abrirFormulario(),
        icon: Icon(Icons.add, color: Colors.white),
        label: Text("Novo item", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
