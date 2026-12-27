import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:smart_courier_assistant_app/exceptions/access_denied_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/data_not_found_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/geolocation_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/invalid_credentials_exception.dart';
import 'package:smart_courier_assistant_app/exceptions/optimization_route_exception.dart';
import 'package:smart_courier_assistant_app/domain/repository/geolocation_repository.dart';
import 'package:smart_courier_assistant_app/domain/repository/order_repository.dart';
import 'package:smart_courier_assistant_app/domain/repository/route_repository.dart';
import 'package:smart_courier_assistant_app/domain/repository/user_repository.dart';
import 'package:smart_courier_assistant_app/feature/home/bloc/home_event.dart';
import 'package:smart_courier_assistant_app/feature/home/bloc/home_state.dart';
import 'package:smart_courier_assistant_app/utils/analytics_service.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final OrderRepository _orderRepository;
  final UserRepository _userRepository;
  final GeolocationRepository _geolocationRepository;
  final RouteRepository _routeRepository;

  HomeBloc(
    this._orderRepository,
    this._userRepository,
    this._geolocationRepository,
    this._routeRepository,
  ) : super(HomeState.initial()) {
    on<HomeOrdersSubscripted>(_subscribeOnOrders);
    on<HomeOrdersFetched>(_fetchOrders);
    on<HomeCallDialerOpened>(_openCallDialer);
    on<HomeMessengerOpened>(_openUserMessanger);
    on<HomeLocationFetched>(_getUserLocation);
    on<HomeRouteOptimized>(_optimizeOrdersRoute);
  }

  Future<void> _fetchOrders(
    HomeOrdersFetched event,
    Emitter<HomeState> emit,
  ) async {
    try {
      await _orderRepository.loadTodayOrders();
      final routeRecommendation = await _routeRepository
          .getCurrentRouteRecommendation();
      emit(state.copyWith(routeRecommendation: routeRecommendation));
    } on InvalidCredentialsException {
      emit(
        state.copyWith(
          orderStatus: HomeStatus.failure,
          errorType: OrderErrorType.invalidCredentials,
        ),
      );
      return;
    } on DataNotFoundException {
      emit(
        state.copyWith(
          orderStatus: HomeStatus.failure,
          errorType: OrderErrorType.dataNotFound,
        ),
      );
      return;
    }
  }

  Future<void> _subscribeOnOrders(
    HomeOrdersSubscripted event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(orderStatus: HomeStatus.loading));
    await emit.onEach(
      _orderRepository.getAllCourierActiveOrders(),
      onData: (activeOrders) {
        emit(
          state.copyWith(
            orderStatus: HomeStatus.success,
            orders: activeOrders,
          ),
        );
      },
      onError: (error, stackTrace) {
        if (error is InvalidCredentialsException) {
          emit(
            state.copyWith(
              orderStatus: HomeStatus.failure,
              errorType: OrderErrorType.invalidCredentials,
            ),
          );
          return;
        }
        if (error is DataNotFoundException) {
          emit(
            state.copyWith(
              orderStatus: HomeStatus.failure,
              errorType: OrderErrorType.dataNotFound,
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            orderStatus: HomeStatus.failure,
            errorType: OrderErrorType.unknown,
          ),
        );
      },
    );
  }

  Future<void> _openCallDialer(
    HomeCallDialerOpened event,
    Emitter<HomeState> emit,
  ) async {
    try {
      await _userRepository.callUserDialer(event.clientPhoneNumber);
    } catch (_) {
      emit(
        state.copyWith(
          userActionError: UserActionError.callUnavailable,
        ),
      );
    }
  }

  Future<void> _openUserMessanger(
    HomeMessengerOpened event,
    Emitter<HomeState> emit,
  ) async {
    try {
      await _userRepository.messageUser(event.clientPhoneNumber);
    } catch (_) {
      emit(
        state.copyWith(
          userActionError: UserActionError.messageUnavailable,
        ),
      );
    }
  }

  Future<void> _getUserLocation(
    HomeLocationFetched event,
    Emitter<HomeState> emit,
  ) async {
    try {
      final location = await _geolocationRepository.getCurrentLocation();
      emit(
        state.copyWith(
          latitude: location.latitude,
          longitude: location.longitude,
        ),
      );
    } on PermissionDeniedException {
      await AnalyticsService.trackEvent(
        'permission_denied',
        properties: {
          'type': 'location',
          'reason': UserActionError.locationPermissionDenied.name,
        },
      );
      emit(
        state.copyWith(
          userActionError: UserActionError.locationPermissionDenied,
        ),
      );
    } on GeolocationException {
      await AnalyticsService.trackEvent(
        'permission_denied',
        properties: {
          'type': 'location',
          'reason': UserActionError.locationServiceDisabled.name,
        },
      );
      emit(
        state.copyWith(
          userActionError: UserActionError.locationServiceDisabled,
        ),
      );
    }
  }

  Future<void> _optimizeOrdersRoute(
    HomeRouteOptimized event,
    Emitter<HomeState> emit,
  ) async {
    emit(
      state.copyWith(routeOptimizationStatus: HomeStatus.loading),
    );
    try {
      final updatedOrders = await _orderRepository.optimizeOrdersRoute(
        state.orders,
        state.latitude,
        state.longitude,
      );
      final recommendation = await _routeRepository.getRouteRecommendationByAI(
        updatedOrders,
      );
      final routePoints = await _routeRepository.buildRoutePolyline(
        updatedOrders,
        state.latitude,
        state.longitude,
      );
      await AnalyticsService.trackEvent(
        'route_optimized',
        properties: {
          'stops_count': updatedOrders.length,
          'has_ai_recommendation': recommendation.isNotEmpty,
        },
      );
      emit(
        state.copyWith(
          routePoints: routePoints,
          routeRecommendation: recommendation,
          routeOptimizationStatus: HomeStatus.success,
        ),
      );
    } on OptimizationRouteException {
      await AnalyticsService.trackEvent(
        'route_optimization_failed',
        properties: {
          'reason': OptimizationErrorType.failedCalculateOptimalRoute.name,
          'stops_count': state.orders.length,
        },
      );
      emit(
        state.copyWith(
          optimizationErrorType:
              OptimizationErrorType.failedCalculateOptimalRoute,
          routeOptimizationStatus: HomeStatus.failure,
        ),
      );
    } on InvalidCredentialsException {
      await AnalyticsService.trackEvent(
        'route_optimization_failed',
        properties: {
          'reason': OptimizationErrorType.invalidCredentials.name,
          'stops_count': state.orders.length,
        },
      );
      emit(
        state.copyWith(
          optimizationErrorType: OptimizationErrorType.invalidCredentials,
          routeOptimizationStatus: HomeStatus.failure,
        ),
      );
    } on AccessDeniedException {
      await AnalyticsService.trackEvent(
        'route_optimization_failed',
        properties: {
          'reason': OptimizationErrorType.accessDenied.name,
          'stops_count': state.orders.length,
        },
      );
      emit(
        state.copyWith(
          optimizationErrorType: OptimizationErrorType.accessDenied,
          routeOptimizationStatus: HomeStatus.failure,
        ),
      );
    }
  }
}
