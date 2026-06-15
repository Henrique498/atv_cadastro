import 'package:flutter/material.dart';
import 'package:telas/pages/TeladeCadastro.dart';
import 'package:telas/pages/TeladeLogin.dart';

class Homepage extends StatelessWidget{
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Página inicial'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const Teladelogin(),
              )
            );
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Text(
              'Bem-vindo à tela inicial',
              style: TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TeladeCadastro(),
                  ),
                );
              },
              
              child: const Text('Ir para tela de cadastro'),

            )
          ],
        ),
      ),
    );

  }
}