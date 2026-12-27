import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:smart_courier_assistant_app/domain/repository/order_repository.dart';
import 'package:smart_courier_assistant_app/exceptions/access_denied_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/data_not_found_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/geolocation_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/invalid_credentials_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/invalid_validation_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/permission_deny_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/photo_not_selected_exception.dart';
import 'package:smart_courier_assistant_app/feature/proof_delivery/cubit/delivery_result_mapper.dart';
import 'package:smart_courier_assistant_app/feature/proof_delivery/cubit/proof_delivery_state.dart';
import 'package:smart_courier_assistant_app/utils/analytics_service.dart';

class ProofDeliveryCubit extends Cubit<ProofDeliveryState> {
  final OrderRepository _orderRepository;

  ProofDeliveryCubit(this._orderRepository)
    : super(ProofDeliveryState.initial());

  Future<void> addOrderPhoto() async {
    try {
      final photoUrl = await _orderRepository.getOrderPhoto();
      final updatedOrderPhotos = List<String>.from(state.orderPhotos)
        ..add(photoUrl);
      emit(state.copyWith(orderPhotos: updatedOrderPhotos));
    } on PermissionDenyException {
      await AnalyticsService.trackEvent(
        'permission_denied',
        properties: {
          'type': 'storage',
          'reason': ProofDeliveryErrorType.storagePermissionDeny.name,
        },
      );
      emit(
        state.copyWith(
          deliveryErrorType: ProofDeliveryErrorType.storagePermissionDeny,
          formStatus: FormzSubmissionStatus.failure,
        ),
      );
    } on PhotoNotSelectedException {
      emit(
        state.copyWith(
          deliveryErrorType: ProofDeliveryErrorType.photoNotSelected,
          formStatus: FormzSubmissionStatus.failure,
        ),
      );
    }
  }

  void changeDeliveryResult(DeliveryResult selectedDeliveryResult) {
    final currentDeliveryResult = state.deliveryResult;
    if (currentDeliveryResult == selectedDeliveryResult) return;
    int newEmptiesCollected = selectedDeliveryResult == DeliveryResult.failed
        ? 0
        : 2;
    emit(
      state.copyWith(
        deliveryResult: selectedDeliveryResult,
        emptiesCollected: newEmptiesCollected,
      ),
    );
  }

  void deleteOrderPhoto(String orderPhotoUrl) {
    final updatedList = List<String>.from(state.orderPhotos)
      ..remove(orderPhotoUrl);
    emit(state.copyWith(orderPhotos: updatedList));
  }

  void increaseEmptiesCollected() {
    final currentEmptiesCollected = state.emptiesCollected;
    emit(state.copyWith(emptiesCollected: currentEmptiesCollected + 1));
  }

  void decreaseEmptiesCollected() {
    final currentEmptiesCollected = state.emptiesCollected;
    if (currentEmptiesCollected <= 0) return;
    emit(state.copyWith(emptiesCollected: currentEmptiesCollected - 1));
  }

  Future<void> confirmDelivery(String orderId) async {
    emit(state.copyWith(formStatus: FormzSubmissionStatus.inProgress));
    try {
      await _orderRepository.createOrderProofOfDelivery(
        orderId,
        state.emptiesCollected,
        state.deliveryResult.deliveryResultText,
        state.orderPhotos,
      );
      await AnalyticsService.trackEvent(
        'delivery_completed',
        properties: {
          'result': state.deliveryResult.name,
          'photos_count': state.orderPhotos.length,
          'empties_collected': state.emptiesCollected,
        },
      );
      emit(state.copyWith(formStatus: FormzSubmissionStatus.success));
    } on PermissionDeniedException {
      emit(
        state.copyWith(
          deliveryErrorType: ProofDeliveryErrorType.locationPermissionDenied,
          formStatus: FormzSubmissionStatus.failure,
        ),
      );
    } on GeolocationException {
      emit(
        state.copyWith(
          deliveryErrorType: ProofDeliveryErrorType.locationServiceDisabled,
          formStatus: FormzSubmissionStatus.failure,
        ),
      );
    } on InvalidCredentialsException {
      emit(
        state.copyWith(
          deliveryErrorType: ProofDeliveryErrorType.invalidCredentials,
          formStatus: FormzSubmissionStatus.failure,
        ),
      );
    } on InvalidValidationException {
      emit(
        state.copyWith(
          deliveryErrorType: ProofDeliveryErrorType.invalidValidation,
          formStatus: FormzSubmissionStatus.failure,
        ),
      );
    } on AccessDeniedException {
      emit(
        state.copyWith(
          deliveryErrorType: ProofDeliveryErrorType.accessDenied,
          formStatus: FormzSubmissionStatus.failure,
        ),
      );
    } on DataNotFoundException {
      emit(
        state.copyWith(
          deliveryErrorType: ProofDeliveryErrorType.dataNotFound,
          formStatus: FormzSubmissionStatus.failure,
        ),
      );
    }
  }
}
