// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(Object bottleQuantity) =>
      "Bottles for delivery: ${bottleQuantity}";

  static String m1(Object clientFullName) => "Client: ${clientFullName}";

  static String m2(Object clientPhoneNumber) => "Phone: ${clientPhoneNumber}";

  static String m3(Object confirmedAt) => "Confirmation time: ${confirmedAt}";

  static String m4(
    Object deliverByHour,
    Object deliverByMinute,
    Object plannedEtaHour,
    Object plannedEtaMinute,
    Object deliveryRisk,
  ) =>
      "Deliver by ${deliverByHour}:${deliverByMinute} • ETA ${plannedEtaHour}:${plannedEtaMinute} • ${deliveryRisk}";

  static String m5(Object latitude, Object longitude) =>
      "Delivery coordinates: ${latitude}, ${longitude}";

  static String m6(Object orderDeliveryRisk) =>
      "Delivery risk: ${orderDeliveryRisk}";

  static String m7(Object entiesCollected) =>
      "Empty containers collected: ${entiesCollected}";

  static String m8(Object orderAddress) => "Address: ${orderAddress}";

  static String m9(Object orderDeliverBy) => "Deliver by: ${orderDeliverBy}";

  static String m10(Object orderId) => "Order #${orderId}";

  static String m11(Object orderPlannedEta) =>
      "Planned ETA: ${orderPlannedEta}";

  static String m12(Object orderStatus) => "Status: ${orderStatus}";

  static String m13(Object ordersCount, Object delayedOrdersCount) =>
      "📦 ${ordersCount} orders | ⚠️ ${delayedOrdersCount} delayed";

  static String m14(Object deliveryResult) =>
      "Delivery result: ${deliveryResult}";

  static String m15(Object delayedOrdersAmount) =>
      "${delayedOrdersAmount} delayed";

  static String m16(Object routeId) => "Route #${routeId}";

  static String m17(Object ordersAmount) => "${ordersAmount} orders";

  static String m18(Object email) => "We sent a 6-digit code to ${email}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "accessDenied": MessageLookupByLibrary.simpleMessage("Access denied"),
    "accountExistsWithDifferentCredentials":
        MessageLookupByLibrary.simpleMessage(
          "Account exists with different credentials.",
        ),
    "active": MessageLookupByLibrary.simpleMessage("Active"),
    "address": MessageLookupByLibrary.simpleMessage("Address"),
    "addressEmpty": MessageLookupByLibrary.simpleMessage(
      "Address must not be empty.",
    ),
    "addressInvalidFormat": MessageLookupByLibrary.simpleMessage(
      "Please enter the order address correctly.",
    ),
    "areYouGoingToDeleteOrder": MessageLookupByLibrary.simpleMessage(
      "You\'re going to delete an order. Are you sure?",
    ),
    "areYouSureYouWantToLogOut": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to log out?",
    ),
    "atDoor": MessageLookupByLibrary.simpleMessage("At door"),
    "atRisk": MessageLookupByLibrary.simpleMessage("At risk"),
    "bottleQuantityText": MessageLookupByLibrary.simpleMessage(
      "Bottle quantity",
    ),
    "bottlesForDelivery": m0,
    "call": MessageLookupByLibrary.simpleMessage("📞 Call"),
    "callUnavailable": MessageLookupByLibrary.simpleMessage(
      "Call is unavailable. Try again.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "category": MessageLookupByLibrary.simpleMessage("Category"),
    "chat": MessageLookupByLibrary.simpleMessage("💬 Chat"),
    "client": MessageLookupByLibrary.simpleMessage("Client"),
    "clientFullNamePdfText": m1,
    "clientPhoneNumberPdfText": m2,
    "collectedEmpties": MessageLookupByLibrary.simpleMessage(
      "Collected empties",
    ),
    "comment": MessageLookupByLibrary.simpleMessage("Comment"),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "confirmationTime": m3,
    "contactPhone": MessageLookupByLibrary.simpleMessage("Contact Phone"),
    "continueWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "createAnAccountToContinue": MessageLookupByLibrary.simpleMessage(
      "Create an account to continue!",
    ),
    "darkMode": MessageLookupByLibrary.simpleMessage("Dark Mode"),
    "dataNotFound": MessageLookupByLibrary.simpleMessage("Data were not found"),
    "delayed": MessageLookupByLibrary.simpleMessage("Delayed"),
    "deletingOrder": MessageLookupByLibrary.simpleMessage("Deleting order"),
    "deliverByEtaAndRisk": m4,
    "delivered": MessageLookupByLibrary.simpleMessage("Delivered"),
    "deliveryConfirmation": MessageLookupByLibrary.simpleMessage(
      "Delivery confirmation",
    ),
    "deliveryCoordinates": m5,
    "deliveryPhotos": MessageLookupByLibrary.simpleMessage("Delivery photos:"),
    "deliveryResult": MessageLookupByLibrary.simpleMessage("Delivery result"),
    "deliveryRiskPdfText": m6,
    "didntReceiveCode": MessageLookupByLibrary.simpleMessage(
      "Didn\'t receive the code?",
    ),
    "docs": MessageLookupByLibrary.simpleMessage("Documentation"),
    "done": MessageLookupByLibrary.simpleMessage("✅ Done"),
    "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Don\'t have an account?",
    ),
    "editProfile": MessageLookupByLibrary.simpleMessage("Edit profile"),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "emailAlreadyInUse": MessageLookupByLibrary.simpleMessage(
      "An account already exists for that email.",
    ),
    "emailAlreadyVerified": MessageLookupByLibrary.simpleMessage(
      "Email is already verified",
    ),
    "emailEmpty": MessageLookupByLibrary.simpleMessage(
      "The email should not be empty",
    ),
    "emailIncorrectFormat": MessageLookupByLibrary.simpleMessage(
      "The email entered is in an incorrect format.",
    ),
    "emailNotVerified": MessageLookupByLibrary.simpleMessage(
      "Email is not verified",
    ),
    "emailVerifiedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Email verified successfully",
    ),
    "emptyContainersCollected": m7,
    "emptyDeliveryConfirmation": MessageLookupByLibrary.simpleMessage(
      "Delivery confirmation has not yet been added (order is being processed).",
    ),
    "enterComment": MessageLookupByLibrary.simpleMessage("Enter comment..."),
    "enterYourEmailAddress": MessageLookupByLibrary.simpleMessage(
      "Enter your email address and we will send you a link to reset your password",
    ),
    "enterYourEmailAndPasswordToLogIn": MessageLookupByLibrary.simpleMessage(
      "Enter your email and password to log in",
    ),
    "failed": MessageLookupByLibrary.simpleMessage("Failed"),
    "failedCalculateOptimalRoute": MessageLookupByLibrary.simpleMessage(
      "Failed calculate optimal route. Try again.",
    ),
    "food": MessageLookupByLibrary.simpleMessage("Food"),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "fullName": MessageLookupByLibrary.simpleMessage("Full name"),
    "fullNameEmpty": MessageLookupByLibrary.simpleMessage(
      "Full name must not be empty.",
    ),
    "fullNameInvalidFormat": MessageLookupByLibrary.simpleMessage(
      "Full name must not contain special characters.",
    ),
    "handed": MessageLookupByLibrary.simpleMessage("Handed"),
    "invalidCredential": MessageLookupByLibrary.simpleMessage(
      "Invalid credential.",
    ),
    "invalidEmail": MessageLookupByLibrary.simpleMessage(
      "Invalid email, try again.",
    ),
    "invalidOtpCode": MessageLookupByLibrary.simpleMessage(
      "Invalid or expired OTP code",
    ),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "languages": MessageLookupByLibrary.simpleMessage("Languages"),
    "locationNotFound": MessageLookupByLibrary.simpleMessage(
      "Location did not find by address",
    ),
    "locationPermissionDenied": MessageLookupByLibrary.simpleMessage(
      "Location permissions are denied",
    ),
    "locationServiceDisabled": MessageLookupByLibrary.simpleMessage(
      "Location services are disabled.",
    ),
    "logIn": MessageLookupByLibrary.simpleMessage("Log In"),
    "loginErrorUnknown": MessageLookupByLibrary.simpleMessage(
      "An unknown authorization exception occurred.",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Logout"),
    "messageUnavailable": MessageLookupByLibrary.simpleMessage(
      "Message is unavailable. Try again.",
    ),
    "myRoutes": MessageLookupByLibrary.simpleMessage("My routes"),
    "networkRequestFailed": MessageLookupByLibrary.simpleMessage(
      "Network error. Try again.",
    ),
    "noCancelIt": MessageLookupByLibrary.simpleMessage("No, Cancel It."),
    "noKeepIt": MessageLookupByLibrary.simpleMessage("No, Keep It."),
    "onTime": MessageLookupByLibrary.simpleMessage("On time"),
    "optCodeEmpty": MessageLookupByLibrary.simpleMessage(
      "The opt code must not be empty",
    ),
    "optCodeLengthLessSix": MessageLookupByLibrary.simpleMessage(
      "The opt code must be 6 digits",
    ),
    "optimizeRoute": MessageLookupByLibrary.simpleMessage("Optimize route"),
    "or": MessageLookupByLibrary.simpleMessage("Or"),
    "orderAddressPdfText": m8,
    "orderDeliverByPdfText": m9,
    "orderId": m10,
    "orderInformation": MessageLookupByLibrary.simpleMessage(
      "Order Information",
    ),
    "orderPlannedEtaPdfText": m11,
    "orderStatusPdfText": m12,
    "orders": MessageLookupByLibrary.simpleMessage("Orders"),
    "ordersAndDelayedOrdersCount": m13,
    "ordersNotFound": MessageLookupByLibrary.simpleMessage(
      "Orders weren\'t found",
    ),
    "parcel": MessageLookupByLibrary.simpleMessage("Parcel"),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordContainsSpecialCharacter": MessageLookupByLibrary.simpleMessage(
      "The password must contain at least one special character",
    ),
    "passwordContainsUpperLetter": MessageLookupByLibrary.simpleMessage(
      "The password must contain at least one uppercase letter",
    ),
    "passwordEmpty": MessageLookupByLibrary.simpleMessage(
      "The password must not be empty",
    ),
    "passwordLengthLessEight": MessageLookupByLibrary.simpleMessage(
      "The password must be at least 8 characters long",
    ),
    "passwordNotVerified": MessageLookupByLibrary.simpleMessage(
      "Password was not verified",
    ),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone number"),
    "phoneNumberEmpty": MessageLookupByLibrary.simpleMessage(
      "Phone number must not be empty.",
    ),
    "phoneNumberInvalidFormat": MessageLookupByLibrary.simpleMessage(
      "Enter a valid phone number.",
    ),
    "photo": MessageLookupByLibrary.simpleMessage("Photo"),
    "photoWasNotSelected": MessageLookupByLibrary.simpleMessage(
      "Photo was not selected",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "proofOfDelivery": MessageLookupByLibrary.simpleMessage(
      "Proof of delivery",
    ),
    "register": MessageLookupByLibrary.simpleMessage("Register"),
    "registerErrorUnknown": MessageLookupByLibrary.simpleMessage(
      "An unknown register exception occurred.",
    ),
    "registerInvalidEmail": MessageLookupByLibrary.simpleMessage(
      "Email is not valid or badly formatted.",
    ),
    "registerValidationFailed": MessageLookupByLibrary.simpleMessage(
      "Validation failed. Please check your input",
    ),
    "resend": MessageLookupByLibrary.simpleMessage("Resend"),
    "resendingErrorUnknown": MessageLookupByLibrary.simpleMessage(
      "An unknown code resending exception occurred.",
    ),
    "resetEmailLetter": MessageLookupByLibrary.simpleMessage(
      "If an account with this email exists, you will receive a password reset email.",
    ),
    "resetPassword": MessageLookupByLibrary.simpleMessage("Reset password"),
    "resetPasswordErrorUnknown": MessageLookupByLibrary.simpleMessage(
      "An unknown reset password exception occurred.",
    ),
    "resultDelivery": m14,
    "routeDelayedOrdersCount": m15,
    "routeDetail": MessageLookupByLibrary.simpleMessage("Route detail"),
    "routeIdText": m16,
    "routeNotFound": MessageLookupByLibrary.simpleMessage(
      "Route was not found",
    ),
    "routeOptimizationInProgress": MessageLookupByLibrary.simpleMessage(
      "Route optimization in progress. Please wait a few minutes.",
    ),
    "routeOrdersCount": m17,
    "routeWasNotFound": MessageLookupByLibrary.simpleMessage(
      "Route was not found",
    ),
    "routesWereNotFound": MessageLookupByLibrary.simpleMessage(
      "Routes were not found",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "saveOrder": MessageLookupByLibrary.simpleMessage("Save order"),
    "selectLanguage": MessageLookupByLibrary.simpleMessage(
      "Select the language that is most convenient for you to use the application in.",
    ),
    "sentCodeToEmail": m18,
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "signInToYourAccount": MessageLookupByLibrary.simpleMessage(
      "Sign in to your Account",
    ),
    "signUp": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong",
    ),
    "storagePermissionDeny": MessageLookupByLibrary.simpleMessage(
      "Gallery permission was denied",
    ),
    "submit": MessageLookupByLibrary.simpleMessage("Submit"),
    "successAuthorization": MessageLookupByLibrary.simpleMessage(
      "Success authorization.",
    ),
    "successAuthorizationWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Success authorization with Google",
    ),
    "successConfirmingADelivery": MessageLookupByLibrary.simpleMessage(
      "Success confirming a delivery",
    ),
    "successDeletingOrder": MessageLookupByLibrary.simpleMessage(
      "Success deleting order",
    ),
    "successRegistration": MessageLookupByLibrary.simpleMessage(
      "Success registration",
    ),
    "successSavingOrder": MessageLookupByLibrary.simpleMessage(
      "Success saving order",
    ),
    "successUpdatingProfile": MessageLookupByLibrary.simpleMessage(
      "Success updating profile",
    ),
    "tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "Too many requests. Please try again later.",
    ),
    "unknown": MessageLookupByLibrary.simpleMessage("Unknown"),
    "userDisabled": MessageLookupByLibrary.simpleMessage("User are disabled."),
    "userNotFound": MessageLookupByLibrary.simpleMessage("User was not found"),
    "verificationCodeSent": MessageLookupByLibrary.simpleMessage(
      "Verification code has been resent",
    ),
    "verificationErrorUnknown": MessageLookupByLibrary.simpleMessage(
      "An unknown verification exception occurred.",
    ),
    "verifyYourEmail": MessageLookupByLibrary.simpleMessage(
      "Verify your email",
    ),
    "weakPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter a stronger password.",
    ),
    "wrongPassword": MessageLookupByLibrary.simpleMessage(
      "Password is wrong, try again.",
    ),
    "yesConfirmIt": MessageLookupByLibrary.simpleMessage("Yes, Confirm It!"),
    "yesDeleteIt": MessageLookupByLibrary.simpleMessage("Yes, Delete It!"),
    "yesLogout": MessageLookupByLibrary.simpleMessage("Yes, Logout"),
  };
}
