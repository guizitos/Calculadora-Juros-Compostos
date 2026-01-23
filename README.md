# Calculadora de Juros Compostos

Este projeto é uma aplicação Flutter que calcula o **montante final de um investimento com juros compostos**, permitindo simular diferentes cenários de aplicações financeiras.  

## Funcionalidades

- Inserir **investimento inicial**  
- Adicionar **aplicação mensal**  
- Definir o **período em meses**  
- Informar a **taxa de juros mensal (%)**  
- Cálculo automático do **montante final**  
- Exibição detalhada do rendimento **mês a mês**

## Interface

<p align="center">
  <img src="assets/images/calculadora.png" alt="Logo Calculadora" width="150"/>
</p>

## Estrutura do Projeto

- **main.dart** → Ponto de entrada da aplicação.  
- **CalculadoraJurosPage** → Página principal com os campos de entrada e cálculo.  
- **Função `_calcularJurosCompostos()`** → Responsável pelos cálculos de juros compostos.  

## Fórmula Utilizada

O cálculo segue a lógica de **juros compostos com aportes mensais**:

\[
M = C \cdot (1 + i)^t + A \cdot \frac{(1 + i)^t - 1}{i}
\]

Onde:  
- **M** → Montante final  
- **C** → Capital inicial  
- **i** → Taxa de juros ao mês (em decimal)  
- **t** → Tempo em meses  
- **A** → Aplicação mensal  

## 🛠️ Tecnologias Utilizadas

- [Flutter](https://flutter.dev/)  
- [Dart](https://dart.dev/)  
- [Device Preview](https://pub.dev/packages/device_preview) para simulação em diferentes dispositivos

## Demonstração

Você pode assistir a uma demonstração do aplicativo no YouTube:  
[Link do vídeo](## Demonstração

Você pode assistir a uma demonstração do aplicativo no YouTube:  
[Link do vídeo](https://youtu.be/k8nqJ3JRpME)



