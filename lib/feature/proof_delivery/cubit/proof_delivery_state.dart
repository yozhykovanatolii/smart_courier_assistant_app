import 'package:formz/formz.dart';

enum ProofDeliveryErrorType {
  invalidCredentials,
  storagePermissionDeny,
  photoNotSelected,
  dataNotFound,
  invalidValidation,
  accessDenied,
  locationPermissionDenied,
  locationServiceDisabled,
}

enum DeliveryResult {
  handed,
  atDoor,
  failed,
}

class ProofDeliveryState {
  final int emptiesCollected;
  final DeliveryResult deliveryResult;
  final List<String> orderPhotos;
  final FormzSubmissionStatus formStatus;
  final ProofDeliveryErrorType? deliveryErrorType;

  ProofDeliveryState({
    required this.emptiesCollected,
    required this.deliveryResult,
    required this.orderPhotos,
    required this.formStatus,
    this.deliveryErrorType,
  });

  factory ProofDeliveryState.initial() {
    return ProofDeliveryState(
      emptiesCollected: 2,
      deliveryResult: DeliveryResult.handed,
      orderPhotos: [],
      formStatus: FormzSubmissionStatus.initial,
    );
  }

  bool get isValid {
    return orderPhotos.isNotEmpty;
  }

  ProofDeliveryState copyWith({
    int? emptiesCollected,
    DeliveryResult? deliveryResult,
    List<String>? orderPhotos,
    FormzSubmissionStatus? formStatus,
    ProofDeliveryErrorType? deliveryErrorType,
  }) {
    return ProofDeliveryState(
      emptiesCollected: emptiesCollected ?? this.emptiesCollected,
      deliveryResult: deliveryResult ?? this.deliveryResult,
      orderPhotos: orderPhotos ?? this.orderPhotos,
      formStatus: formStatus ?? this.formStatus,
      deliveryErrorType: deliveryErrorType ?? this.deliveryErrorType,
    );
  }
}
