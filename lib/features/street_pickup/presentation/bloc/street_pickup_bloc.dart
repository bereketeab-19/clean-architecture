import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:yeha_mobile_driver/data/model/street_pickup_model/end_street_pickup_request.dart';
import 'package:yeha_mobile_driver/data/model/street_pickup_model/end_street_pickup_response.dart';
import 'package:yeha_mobile_driver/data/model/street_pickup_model/start_street_pickup_request.dart';
import 'package:yeha_mobile_driver/data/model/street_pickup_model/street_pickup_request.dart';
import 'package:yeha_mobile_driver/data/model/street_pickup_model/street_pickup_response.dart';
import 'package:yeha_mobile_driver/data/repository/websocket_repository/street_pickup_repository.dart';

part 'street_pickup_event.dart';
part 'street_pickup_state.dart';

class StreetPickupBloc extends Bloc<StreetPickupEvent, StreetPickupState> {
  final StreetPickupRepository streetPickupRepository;

  StreamSubscription<StreetPickupResponse>?
      _requestStreetPickupRequestSubscription;
  StreamSubscription<StreetPickupResponse>?
      _startStreetPickupRequestSubscription;
  StreamSubscription<EndStreetPickupResponse>?
      _endStreetPickupResponseSubscription;
  
  // Add timeout timer
  Timer? _requestTimeoutTimer;

  StreetPickupBloc({required this.streetPickupRepository})
      : super(StreetPickupInitial()) {
    on<RequestStreetPickupEvent>(_onRequestStreetPickupEvent);
    on<ListenForRequestStreetPickupEvent>(_onListenForRequestStreetPickupEvent);
    on<ReceivedRequestStreetPickupEvent>(_onReceivedRequestStreetPickupEvent);
    on<StartStreetPickupEvent>(_onStartStreetPickupEvent);
    on<ListenForStartStreetPickup>(_onListenForStartStreetPickup);
    on<ReceivedStartStreetPickupEvent>(_onReceivedStartStreetPickupEvent);
    on<EndStreetPickupEvent>(_onEndStreetPickupEvent);
    on<ListenForEndStreetPickupEvent>(_onListenForEndStreetPickupEvent);
    on<ReceiveEndStreetPickupEvent>(_onReceiveEndStreetPickupEvent);
    on<RequestTimeoutEvent>(_onRequestTimeoutEvent);
  }

  FutureOr<void> _onRequestStreetPickupEvent(
    RequestStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) async {
    emit(RequestStreetPickupLoading());
    
    // Cancel any existing timeout timer
    _requestTimeoutTimer?.cancel();
    
    // Set up timeout timer (30 seconds)
    _requestTimeoutTimer = Timer(const Duration(seconds: 30), () {
      add(RequestTimeoutEvent());
    });
    
    streetPickupRepository.sendStreetPickupRequest(
      streetPickupRequest: event.streetPickupRequest,
    );
    add(ListenForRequestStreetPickupEvent());
  }

  FutureOr<void> _onListenForRequestStreetPickupEvent(
    ListenForRequestStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) async {
    // Cancel existing subscription
    await _requestStreetPickupRequestSubscription?.cancel();
    _requestStreetPickupRequestSubscription = null;
    
    // Create new subscription with error handling
    _requestStreetPickupRequestSubscription = streetPickupRepository
        .getRequestStreetPickupResponse()
        .listen(
          (StreetPickupResponse streetPickupResponse) {
            // Cancel timeout timer on successful response
            _requestTimeoutTimer?.cancel();
            add(
              ReceivedRequestStreetPickupEvent(
                streetPickupResponse: streetPickupResponse,
              ),
            );
          },
          onError: (error) {
            // Cancel timeout timer on error
            _requestTimeoutTimer?.cancel();
            emit(RequestStreetPickupError(error.toString()));
          },
        );
  }

  FutureOr<void> _onReceivedRequestStreetPickupEvent(
    ReceivedRequestStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) {
    emit(
      RequestStreetPickupSuccessState(
        streetPickupRequestResponse: event.streetPickupResponse,
      ),
    );
  }

  FutureOr<void> _onRequestTimeoutEvent(
    RequestTimeoutEvent event,
    Emitter<StreetPickupState> emit,
  ) {
    emit(const RequestStreetPickupError('Request timed out. Please try again.'));
  }

  FutureOr<void> _onStartStreetPickupEvent(
    StartStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) {
    emit(StartStreetPickupLoading());

    streetPickupRepository.sendStartStreetPickupRequest(
      startStreetPickupRequest: event.startStreetPickupRequest,
    );
    add(ListenForStartStreetPickup());
  }

  FutureOr<void> _onListenForStartStreetPickup(
    ListenForStartStreetPickup event,
    Emitter<StreetPickupState> emit,
  ) async {
    await _startStreetPickupRequestSubscription?.cancel();
    _startStreetPickupRequestSubscription = null;
    _startStreetPickupRequestSubscription = streetPickupRepository
        .getStartStreetPickupResponse()
        .listen(
          (StreetPickupResponse streetPickupResponse) {
            add(
              ReceivedStartStreetPickupEvent(
                streetPickupResponse: streetPickupResponse,
              ),
            );
          },
          onError: (error) {
            emit(StartStreetPickupError(error.toString()));
          },
        );
  }

  FutureOr<void> _onReceivedStartStreetPickupEvent(
    ReceivedStartStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) {
    emit(
      StartStreetPickupSuccessState(
        streetPickupStartResponse: event.streetPickupResponse,
      ),
    );
  }

  FutureOr<void> _onEndStreetPickupEvent(
    EndStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) {
    emit(EndStreetPickupLoading());

    streetPickupRepository.sendEndStreetPickup(
      endStreetPickup: event.endStreetPickupRequest,
    );
    add(ListenForEndStreetPickupEvent());
  }

  FutureOr<void> _onListenForEndStreetPickupEvent(
    ListenForEndStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) async {
    await _endStreetPickupResponseSubscription?.cancel();
    _endStreetPickupResponseSubscription = null;
    _endStreetPickupResponseSubscription = streetPickupRepository
        .getEndStreetPickupResponse()
        .listen(
          (EndStreetPickupResponse endStreetPickupResponse) {
            add(
              ReceiveEndStreetPickupEvent(
                endStreetPickupResponse: endStreetPickupResponse,
              ),
            );
          },
          onError: (error) {
            emit(EndStreetPickupError(error.toString()));
          },
        );
  }

  FutureOr<void> _onReceiveEndStreetPickupEvent(
    ReceiveEndStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) {
    emit(
      EndStreetPickupSuccessState(
        endStreetPickupResponse: event.endStreetPickupResponse,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _requestStreetPickupRequestSubscription?.cancel();
    await _startStreetPickupRequestSubscription?.cancel();
    await _endStreetPickupResponseSubscription?.cancel();
    _requestTimeoutTimer?.cancel();
    return super.close();
  }
}