import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod/riverpod.dart';

part 'providers.g.dart';

// ...existing code...
// NIVEL 1: Provider simple
@riverpod
String welcomeMessage(Ref ref) {
  return '¡Bienvenido a la Arquitectura Reactiva Moderna!';
}

// NIVEL 2: Estado mutable con Counter
@riverpod
class Counter extends _$Counter {
  @override
  int build() {
    return 0;
  }

  void increment() {
    state++;
  }

  void reset() {
    state = 0;
  }
}

// NIVEL 3: Estado asíncrono con ProductList
@riverpod
class ProductList extends _$ProductList {
  @override
  Future<List<String>> build() async {
    await Future.delayed(const Duration(seconds: 2));
    return ['Laptop', 'Mouse', 'Teclado'];
  }

  Future<void> addProduct(String item) async {
    final previousState = await future;

    state = const AsyncValue.loading();

    try {
      await Future.delayed(const Duration(seconds: 1));

      if (item.contains("error")) {
        throw Exception("Error simulado al guardar en servidor");
      }

      final newList = [...previousState, item];
      state = AsyncValue.data(newList);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}