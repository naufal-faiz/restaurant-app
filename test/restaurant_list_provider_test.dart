import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:seru_food/data/api/api_service.dart';
import 'package:seru_food/data/model/restaurant.dart';
import 'package:seru_food/data/model/restaurant_list_response.dart';
import 'package:seru_food/provider/restaurant_list_provider.dart';
import 'package:seru_food/static/restaurant_list_result_state.dart';

class MockApiService extends Mock implements ApiService {}

void main() {
  late RestaurantListProvider provider;
  late MockApiService mockApiService;

  setUp(() {
    mockApiService = MockApiService();
    provider = RestaurantListProvider(mockApiService);
  });

  group('RestaurantListProvider Unit Tests', () {
    test('State awal harus berupa RestaurantListNoneState', () {
      expect(provider.resultState, isA<RestaurantListNoneState>());
    });

    test(
      'Harus mengembalikan daftar restoran saat fetch API berhasil',
      () async {
        final dummyRestaurant = Restaurant(
          id: 'rqdv5juczeskfw1e867',
          name: 'Melting Pot',
          description: 'Lorem ipsum dolor sit amet',
          pictureId: '14',
          city: 'Medan',
          rating: 4.2,
        );
        final mockResponse = RestaurantListResponse(
          error: false,
          message: 'success',
          count: 1,
          restaurants: [dummyRestaurant],
        );

        when(
          () => mockApiService.getRestaurantList(),
        ).thenAnswer((_) async => mockResponse);

        await provider.fetchRestaurantList();

        expect(provider.resultState, isA<RestaurantListLoadedState>());
        final loadedState = provider.resultState as RestaurantListLoadedState;
        expect(loadedState.data, isNotEmpty);
        expect(loadedState.data.first.id, equals('rqdv5juczeskfw1e867'));
        verify(() => mockApiService.getRestaurantList()).called(1);
      },
    );

    test(
      'Harus mengembalikan kesalahan saat fetch API gagal (API Error)',
      () async {
        when(
          () => mockApiService.getRestaurantList(),
        ).thenThrow(Exception('Failed to load restaurant'));

        await provider.fetchRestaurantList();

        expect(provider.resultState, isA<RestaurantListErrorState>());
        final errorState = provider.resultState as RestaurantListErrorState;
        expect(errorState.error, equals('Terjadi kesalahan saat memuat data'));
        verify(() => mockApiService.getRestaurantList()).called(1);
      },
    );

    test(
      'Harus mengembalikan kesalahan koneksi internet (SocketException)',
      () async {
        when(
          () => mockApiService.getRestaurantList(),
        ).thenThrow(const SocketException('No Internet'));

        await provider.fetchRestaurantList();

        expect(provider.resultState, isA<RestaurantListErrorState>());
        final errorState = provider.resultState as RestaurantListErrorState;
        expect(errorState.error, equals('Koneksi internet tidak tersedia'));
        verify(() => mockApiService.getRestaurantList()).called(1);
      },
    );
  });
}
