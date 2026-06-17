import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To Do MinimaList',
      // identidade visual
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Cores.azul,
          brightness: Brightness.light,
        ),

        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12),
          ),
          margin: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 6,
            ),
        )
      ),      
      home: const TarefaScreen(),
    );
  }
}

class Cores {
  static const Color azul = Color(0xFF78cdd0);
}

class TarefaScreen extends StatefulWidget{
     const TarefaScreen({super.key});
     @override
     State<TarefaScreen> createState() => _TarefaScreen();
}

class _TarefaScreen extends State<TarefaScreen> {

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const SizedBox(height: 20),
            Image.asset(
              'assets/images/logo.png',
              height: 150
            ),
            const SizedBox(height: 20),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(4, 4),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Center(
                        child: Text(
                          'Bem-vindo de volta',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      Center(
                        child: Text(
                          'Faça login na sua conta',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w100
                          ),
                        ),
                      ),

                      const SizedBox(height: 80),

                      TextField(
                        decoration: const InputDecoration(
                          labelText: 'Digite seu e-mail',
                          border: UnderlineInputBorder(),
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                      ),
                      const SizedBox(height: 20),

                      TextField(
                        decoration: const InputDecoration(
                          labelText: 'Digite sua senha',
                          border: UnderlineInputBorder(),
                          prefixIcon: Icon(Icons.lock_outline),
                          
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          // Ação que ocorre quando o botão é pressionado
                          print('Login');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF6c63ff),
                        ),
                        child: Text(
                          'Entrar',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}