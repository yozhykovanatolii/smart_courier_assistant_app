import 'package:formz/formz.dart';

enum ProofDeliveryErrorType {
  invalidCredentials,
  storagePermissionDeny,
  photoNotSelected,
  dataNotFound,
  invalidValidation,
  accessDenied,
}

class ProofDeliveryState {
  final int emptiesCollected;
  final List<String> orderPhotos;
  final FormzSubmissionStatus formStatus;
  final ProofDeliveryErrorType? deliveryErrorType;

  ProofDeliveryState({
    required this.emptiesCollected,
    required this.orderPhotos,
    required this.formStatus,
    this.deliveryErrorType,
  });

  factory ProofDeliveryState.initial() {
    return ProofDeliveryState(
      emptiesCollected: 2,
      orderPhotos: [],
      formStatus: FormzSubmissionStatus.initial,
    );
  }

  bool get isValid {
    return orderPhotos.isNotEmpty;
  }

  ProofDeliveryState copyWith({
    int? emptiesCollected,
    List<String>? orderPhotos,
    FormzSubmissionStatus? formStatus,
    ProofDeliveryErrorType? deliveryErrorType,
  }) {
    return ProofDeliveryState(
      emptiesCollected: emptiesCollected ?? this.emptiesCollected,
      orderPhotos: orderPhotos ?? this.orderPhotos,
      formStatus: formStatus ?? this.formStatus,
      deliveryErrorType: deliveryErrorType ?? this.deliveryErrorType,
    );
  }
}
