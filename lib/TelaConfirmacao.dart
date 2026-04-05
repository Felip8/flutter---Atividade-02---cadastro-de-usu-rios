import 'package:flutter/material.dart';

class TelaConfirmacao extends StatelessWidget {
  final String nome;
  final String idade;
  final String email;
  final String sexo;
  final bool termos;

  const TelaConfirmacao({
    super.key,
    required this.nome,
    required this.idade,
    required this.email,
    required this.sexo,
    required this.termos,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirmação",
          style: TextStyle(
            color: Colors.white,
            fontWeight: .bold
        ),),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Dados Informados:",
                style: TextStyle(
                    fontSize: 20, fontWeight:
                FontWeight.bold)
            ),
            const SizedBox(height: 20),
            Text("Nome: $nome",
                style: const TextStyle(
                    fontSize: 18)
            ),
            const SizedBox(height: 10),
            Text("Idade: $idade",
                style: const TextStyle(
                    fontSize: 18)
            ),
            const SizedBox(height: 10),
            Text("Email: $email",
                style: const TextStyle(
                    fontSize: 18)
            ),
            const SizedBox(height: 10),
            Text("Sexo: $sexo",
                style: const TextStyle(
                    fontSize: 18)
            ),
            const SizedBox(height: 10),
            Text("Termos aceitos: ${termos ? "Sim" : "Não"}",
                style: const TextStyle(
                    fontSize: 18)
            ),
            const SizedBox(
              height: 300,
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
            ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Voltar"),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: OutlinedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Editar"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}