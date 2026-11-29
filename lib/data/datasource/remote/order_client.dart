import 'package:dio/dio.dart';
import 'package:smart_courier_assistant_app/data/models/api/order_delivery_proof_request.dart';
import 'package:smart_courier_assistant_app/data/models/api/order_info_model.dart';
import 'package:smart_courier_assistant_app/data/models/api/order_save_request.dart';
import 'package:smart_courier_assistant_app/exceptions/access_denied_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/data_not_found_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/invalid_credentials_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/invalid_validation_exception.dart';

class OrderClient {
  final Dio _dio;

  OrderClient(this._dio);

  Future<void> createOrder(
    String clientFullName,
    String clientPhoneNumber,
    String address,
    DateTime deliveryBy,
    double latitude,
    double longitude,
    int bottleQuantity,
  ) async {
    final orderSave = OrderSaveRequest(
      clientFullName: clientFullName,
      clientPhoneNumber: clientPhoneNumber,
      deliveryBy: deliveryBy,
      address: address,
      latitude: latitude,
      bottleQuantity: bottleQuantity,
      longitude: longitude,
    );
    try {
      await _dio.post(
        '/orders',
        data: orderSave.toJson(),
      );
    } on DioException catch (exception) {
      final statusCode = exception.response?.statusCode;
      if (statusCode == 401) {
        throw InvalidCredentialsException();
      }
      if (statusCode == 422) {
        throw InvalidValidationException();
      }
    }
  }

  Future<void> deleteOrder(int orderId) async {
    try {
      await _dio.delete('/orders/$orderId');
    } on DioException catch (exception) {
      final statusCode = exception.response?.statusCode;
      if (statusCode == 401) {
        throw InvalidCredentialsException();
      }
      if (statusCode == 404) {
        throw DataNotFoundException();
      }
      if (statusCode == 403) {
        throw AccessDeniedException();
      }
    }
  }

  Future<void> updateOrder(
    int orderId,
    String clientFullName,
    String clientPhoneNumber,
    String address,
    DateTime deliveryBy,
    double latitude,
    double longitude,
    int bottleQuantity,
  ) async {
    final orderSave = OrderSaveRequest(
      clientFullName: clientFullName,
      clientPhoneNumber: clientPhoneNumber,
      deliveryBy: deliveryBy,
      address: address,
      latitude: latitude,
      bottleQuantity: bottleQuantity,
      longitude: longitude,
    );
    try {
      await _dio.patch(
        '/orders/$orderId',
        data: orderSave.toJson(),
      );
    } on DioException catch (exception) {
      final statusCode = exception.response?.statusCode;
      if (statusCode == 401) {
        throw InvalidCredentialsException();
      }
      if (statusCode == 422) {
        throw InvalidValidationException();
      }
      if (statusCode == 404) {
        throw DataNotFoundException();
      }
      if (statusCode == 403) {
        throw AccessDeniedException();
      }
    }
  }

  Future<List<OrderInfoModel>> getTodayOrders() async {
    try {
      final response = await _dio.get('/orders/today');
      final jsonList = response.data as List;
      return jsonList
          .map(
            (element) =>
                OrderInfoModel.fromJson(element as Map<String, dynamic>),
          )
          .toList();
    } on DioException catch (exception) {
      final statusCode = exception.response?.statusCode;
      if (statusCode == 401) {
        throw InvalidCredentialsException();
      }
      if (statusCode == 404) {
        throw DataNotFoundException();
      }
      rethrow;
    }
  }

  Future<List<OrderInfoModel>> getRouteOrders(int routeId) async {
    try {
      final response = await _dio.get(
        '/orders',
        queryParameters: {'route_id': routeId},
      );
      final jsonList = response.data as List;
      return jsonList
          .map(
            (element) =>
                OrderInfoModel.fromJson(element as Map<String, dynamic>),
          )
          .toList();
    } on DioException catch (exception) {
      final statusCode = exception.response?.statusCode;
      if (statusCode == 401) {
        throw InvalidCredentialsException();
      }
      if (statusCode == 404) {
        throw DataNotFoundException();
      }
      rethrow;
    }
  }

  Future<void> proofDeliveryOfOrder(
    String orderId,
    int entiesCollected,
    List<String> orderPhotos,
    double latitude,
    double longitude,
    String deliveryResult,
  ) async {
    final orderDeliveryProof = OrderDeliveryProofRequest(
      latitude: latitude,
      longitude: longitude,
      entiesCollected: entiesCollected,
      orderPhotos: orderPhotos,
      deliveryResult: deliveryResult,
    );
    try {
      await _dio.patch(
        '/orders/$orderId/proof-delivery',
        data: orderDeliveryProof.toJson(),
      );
    } on DioException catch (exception) {
      final statusCode = exception.response?.statusCode;
      if (statusCode == 401) {
        throw InvalidCredentialsException();
      }
      if (statusCode == 422) {
        throw InvalidValidationException();
      }
      if (statusCode == 404) {
        throw DataNotFoundException();
      }
      if (statusCode == 403) {
        throw AccessDeniedException();
      }
    }
  }
}
