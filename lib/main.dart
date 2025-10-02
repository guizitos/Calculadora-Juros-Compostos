import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart'; 

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, 
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Juros',
      useInheritedMediaQuery: true,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const CalculadoraJurosPage(title: 'Calculadora de Juros Compostos'),
    );
  }
}
/// Página principal da Calculadora de Juros Compostos
class CalculadoraJurosPage extends StatefulWidget {
  const CalculadoraJurosPage({Key? key, required this.title}) : super(key: key);
  final String title;

  @override
  State<CalculadoraJurosPage> createState() => _CalculadoraJurosPageState();
}

/// Estado da página principal que controla os cálculos e exibição dos dados
class _CalculadoraJurosPageState extends State<CalculadoraJurosPage> {
  // Controladores para capturar os valores digitados
  final capitalController = TextEditingController();
  final aplicacaoMensalController = TextEditingController();
  final mesesController = TextEditingController();
  final taxaJurosMesController = TextEditingController();

  // Variáveis para armazenar os dados e cálculos
  late double capital = 0.0;
  late double aplicacaoMensal = 0.0;
  late int meses = 0;
  late double taxaJurosMes = 0.0;
  late double rendimentoMensal = 0.0;
  late double rendimentoFinal = 0.0;
  late double montante = 0.0;

  // Listas para exibir os valores calculados
  List<String> valores = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        title: const Text("Calculadora de Juros Compostos"),
      ),
      body: Center(
        child: Card(
          elevation: 8,
          color: Colors.blue[50],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          margin: const EdgeInsets.all(20.0),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Image.asset(
                      "assets/images/calculadora.png",
                      height: 128,
                      width: 128,
                    ),
                  ),
                  const SizedBox(height: 20),
                // Campos de entrada
                _campoTexto(controller: capitalController, label: 'Investimento inicial'),
                _campoTexto(controller: aplicacaoMensalController, label: 'Aplicação Mensal'),
                _campoTexto(controller: mesesController, label: 'Período em meses'),
                _campoTexto(controller: taxaJurosMesController, label: 'Rentabilidade Mês (%)'),

                const SizedBox(height: 20),
                // Botão para calcular os juros compostos
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14.0),
                  ),
                  onPressed: _calcularJurosCompostos,
                  child: const Text(
                    'Calcular',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 16), 
                // Exibição do montante total após o cálculo
                Center(
                  child: Text(
                    montante == 0
                        ? "Insira os dados para calcular"
                        : "Montante final: R${montante.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 18, 
                      fontWeight: FontWeight.bold
                      ),
                    ),
                  ),

                const SizedBox(height: 16),

                // Lista que exibe os rendimentos mês a mês
                if (valores.isNotEmpty)
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: valores.length,
                    itemBuilder: (context, index) {
                      final rendimento = valores[index];
                      final mes = index + 1;
                      return ListTile(
                        title: Text('Mês $mes: R\$ $rendimento'),
                      );
                    },
                  )
                ],
              )
            ),
          ),
        )
      ),
    );
  }

  /// Função para criar um campo de texto reutilizável
  Widget _campoTexto({required TextEditingController controller, required String label}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical:6.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        keyboardType: TextInputType.number, // Apenas números
      ),
    );
  }

  /// Função para calcular os juros compostos
  void _calcularJurosCompostos() {
    // Captura e converte os valores digitados
    capital = double.tryParse(capitalController.text) ?? 0.0;
    aplicacaoMensal = double.tryParse(aplicacaoMensalController.text) ?? 0.0;
    meses = int.tryParse(mesesController.text) ?? 0;
    taxaJurosMes = (double.tryParse(taxaJurosMesController.text) ?? 0.0 ) / 100; // Converte para percentual

    // Limpa os dados anteriores
    rendimentoFinal = 0.0;
    montante = 0.0;
    valores.clear();

    // Realiza os cálculos para cada mês
    for (int i = 0; i < meses; i++) {
      rendimentoMensal = capital * taxaJurosMes;
      rendimentoFinal += rendimentoMensal;
      montante = capital + rendimentoMensal;

      // Adiciona a aplicação mensal ao capital
      capital += rendimentoMensal + aplicacaoMensal;

      // Armazena os rendimentos para exibição
      valores.add(rendimentoMensal.toStringAsFixed(2));
    }

    // Atualiza a interface com os novos valores
    setState(() {});
  }
}
