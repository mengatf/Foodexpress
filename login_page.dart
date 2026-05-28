import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController campoEmail = TextEditingController();
  TextEditingController campoSenha = TextEditingController();
  bool mostrarSenha = false;
  String? erroLogin;

  void fazerLogin() {
    String email = campoEmail.text.trim();
    String senha = campoSenha.text;

    if (email.isEmpty || senha.isEmpty) {
      setState(() {
        erroLogin = "Preencha o e-mail e a senha.";
      });
      return;
    }

    // aceita qualquer email e senha, so nao pode estar vazio
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomePage(nomeUsuario: email)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1a0000), Color(0xFF8B0000), Color(0xFFE53935)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(28),
            child: Column(
              children: [
                SizedBox(height: 40),

                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white38, width: 2),
                  ),
                  child: Icon(Icons.fastfood, size: 55, color: Colors.white),
                ),

                SizedBox(height: 16),

                Text(
                  "FoodExpress",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2),
                ),

                SizedBox(height: 6),
                Text("Seu delivery favorito 🍔", style: TextStyle(color: Colors.white70, fontSize: 14)),
                SizedBox(height: 40),

                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, 8))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      Text("Entrar", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1a0000))),
                      SizedBox(height: 20),

                      TextField(
                        controller: campoEmail,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: "E-mail",
                          prefixIcon: Icon(Icons.email_outlined, color: Colors.red),
                          filled: true,
                          fillColor: Color(0xFFFFF5F5),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.red, width: 2)),
                        ),
                      ),

                      SizedBox(height: 14),

                      TextField(
                        controller: campoSenha,
                        obscureText: !mostrarSenha,
                        decoration: InputDecoration(
                          labelText: "Senha",
                          prefixIcon: Icon(Icons.lock_outline, color: Colors.red),
                          suffixIcon: IconButton(
                            onPressed: () => setState(() { mostrarSenha = !mostrarSenha; }),
                            icon: Icon(mostrarSenha ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                          ),
                          filled: true,
                          fillColor: Color(0xFFFFF5F5),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.red, width: 2)),
                        ),
                      ),

                      if (erroLogin != null) ...[
                        SizedBox(height: 10),
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red.shade200),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.error_outline, color: Colors.red, size: 16),
                              SizedBox(width: 8),
                              Text(erroLogin!, style: TextStyle(color: Colors.red, fontSize: 13)),
                            ],
                          ),
                        ),
                      ],

                      SizedBox(height: 20),

                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: fazerLogin,
                          child: Text("Entrar", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
