# Nexus

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![pub package](https://img.shields.io/pub/v/nexus.svg?logo=dart)](https://pub.dev/packages/nexus) 

Nexus é uma biblioteca de gerenciamento de estado para Flutter, leve e reativa. Inspirada na simplicidade do Riverpod e na clareza de fluxo do BLoC, Nexus oferece uma maneira rápida e com mínimo boilerplate para gerenciar o estado da sua aplicação.

## Filosofia

- **Simples e Intuitivo:** API mínima e fácil de aprender.
- **Rápido:** Otimizado para evitar reconstruções desnecessárias da UI.
- **Pouco Boilerplate:** Escreva menos código repetitivo e foque na lógica de negócio.
- **Seguro:** Utiliza o sistema de tipos do Dart para evitar erros comuns em tempo de execução.

## Instalação

Adicione o Nexus às dependências do seu projeto no arquivo `pubspec.yaml`.

```yaml
dependencies:
  nexus: ^1.0.0 # Substitua pela versão atual
```

Depois, execute `flutter pub get` no seu terminal.

## Como Usar

Usar o Nexus envolve três passos simples:

1.  **Criar um `NexusController`** para gerenciar seu estado.
2.  **Prover o controller** para a árvore de widgets com `NexusProvider`.
3.  **Acessar e reagir** às mudanças de estado na sua UI com `context.watch` e `context.read`.

### Exemplo Completo: Contador

#### 1. Crie o NexusController

Esta classe contém o estado (`state`) e os métodos para modificá-lo.

```dart
// counter_controller.dart
import 'package:nexus/nexus.dart';

class CounterController extends NexusController<int> {
  // Define o estado inicial como 0
  CounterController() : super(0);

  // Ações para modificar o estado
  void increment() => update(state + 1);
  void decrement() => update(state - 1);
}
```

#### 2. Use o NexusProvider

Envolva o widget que precisa de acesso ao estado (ou a aplicação inteira) com `NexusProvider`.

```dart
// main.dart
import 'package:flutter/material.dart';
import 'package:nexus/nexus.dart';
import 'counter_controller.dart';

void main() {
  runApp(
    // O NexusProvider cria e disponibiliza o controller para os widgets filhos.
    NexusProvider(
      create: (_) => CounterController(),
      child: const MyApp(),
    ),
  );
}
```

#### 3. Acesse o Estado na UI

Use as extensões do `BuildContext` para interagir com seu `NexusController`.

-   `context.watch<T>()`: Assiste a mudanças no estado. O widget será reconstruído quando o estado mudar.
-   `context.read<T>()`: Lê a instância do controller, ideal para chamar métodos sem reconstruir o widget.

```dart
// home_page.dart
class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Assiste ao CounterController. Este widget será reconstruído a cada mudança.
    final count = context.watch<CounterController>().state;

    return Scaffold(
      appBar: AppBar(title: const Text('Nexus Counter Example')),
      body: Center(
        child: Text(
          '$count',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            // Usa 'read' para chamar a ação sem reconstruir o botão.
            onPressed: () => context.read<CounterController>().increment(),
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            onPressed: () => context.read<CounterController>().decrement(),
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
```

## Uso Avançado: Estados Assíncronos

Nexus vem com a classe selada `AsyncNexusState` para lidar facilmente com estados de loading, data e erro.

```dart
// 1. Crie um controller que gerencia um estado assíncrono
class UserController extends NexusController<AsyncNexusState<String>> {
  UserController() : super(const NexusData('')); // Estado inicial

  Future<void> fetchUser() async {
    update(const NexusLoading());
    try {
      // Simula uma chamada de API
      final user = await Future.delayed(
        const Duration(seconds: 2),
        () => 'John Doe',
      );
      update(NexusData(user));
    } catch (e) {
      update(NexusError(e));
    }
  }
}

// 2. Reaja a cada estado na UI
class UserWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userState = context.watch<UserController>().state;

    // Use um switch para tratar cada caso do estado assíncrono
    switch (userState) {
      case NexusLoading():
        return const CircularProgressIndicator();
      case NexusError():
        return const Text('Failed to load user.');
      case NexusData<String>():
        return Text('User: ${userState.value}');
      default:
        return const Text('No user data.');
    }
  }
}
```

## Contribuições

Contribuições são bem-vindas! Sinta-se à vontade para abrir uma issue ou enviar um pull request.

## Licença

Este projeto está licenciado sob a [Licença MIT](LICENSE).