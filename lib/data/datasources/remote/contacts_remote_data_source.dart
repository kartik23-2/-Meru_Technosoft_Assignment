import 'package:dio/dio.dart';

import '../../../core/config/app_constants.dart';
import '../../../core/network/dio_client.dart';
import '../../../domain/entities/app_failure.dart';
import '../../models/user_dto.dart';
import '../../models/users_page_dto.dart';

/// Contract for remote DummyJSON contact operations.
abstract interface class ContactsRemoteDataSource {
  Future<UsersPageDto> fetchUsers({
    required int limit,
    required int skip,
    CancelToken? cancelToken,
  });

  Future<UsersPageDto> searchUsers({
    required String query,
    int limit = AppConstants.pageSize,
    int skip = 0,
    CancelToken? cancelToken,
  });

  Future<UserDto> fetchUserById(
    int serverId, {
    CancelToken? cancelToken,
  });

  Future<UserDto> createUser(Map<String, dynamic> payload);

  Future<UserDto> updateUser(int serverId, Map<String, dynamic> payload);

  Future<void> deleteUser(int serverId);
}

class ContactsRemoteDataSourceImpl implements ContactsRemoteDataSource {
  ContactsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<UsersPageDto> fetchUsers({
    required int limit,
    required int skip,
    CancelToken? cancelToken,
  }) async {
    return _guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        AppConstants.usersEndpoint,
        queryParameters: {'limit': limit, 'skip': skip},
        cancelToken: cancelToken,
      );
      return UsersPageDto.fromJson(response.data ?? const {});
    });
  }

  @override
  Future<UsersPageDto> searchUsers({
    required String query,
    int limit = AppConstants.pageSize,
    int skip = 0,
    CancelToken? cancelToken,
  }) async {
    return _guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        AppConstants.usersSearchEndpoint,
        queryParameters: {'q': query, 'limit': limit, 'skip': skip},
        cancelToken: cancelToken,
      );
      return UsersPageDto.fromJson(response.data ?? const {});
    });
  }

  @override
  Future<UserDto> fetchUserById(
    int serverId, {
    CancelToken? cancelToken,
  }) async {
    return _guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '${AppConstants.usersEndpoint}/$serverId',
        cancelToken: cancelToken,
      );
      final data = response.data;
      if (data == null) {
        throw const NotFoundFailure('Empty response from server.');
      }
      return UserDto.fromJson(data);
    });
  }

  @override
  Future<UserDto> createUser(Map<String, dynamic> payload) async {
    return _guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        AppConstants.addUserEndpoint,
        data: payload,
      );
      final data = response.data;
      if (data == null) {
        throw const ServerFailure('Server returned an empty create response.');
      }
      return UserDto.fromJson(data);
    });
  }

  @override
  Future<UserDto> updateUser(
    int serverId,
    Map<String, dynamic> payload,
  ) async {
    return _guard(() async {
      final response = await _dio.put<Map<String, dynamic>>(
        '${AppConstants.usersEndpoint}/$serverId',
        data: payload,
      );
      final data = response.data;
      if (data == null) {
        throw const ServerFailure('Server returned an empty update response.');
      }
      return UserDto.fromJson(data);
    });
  }

  @override
  Future<void> deleteUser(int serverId) async {
    return _guard(() async {
      await _dio.delete<Map<String, dynamic>>(
        '${AppConstants.usersEndpoint}/$serverId',
      );
    });
  }

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (e) {
      throw mapDioExceptionToFailure(e);
    } on AppFailure {
      rethrow;
    } catch (e) {
      throw UnexpectedFailure('Failed to parse server response.', e);
    }
  }
}
