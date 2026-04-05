import 'package:flutter/material.dart';
import 'TelaConfirmacao.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _idadeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String? _sexoSelecionado;
  bool _termosAceitos = false;

  void _validarECadastrar() {
    String erro = "";

    if (_nomeController.text.isEmpty) {
      erro = "Nome não pode ser vazio";
    } else if (_idadeController.text.isEmpty) {
      erro = "Idade não pode ser vazia";
    } else {
      try {
        int idade = int.parse(_idadeController.text);
        if (idade < 18) {
          erro = "Deve ser maior ou igual a 18";
        }
      } catch (e) {
        erro = "Idade deve ser um número";
      }
    }

    if (erro.isEmpty && (!_emailController.text.contains("@") || !_emailController.text.contains("."))) {
      erro = "Email deve conter '@' e '.'";
    } else if (erro.isEmpty && _sexoSelecionado == null) {
      erro = "Sexo deve estar selecionado";
    } else if (erro.isEmpty && !_termosAceitos) {
      erro = "O checkbox deve estar marcado";
    }

    if (erro.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(erro), backgroundColor: Colors.red),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaConfirmacao(
          nome: _nomeController.text,
          idade: _idadeController.text,
          email: _emailController.text,
          sexo: _sexoSelecionado!,
          termos: _termosAceitos,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(204, 248, 255, 1.0),
      appBar: AppBar(
        title: const Text("Cadastro de Usuário", style: TextStyle(
            fontWeight: .bold,
        color: Colors.white), ),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              const Text(
                "Preencha os campos abaixo",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25),
              TextField(
                controller: _nomeController,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: "Nome",
                  hintText: "Digite seu nome",
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(15), //espaço do padding interno nos input 🤐🤐 n esquecer
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _idadeController,
                keyboardType: TextInputType.number,//teclado numérico
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: "Idade",
                  hintText: "Digite sua idade",
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(15),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: "Email",
                  hintText: "testemail@gmail.com",
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(15),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
                ),
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: _sexoSelecionado,
                decoration: InputDecoration(
                  labelText: "Sexo",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
                ),
                items: ["Masculino", "Feminino", "Outro"]
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (val) => setState(() => _sexoSelecionado = val),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: _termosAceitos,
                    onChanged: (val) => setState(() => _termosAceitos = val!),
                  ),
                  const Expanded(child: Text("Aceito os termos de uso (obrigatório)")),
                ],
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  ),
                  onPressed: _validarECadastrar,
                  child: const Text("Cadastrar", style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}