import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_canteen/app_state.dart';

void main() {
  // ============================================================
  // Тесты для модели данных Dish
  // ============================================================
  group('Dish model tests', () {
    test('Dish создаётся с корректными полями', () {
      final dish = Dish(
        id: 'test-1',
        name: 'Тестовое блюдо',
        category: 'Супы',
        price: 500,
        imageUrl: 'https://example.com/image.jpg',
        icon: const IconData(0xe000),
        composition: 'Тест, тест, тест',
        allergens: ['Глютен'],
      );

      expect(dish.id, 'test-1');
      expect(dish.name, 'Тестовое блюдо');
      expect(dish.category, 'Супы');
      expect(dish.price, 500);
      expect(dish.allergens, ['Глютен']);
    });

    test('Dish по умолчанию имеет пустой список аллергенов', () {
      final dish = Dish(
        id: 'test-2',
        name: 'Блюдо без аллергенов',
        category: 'Второе',
        price: 800,
        imageUrl: 'https://example.com/image.jpg',
        icon: const IconData(0xe000),
        composition: 'Рис, говядина',
      );

      expect(dish.allergens, isEmpty);
    });
  });

  // ============================================================
  // Тесты для глобального списка блюд
  // ============================================================
  group('allDishes data tests', () {
    test('allDishes не пустой', () {
      expect(allDishes, isNotEmpty);
    });

    test('У каждого блюда есть уникальный id', () {
      final ids = allDishes.map((d) => d.id).toList();
      final uniqueIds = ids.toSet();
      expect(ids.length, uniqueIds.length);
    });

    test('Все блюда принадлежат известным категориям', () {
      const validCategories = {'Супы', 'Второе', 'Напитки', 'Выпечка'};
      for (final dish in allDishes) {
        expect(validCategories, contains(dish.category),
            reason: 'Блюдо "${dish.name}" имеет неизвестную категорию "${dish.category}"');
      }
    });

    test('У всех блюд цена больше нуля', () {
      for (final dish in allDishes) {
        expect(dish.price, greaterThan(0),
            reason: 'Блюдо "${dish.name}" имеет нулевую или отрицательную цену');
      }
    });

    test('В allDishes есть блюда 4 категорий', () {
      final categories = allDishes.map((d) => d.category).toSet();
      expect(categories.length, 4);
    });
  });

  // ============================================================
  // Тесты для функций корзины
  // ============================================================
  group('Cart functions tests', () {
    final testDish = Dish(
      id: 'cart-test',
      name: 'Тест корзины',
      category: 'Напитки',
      price: 300,
      imageUrl: 'https://example.com/img.jpg',
      icon: const IconData(0xe000),
      composition: 'Вода',
    );

    setUp(() {
      // Сбрасываем корзину перед каждым тестом
      clearCart();
    });

    test('Корзина изначально пуста', () {
      expect(cartNotifier.value, isEmpty);
    });

    test('addToCart добавляет блюдо в корзину', () {
      addToCart(testDish);
      expect(cartNotifier.value.length, 1);
      expect(cartNotifier.value.first.dish.id, 'cart-test');
      expect(cartNotifier.value.first.quantity, 1);
    });

    test('addToCart увеличивает количество при повторном добавлении', () {
      addToCart(testDish);
      addToCart(testDish);
      expect(cartNotifier.value.length, 1);
      expect(cartNotifier.value.first.quantity, 2);
    });

    test('removeFromCart уменьшает количество', () {
      addToCart(testDish);
      addToCart(testDish);
      removeFromCart(testDish);
      expect(cartNotifier.value.first.quantity, 1);
    });

    test('removeFromCart удаляет блюдо, если количество равно 1', () {
      addToCart(testDish);
      removeFromCart(testDish);
      expect(cartNotifier.value, isEmpty);
    });

    test('removeCartItemAt удаляет элемент по индексу', () {
      addToCart(testDish);
      removeCartItemAt(0);
      expect(cartNotifier.value, isEmpty);
    });

    test('clearCart очищает всю корзину', () {
      addToCart(testDish);
      addToCart(testDish);
      clearCart();
      expect(cartNotifier.value, isEmpty);
    });

    test('Подсчёт итоговой суммы работает корректно', () {
      addToCart(testDish);
      addToCart(testDish);
      final total = cartNotifier.value.fold(0, (sum, item) => sum + (item.dish.price * item.quantity));
      expect(total, 600); // 300 * 2
    });
  });

  // ============================================================
  // Тест CartItem модели
  // ============================================================
  group('CartItem model tests', () {
    test('CartItem создаётся с quantity = 1 по умолчанию', () {
      final dish = Dish(
        id: 'ci-1',
        name: 'Тест',
        category: 'Супы',
        price: 100,
        imageUrl: '',
        icon: const IconData(0xe000),
        composition: 'Тест',
      );
      final item = CartItem(dish: dish);
      expect(item.quantity, 1);
      expect(item.dish, dish);
    });
  });
}
