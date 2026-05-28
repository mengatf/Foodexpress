import 'package:flutter/material.dart';

// usuarios cadastrados (em memoria por enquanto, depois migro pro banco)
List<Map<String, dynamic>> usuariosCadastrados = [
  {"email": "admin@foodexpress.com", "senha": "123456", "nome": "Admin"},
];

// produtos do cardapio
List<Map<String, dynamic>> listaProdutos = [
  {
    "nome": "X-Burger",
    "preco": "25",
    "descricao": "Hamburguer com queijo, alface, tomate e molho especial. Acompanha pao brioche.",
    "icone": Icons.lunch_dining,
    "categoria": "Lanches",
    "tempo": "20-30 min",
    "nota": "4.8",
  },
  {
    "nome": "Pizza Margherita",
    "preco": "40",
    "descricao": "Pizza italiana com molho de tomate, mussarela e manjericao. Massa fininha e crocante.",
    "icone": Icons.local_pizza,
    "categoria": "Pizzas",
    "tempo": "30-45 min",
    "nota": "4.9",
  },
  {
    "nome": "Refrigerante",
    "preco": "8",
    "descricao": "Lata 350ml gelada. Pode escolher Coca, Guarana, Sprite ou Fanta.",
    "icone": Icons.local_drink,
    "categoria": "Bebidas",
    "tempo": "rapido",
    "nota": "4.5",
  },
];

// itens do carrinho: {"produto": {...}, "qtd": 2}
List<Map<String, dynamic>> carrinho = [];
