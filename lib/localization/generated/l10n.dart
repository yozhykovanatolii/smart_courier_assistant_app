// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `The email should not be empty`
  String get emailEmpty {
    return Intl.message(
      'The email should not be empty',
      name: 'emailEmpty',
      desc: '',
      args: [],
    );
  }

  /// `The email entered is in an incorrect format.`
  String get emailIncorrectFormat {
    return Intl.message(
      'The email entered is in an incorrect format.',
      name: 'emailIncorrectFormat',
      desc: '',
      args: [],
    );
  }

  /// `The password must not be empty`
  String get passwordEmpty {
    return Intl.message(
      'The password must not be empty',
      name: 'passwordEmpty',
      desc: '',
      args: [],
    );
  }

  /// `The password must be at least 8 characters long`
  String get passwordLengthLessEight {
    return Intl.message(
      'The password must be at least 8 characters long',
      name: 'passwordLengthLessEight',
      desc: '',
      args: [],
    );
  }

  /// `The password must contain at least one uppercase letter`
  String get passwordContainsUpperLetter {
    return Intl.message(
      'The password must contain at least one uppercase letter',
      name: 'passwordContainsUpperLetter',
      desc: '',
      args: [],
    );
  }

  /// `The password must contain at least one special character`
  String get passwordContainsSpecialCharacter {
    return Intl.message(
      'The password must contain at least one special character',
      name: 'passwordContainsSpecialCharacter',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email, try again.`
  String get invalidEmail {
    return Intl.message(
      'Invalid email, try again.',
      name: 'invalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `User are disabled.`
  String get userDisabled {
    return Intl.message(
      'User are disabled.',
      name: 'userDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Password is wrong, try again.`
  String get wrongPassword {
    return Intl.message(
      'Password is wrong, try again.',
      name: 'wrongPassword',
      desc: '',
      args: [],
    );
  }

  /// `Invalid credential.`
  String get invalidCredential {
    return Intl.message(
      'Invalid credential.',
      name: 'invalidCredential',
      desc: '',
      args: [],
    );
  }

  /// `An unknown authorization exception occurred.`
  String get loginErrorUnknown {
    return Intl.message(
      'An unknown authorization exception occurred.',
      name: 'loginErrorUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Success authorization.`
  String get successAuthorization {
    return Intl.message(
      'Success authorization.',
      name: 'successAuthorization',
      desc: '',
      args: [],
    );
  }

  /// `Account exists with different credentials.`
  String get accountExistsWithDifferentCredentials {
    return Intl.message(
      'Account exists with different credentials.',
      name: 'accountExistsWithDifferentCredentials',
      desc: '',
      args: [],
    );
  }

  /// `Success authorization with Google`
  String get successAuthorizationWithGoogle {
    return Intl.message(
      'Success authorization with Google',
      name: 'successAuthorizationWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `If an account with this email exists, you will receive a password reset email.`
  String get resetEmailLetter {
    return Intl.message(
      'If an account with this email exists, you will receive a password reset email.',
      name: 'resetEmailLetter',
      desc: '',
      args: [],
    );
  }

  /// `An unknown reset password exception occurred.`
  String get resetPasswordErrorUnknown {
    return Intl.message(
      'An unknown reset password exception occurred.',
      name: 'resetPasswordErrorUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Network error. Try again.`
  String get networkRequestFailed {
    return Intl.message(
      'Network error. Try again.',
      name: 'networkRequestFailed',
      desc: '',
      args: [],
    );
  }

  /// `Too many requests. Please try again later.`
  String get tooManyRequests {
    return Intl.message(
      'Too many requests. Please try again later.',
      name: 'tooManyRequests',
      desc: '',
      args: [],
    );
  }

  /// `Full name must not be empty.`
  String get fullNameEmpty {
    return Intl.message(
      'Full name must not be empty.',
      name: 'fullNameEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Full name must not contain special characters.`
  String get fullNameInvalidFormat {
    return Intl.message(
      'Full name must not contain special characters.',
      name: 'fullNameInvalidFormat',
      desc: '',
      args: [],
    );
  }

  /// `Phone number must not be empty.`
  String get phoneNumberEmpty {
    return Intl.message(
      'Phone number must not be empty.',
      name: 'phoneNumberEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid phone number.`
  String get phoneNumberInvalidFormat {
    return Intl.message(
      'Enter a valid phone number.',
      name: 'phoneNumberInvalidFormat',
      desc: '',
      args: [],
    );
  }

  /// `An account already exists for that email.`
  String get emailAlreadyInUse {
    return Intl.message(
      'An account already exists for that email.',
      name: 'emailAlreadyInUse',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a stronger password.`
  String get weakPassword {
    return Intl.message(
      'Please enter a stronger password.',
      name: 'weakPassword',
      desc: '',
      args: [],
    );
  }

  /// `An unknown register exception occurred.`
  String get registerErrorUnknown {
    return Intl.message(
      'An unknown register exception occurred.',
      name: 'registerErrorUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Email is not valid or badly formatted.`
  String get registerInvalidEmail {
    return Intl.message(
      'Email is not valid or badly formatted.',
      name: 'registerInvalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Success registration`
  String get successRegistration {
    return Intl.message(
      'Success registration',
      name: 'successRegistration',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to your Account`
  String get signInToYourAccount {
    return Intl.message(
      'Sign in to your Account',
      name: 'signInToYourAccount',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Enter your email and password to log in`
  String get enterYourEmailAndPasswordToLogIn {
    return Intl.message(
      'Enter your email and password to log in',
      name: 'enterYourEmailAndPasswordToLogIn',
      desc: '',
      args: [],
    );
  }

  /// `Log In`
  String get logIn {
    return Intl.message('Log In', name: 'logIn', desc: '', args: []);
  }

  /// `Continue with Google`
  String get continueWithGoogle {
    return Intl.message(
      'Continue with Google',
      name: 'continueWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Or`
  String get or {
    return Intl.message('Or', name: 'or', desc: '', args: []);
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signUp {
    return Intl.message('Sign Up', name: 'signUp', desc: '', args: []);
  }

  /// `Don't have an account?`
  String get dontHaveAnAccount {
    return Intl.message(
      'Don\'t have an account?',
      name: 'dontHaveAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email address and we will send you a link to reset your password`
  String get enterYourEmailAddress {
    return Intl.message(
      'Enter your email address and we will send you a link to reset your password',
      name: 'enterYourEmailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Reset password`
  String get resetPassword {
    return Intl.message(
      'Reset password',
      name: 'resetPassword',
      desc: '',
      args: [],
    );
  }

  /// `Create an account to continue!`
  String get createAnAccountToContinue {
    return Intl.message(
      'Create an account to continue!',
      name: 'createAnAccountToContinue',
      desc: '',
      args: [],
    );
  }

  /// `Full name`
  String get fullName {
    return Intl.message('Full name', name: 'fullName', desc: '', args: []);
  }

  /// `Phone number`
  String get phoneNumber {
    return Intl.message(
      'Phone number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get register {
    return Intl.message('Register', name: 'register', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Dark Mode`
  String get darkMode {
    return Intl.message('Dark Mode', name: 'darkMode', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Languages`
  String get languages {
    return Intl.message('Languages', name: 'languages', desc: '', args: []);
  }

  /// `Select the language that is most convenient for you to use the application in.`
  String get selectLanguage {
    return Intl.message(
      'Select the language that is most convenient for you to use the application in.',
      name: 'selectLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Unknown`
  String get unknown {
    return Intl.message('Unknown', name: 'unknown', desc: '', args: []);
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Yes, Logout`
  String get yesLogout {
    return Intl.message('Yes, Logout', name: 'yesLogout', desc: '', args: []);
  }

  /// `Are you sure you want to log out?`
  String get areYouSureYouWantToLogOut {
    return Intl.message(
      'Are you sure you want to log out?',
      name: 'areYouSureYouWantToLogOut',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Edit profile`
  String get editProfile {
    return Intl.message(
      'Edit profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `My routes`
  String get myRoutes {
    return Intl.message('My routes', name: 'myRoutes', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Gallery permission was denied`
  String get storagePermissionDeny {
    return Intl.message(
      'Gallery permission was denied',
      name: 'storagePermissionDeny',
      desc: '',
      args: [],
    );
  }

  /// `Photo was not selected`
  String get photoWasNotSelected {
    return Intl.message(
      'Photo was not selected',
      name: 'photoWasNotSelected',
      desc: '',
      args: [],
    );
  }

  /// `User was not found`
  String get userNotFound {
    return Intl.message(
      'User was not found',
      name: 'userNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Success updating profile`
  String get successUpdatingProfile {
    return Intl.message(
      'Success updating profile',
      name: 'successUpdatingProfile',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Client`
  String get client {
    return Intl.message('Client', name: 'client', desc: '', args: []);
  }

  /// `Contact Phone`
  String get contactPhone {
    return Intl.message(
      'Contact Phone',
      name: 'contactPhone',
      desc: '',
      args: [],
    );
  }

  /// `Category`
  String get category {
    return Intl.message('Category', name: 'category', desc: '', args: []);
  }

  /// `Save order`
  String get saveOrder {
    return Intl.message('Save order', name: 'saveOrder', desc: '', args: []);
  }

  /// `Parcel`
  String get parcel {
    return Intl.message('Parcel', name: 'parcel', desc: '', args: []);
  }

  /// `Food`
  String get food {
    return Intl.message('Food', name: 'food', desc: '', args: []);
  }

  /// `Documentation`
  String get docs {
    return Intl.message('Documentation', name: 'docs', desc: '', args: []);
  }

  /// `Address must not be empty.`
  String get addressEmpty {
    return Intl.message(
      'Address must not be empty.',
      name: 'addressEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the order address correctly.`
  String get addressInvalidFormat {
    return Intl.message(
      'Please enter the order address correctly.',
      name: 'addressInvalidFormat',
      desc: '',
      args: [],
    );
  }

  /// `Success saving order`
  String get successSavingOrder {
    return Intl.message(
      'Success saving order',
      name: 'successSavingOrder',
      desc: '',
      args: [],
    );
  }

  /// `Location did not find by address`
  String get locationNotFound {
    return Intl.message(
      'Location did not find by address',
      name: 'locationNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Orders`
  String get orders {
    return Intl.message('Orders', name: 'orders', desc: '', args: []);
  }

  /// `Optimize route`
  String get optimizeRoute {
    return Intl.message(
      'Optimize route',
      name: 'optimizeRoute',
      desc: '',
      args: [],
    );
  }

  /// `📞 Call`
  String get call {
    return Intl.message('📞 Call', name: 'call', desc: '', args: []);
  }

  /// `💬 Chat`
  String get chat {
    return Intl.message('💬 Chat', name: 'chat', desc: '', args: []);
  }

  /// `✅ Done`
  String get done {
    return Intl.message('✅ Done', name: 'done', desc: '', args: []);
  }

  /// `Something went wrong`
  String get somethingWentWrong {
    return Intl.message(
      'Something went wrong',
      name: 'somethingWentWrong',
      desc: '',
      args: [],
    );
  }

  /// `Orders weren't found`
  String get ordersNotFound {
    return Intl.message(
      'Orders weren\'t found',
      name: 'ordersNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Route was not found`
  String get routeWasNotFound {
    return Intl.message(
      'Route was not found',
      name: 'routeWasNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Route was not found`
  String get routeNotFound {
    return Intl.message(
      'Route was not found',
      name: 'routeNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Location services are disabled.`
  String get locationServiceDisabled {
    return Intl.message(
      'Location services are disabled.',
      name: 'locationServiceDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Location permissions are denied`
  String get locationPermissionDenied {
    return Intl.message(
      'Location permissions are denied',
      name: 'locationPermissionDenied',
      desc: '',
      args: [],
    );
  }

  /// `Message is unavailable. Try again.`
  String get messageUnavailable {
    return Intl.message(
      'Message is unavailable. Try again.',
      name: 'messageUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Call is unavailable. Try again.`
  String get callUnavailable {
    return Intl.message(
      'Call is unavailable. Try again.',
      name: 'callUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Route optimization in progress. Please wait a few minutes.`
  String get routeOptimizationInProgress {
    return Intl.message(
      'Route optimization in progress. Please wait a few minutes.',
      name: 'routeOptimizationInProgress',
      desc: '',
      args: [],
    );
  }

  /// `At risk`
  String get atRisk {
    return Intl.message('At risk', name: 'atRisk', desc: '', args: []);
  }

  /// `On time`
  String get onTime {
    return Intl.message('On time', name: 'onTime', desc: '', args: []);
  }

  /// `Delayed`
  String get delayed {
    return Intl.message('Delayed', name: 'delayed', desc: '', args: []);
  }

  /// `You're going to delete an order. Are you sure?`
  String get areYouGoingToDeleteOrder {
    return Intl.message(
      'You\'re going to delete an order. Are you sure?',
      name: 'areYouGoingToDeleteOrder',
      desc: '',
      args: [],
    );
  }

  /// `Deleting order`
  String get deletingOrder {
    return Intl.message(
      'Deleting order',
      name: 'deletingOrder',
      desc: '',
      args: [],
    );
  }

  /// `No, Keep It.`
  String get noKeepIt {
    return Intl.message('No, Keep It.', name: 'noKeepIt', desc: '', args: []);
  }

  /// `No, Cancel It.`
  String get noCancelIt {
    return Intl.message(
      'No, Cancel It.',
      name: 'noCancelIt',
      desc: '',
      args: [],
    );
  }

  /// `Yes, Delete It!`
  String get yesDeleteIt {
    return Intl.message(
      'Yes, Delete It!',
      name: 'yesDeleteIt',
      desc: '',
      args: [],
    );
  }

  /// `Yes, Confirm It!`
  String get yesConfirmIt {
    return Intl.message(
      'Yes, Confirm It!',
      name: 'yesConfirmIt',
      desc: '',
      args: [],
    );
  }

  /// `Success deleting order`
  String get successDeletingOrder {
    return Intl.message(
      'Success deleting order',
      name: 'successDeletingOrder',
      desc: '',
      args: [],
    );
  }

  /// `Photo`
  String get photo {
    return Intl.message('Photo', name: 'photo', desc: '', args: []);
  }

  /// `Comment`
  String get comment {
    return Intl.message('Comment', name: 'comment', desc: '', args: []);
  }

  /// `Proof of delivery`
  String get proofOfDelivery {
    return Intl.message(
      'Proof of delivery',
      name: 'proofOfDelivery',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Enter comment...`
  String get enterComment {
    return Intl.message(
      'Enter comment...',
      name: 'enterComment',
      desc: '',
      args: [],
    );
  }

  /// `Success confirming a delivery`
  String get successConfirmingADelivery {
    return Intl.message(
      'Success confirming a delivery',
      name: 'successConfirmingADelivery',
      desc: '',
      args: [],
    );
  }

  /// `Routes were not found`
  String get routesWereNotFound {
    return Intl.message(
      'Routes were not found',
      name: 'routesWereNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Route detail`
  String get routeDetail {
    return Intl.message(
      'Route detail',
      name: 'routeDetail',
      desc: '',
      args: [],
    );
  }

  /// `Route #{routeId}`
  String routeIdText(Object routeId) {
    return Intl.message(
      'Route #$routeId',
      name: 'routeIdText',
      desc: '',
      args: [routeId],
    );
  }

  /// `📦 {ordersCount} orders | ⚠️ {delayedOrdersCount} delayed`
  String ordersAndDelayedOrdersCount(
    Object ordersCount,
    Object delayedOrdersCount,
  ) {
    return Intl.message(
      '📦 $ordersCount orders | ⚠️ $delayedOrdersCount delayed',
      name: 'ordersAndDelayedOrdersCount',
      desc: '',
      args: [ordersCount, delayedOrdersCount],
    );
  }

  /// `Order #{orderId}`
  String orderId(Object orderId) {
    return Intl.message(
      'Order #$orderId',
      name: 'orderId',
      desc: '',
      args: [orderId],
    );
  }

  /// `Deliver by {deliverByHour}:{deliverByMinute} • ETA {plannedEtaHour}:{plannedEtaMinute} • {deliveryRisk}`
  String deliverByEtaAndRisk(
    Object deliverByHour,
    Object deliverByMinute,
    Object plannedEtaHour,
    Object plannedEtaMinute,
    Object deliveryRisk,
  ) {
    return Intl.message(
      'Deliver by $deliverByHour:$deliverByMinute • ETA $plannedEtaHour:$plannedEtaMinute • $deliveryRisk',
      name: 'deliverByEtaAndRisk',
      desc: '',
      args: [
        deliverByHour,
        deliverByMinute,
        plannedEtaHour,
        plannedEtaMinute,
        deliveryRisk,
      ],
    );
  }

  /// `Delivery risk: {orderDeliveryRisk}`
  String deliveryRiskPdfText(Object orderDeliveryRisk) {
    return Intl.message(
      'Delivery risk: $orderDeliveryRisk',
      name: 'deliveryRiskPdfText',
      desc: '',
      args: [orderDeliveryRisk],
    );
  }

  /// `Client: {clientFullName}`
  String clientFullNamePdfText(Object clientFullName) {
    return Intl.message(
      'Client: $clientFullName',
      name: 'clientFullNamePdfText',
      desc: '',
      args: [clientFullName],
    );
  }

  /// `Phone: {clientPhoneNumber}`
  String clientPhoneNumberPdfText(Object clientPhoneNumber) {
    return Intl.message(
      'Phone: $clientPhoneNumber',
      name: 'clientPhoneNumberPdfText',
      desc: '',
      args: [clientPhoneNumber],
    );
  }

  /// `Address: {orderAddress}`
  String orderAddressPdfText(Object orderAddress) {
    return Intl.message(
      'Address: $orderAddress',
      name: 'orderAddressPdfText',
      desc: '',
      args: [orderAddress],
    );
  }

  /// `Status: {orderStatus}`
  String orderStatusPdfText(Object orderStatus) {
    return Intl.message(
      'Status: $orderStatus',
      name: 'orderStatusPdfText',
      desc: '',
      args: [orderStatus],
    );
  }

  /// `Deliver by: {orderDeliverBy}`
  String orderDeliverByPdfText(Object orderDeliverBy) {
    return Intl.message(
      'Deliver by: $orderDeliverBy',
      name: 'orderDeliverByPdfText',
      desc: '',
      args: [orderDeliverBy],
    );
  }

  /// `Planned ETA: {orderPlannedEta}`
  String orderPlannedEtaPdfText(Object orderPlannedEta) {
    return Intl.message(
      'Planned ETA: $orderPlannedEta',
      name: 'orderPlannedEtaPdfText',
      desc: '',
      args: [orderPlannedEta],
    );
  }

  /// `{ordersAmount} orders`
  String routeOrdersCount(Object ordersAmount) {
    return Intl.message(
      '$ordersAmount orders',
      name: 'routeOrdersCount',
      desc: '',
      args: [ordersAmount],
    );
  }

  /// `{delayedOrdersAmount} delayed`
  String routeDelayedOrdersCount(Object delayedOrdersAmount) {
    return Intl.message(
      '$delayedOrdersAmount delayed',
      name: 'routeDelayedOrdersCount',
      desc: '',
      args: [delayedOrdersAmount],
    );
  }

  /// `Validation failed. Please check your input`
  String get registerValidationFailed {
    return Intl.message(
      'Validation failed. Please check your input',
      name: 'registerValidationFailed',
      desc: '',
      args: [],
    );
  }

  /// `Access denied`
  String get accessDenied {
    return Intl.message(
      'Access denied',
      name: 'accessDenied',
      desc: '',
      args: [],
    );
  }

  /// `Data were not found`
  String get dataNotFound {
    return Intl.message(
      'Data were not found',
      name: 'dataNotFound',
      desc: '',
      args: [],
    );
  }

  /// `Failed calculate optimal route. Try again.`
  String get failedCalculateOptimalRoute {
    return Intl.message(
      'Failed calculate optimal route. Try again.',
      name: 'failedCalculateOptimalRoute',
      desc: '',
      args: [],
    );
  }

  /// `Password was not verified`
  String get passwordNotVerified {
    return Intl.message(
      'Password was not verified',
      name: 'passwordNotVerified',
      desc: '',
      args: [],
    );
  }

  /// `Email is not verified`
  String get emailNotVerified {
    return Intl.message(
      'Email is not verified',
      name: 'emailNotVerified',
      desc: '',
      args: [],
    );
  }

  /// `Verify your email`
  String get verifyYourEmail {
    return Intl.message(
      'Verify your email',
      name: 'verifyYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Resend`
  String get resend {
    return Intl.message('Resend', name: 'resend', desc: '', args: []);
  }

  /// `Didn't receive the code?`
  String get didntReceiveCode {
    return Intl.message(
      'Didn\'t receive the code?',
      name: 'didntReceiveCode',
      desc: '',
      args: [],
    );
  }

  /// `We sent a 6-digit code to {email}`
  String sentCodeToEmail(Object email) {
    return Intl.message(
      'We sent a 6-digit code to $email',
      name: 'sentCodeToEmail',
      desc: '',
      args: [email],
    );
  }

  /// `The opt code must not be empty`
  String get optCodeEmpty {
    return Intl.message(
      'The opt code must not be empty',
      name: 'optCodeEmpty',
      desc: '',
      args: [],
    );
  }

  /// `The opt code must be 6 digits`
  String get optCodeLengthLessSix {
    return Intl.message(
      'The opt code must be 6 digits',
      name: 'optCodeLengthLessSix',
      desc: '',
      args: [],
    );
  }

  /// `Invalid or expired OTP code`
  String get invalidOtpCode {
    return Intl.message(
      'Invalid or expired OTP code',
      name: 'invalidOtpCode',
      desc: '',
      args: [],
    );
  }

  /// `An unknown verification exception occurred.`
  String get verificationErrorUnknown {
    return Intl.message(
      'An unknown verification exception occurred.',
      name: 'verificationErrorUnknown',
      desc: '',
      args: [],
    );
  }

  /// `An unknown code resending exception occurred.`
  String get resendingErrorUnknown {
    return Intl.message(
      'An unknown code resending exception occurred.',
      name: 'resendingErrorUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Email is already verified`
  String get emailAlreadyVerified {
    return Intl.message(
      'Email is already verified',
      name: 'emailAlreadyVerified',
      desc: '',
      args: [],
    );
  }

  /// `Verification code has been resent`
  String get verificationCodeSent {
    return Intl.message(
      'Verification code has been resent',
      name: 'verificationCodeSent',
      desc: '',
      args: [],
    );
  }

  /// `Email verified successfully`
  String get emailVerifiedSuccessfully {
    return Intl.message(
      'Email verified successfully',
      name: 'emailVerifiedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Bottle quantity`
  String get bottleQuantityText {
    return Intl.message(
      'Bottle quantity',
      name: 'bottleQuantityText',
      desc: '',
      args: [],
    );
  }

  /// `Handed`
  String get handed {
    return Intl.message('Handed', name: 'handed', desc: '', args: []);
  }

  /// `At door`
  String get atDoor {
    return Intl.message('At door', name: 'atDoor', desc: '', args: []);
  }

  /// `Failed`
  String get failed {
    return Intl.message('Failed', name: 'failed', desc: '', args: []);
  }

  /// `Collected empties`
  String get collectedEmpties {
    return Intl.message(
      'Collected empties',
      name: 'collectedEmpties',
      desc: '',
      args: [],
    );
  }

  /// `Delivery result`
  String get deliveryResult {
    return Intl.message(
      'Delivery result',
      name: 'deliveryResult',
      desc: '',
      args: [],
    );
  }

  /// `Order Information`
  String get orderInformation {
    return Intl.message(
      'Order Information',
      name: 'orderInformation',
      desc: '',
      args: [],
    );
  }

  /// `Bottles for delivery: {bottleQuantity}`
  String bottlesForDelivery(Object bottleQuantity) {
    return Intl.message(
      'Bottles for delivery: $bottleQuantity',
      name: 'bottlesForDelivery',
      desc: '',
      args: [bottleQuantity],
    );
  }

  /// `Delivery confirmation`
  String get deliveryConfirmation {
    return Intl.message(
      'Delivery confirmation',
      name: 'deliveryConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Delivery result: {deliveryResult}`
  String resultDelivery(Object deliveryResult) {
    return Intl.message(
      'Delivery result: $deliveryResult',
      name: 'resultDelivery',
      desc: '',
      args: [deliveryResult],
    );
  }

  /// `Empty containers collected: {entiesCollected}`
  String emptyContainersCollected(Object entiesCollected) {
    return Intl.message(
      'Empty containers collected: $entiesCollected',
      name: 'emptyContainersCollected',
      desc: '',
      args: [entiesCollected],
    );
  }

  /// `Confirmation time: {confirmedAt}`
  String confirmationTime(Object confirmedAt) {
    return Intl.message(
      'Confirmation time: $confirmedAt',
      name: 'confirmationTime',
      desc: '',
      args: [confirmedAt],
    );
  }

  /// `Delivery coordinates: {latitude}, {longitude}`
  String deliveryCoordinates(Object latitude, Object longitude) {
    return Intl.message(
      'Delivery coordinates: $latitude, $longitude',
      name: 'deliveryCoordinates',
      desc: '',
      args: [latitude, longitude],
    );
  }

  /// `Delivery photos:`
  String get deliveryPhotos {
    return Intl.message(
      'Delivery photos:',
      name: 'deliveryPhotos',
      desc: '',
      args: [],
    );
  }

  /// `Delivery confirmation has not yet been added (order is being processed).`
  String get emptyDeliveryConfirmation {
    return Intl.message(
      'Delivery confirmation has not yet been added (order is being processed).',
      name: 'emptyDeliveryConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get active {
    return Intl.message('Active', name: 'active', desc: '', args: []);
  }

  /// `Delivered`
  String get delivered {
    return Intl.message('Delivered', name: 'delivered', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'uk'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
