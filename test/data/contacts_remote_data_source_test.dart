import 'package:contacts_manager/core/network/dio_client.dart';
import 'package:contacts_manager/data/datasources/remote/contacts_remote_data_source.dart';
import 'package:contacts_manager/domain/entities/app_failure.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late ContactsRemoteDataSourceImpl dataSource;

  setUp(() {
    mockDio = MockDio();
    dataSource = ContactsRemoteDataSourceImpl(mockDio);
  });

  group('mapDioExceptionToFailure', () {
    final req = RequestOptions(path: '/users');

    test('maps timeout exceptions to TimeoutFailure', () {
      final failure = mapDioExceptionToFailure(
        DioException(requestOptions: req, type: DioExceptionType.receiveTimeout),
      );
      expect(failure, isA<TimeoutFailure>());
    });

    test('maps connectionError to NoConnectionFailure', () {
      final failure = mapDioExceptionToFailure(
        DioException(requestOptions: req, type: DioExceptionType.connectionError),
      );
      expect(failure, isA<NoConnectionFailure>());
    });

    test('maps cancel to CancelledFailure', () {
      final failure = mapDioExceptionToFailure(
        DioException(requestOptions: req, type: DioExceptionType.cancel),
      );
      expect(failure, isA<CancelledFailure>());
    });

    test('maps 400 vs 500 ServerFailure retryability accurately', () {
      final clientErr = mapDioExceptionToFailure(
        DioException(
          requestOptions: req,
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: req,
            statusCode: 400,
            data: {'message': 'Invalid email'},
          ),
        ),
      );
      expect(clientErr, isA<ServerFailure>());
      expect((clientErr as ServerFailure).isRetryable, isFalse);
      expect(clientErr.message, 'Invalid email');

      final serverErr = mapDioExceptionToFailure(
        DioException(
          requestOptions: req,
          type: DioExceptionType.badResponse,
          response: Response(requestOptions: req, statusCode: 503),
        ),
      );
      expect(serverErr, isA<ServerFailure>());
      expect((serverErr as ServerFailure).isRetryable, isTrue);
    });
  });

  group('ContactsRemoteDataSourceImpl', () {
    test('fetchUsers parses UsersPageDto', () async {
      when(
        () => mockDio.get<Map<String, dynamic>>(
          '/users',
          queryParameters: {'limit': 20, 'skip': 0},
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(path: '/users'),
          data: {
            'users': [
              {
                'id': 1,
                'firstName': 'Emily',
                'lastName': 'Johnson',
                'email': 'emily@example.com',
                'phone': '+1 555-0100',
              },
            ],
            'total': 100,
            'skip': 0,
            'limit': 20,
          },
        ),
      );

      final page = await dataSource.fetchUsers(limit: 20, skip: 0);
      expect(page.total, 100);
      expect(page.users.single.firstName, 'Emily');
    });

    test('wraps DioException into AppFailure', () async {
      when(
        () => mockDio.post<Map<String, dynamic>>(
          '/users/add',
          data: any(named: 'data'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/users/add'),
          type: DioExceptionType.connectionError,
        ),
      );

      await expectLater(
        () => dataSource.createUser({'firstName': 'Test'}),
        throwsA(isA<NoConnectionFailure>()),
      );
    });
  });
}
