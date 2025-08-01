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
  }

  FutureOr<void> _onRequestStreetPickupEvent(
    RequestStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) async {
    emit(RequestStreetPickupLoading());
    
    // Cancel existing subscription first
    await _requestStreetPickupRequestSubscription?.cancel();
    _requestStreetPickupRequestSubscription = null;
    
    // Set up the subscription before sending the request
    _requestStreetPickupRequestSubscription = streetPickupRepository
        .getRequestStreetPickupResponse()
        .timeout(
          const Duration(seconds: 30),
          onTimeout: () {
            emit(const RequestStreetPickupError('Request timeout'));
            throw TimeoutException('Request timeout', const Duration(seconds: 30));
          },
        )
        .listen(
          (StreetPickupResponse streetPickupResponse) {
            add(
              ReceivedRequestStreetPickupEvent(
                streetPickupResponse: streetPickupResponse,
              ),
            );
          },
          onError: (error) {
            if (error is! TimeoutException) {
              emit(RequestStreetPickupError(error.toString()));
            }
          },
        );
    
    // Send the request after setting up the subscription
    streetPickupRepository.sendStreetPickupRequest(
      streetPickupRequest: event.streetPickupRequest,
    );
  }

  FutureOr<void> _onListenForRequestStreetPickupEvent(
    ListenForRequestStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) async {
    // This method is no longer needed as we handle subscription in _onRequestStreetPickupEvent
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

  FutureOr<void> _onStartStreetPickupEvent(
    StartStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) async {
    emit(StartStreetPickupLoading());

    // Cancel existing subscription first
    await _startStreetPickupRequestSubscription?.cancel();
    _startStreetPickupRequestSubscription = null;
    
    // Set up the subscription before sending the request
    _startStreetPickupRequestSubscription = streetPickupRepository
        .getStartStreetPickupResponse()
        .timeout(
          const Duration(seconds: 30),
          onTimeout: () {
            emit(const StartStreetPickupError('Request timeout'));
            throw TimeoutException('Request timeout', const Duration(seconds: 30));
          },
        )
        .listen(
          (StreetPickupResponse streetPickupResponse) {
            add(
              ReceivedStartStreetPickupEvent(
                streetPickupResponse: streetPickupResponse,
              ),
            );
          },
          onError: (error) {
            if (error is! TimeoutException) {
              emit(StartStreetPickupError(error.toString()));
            }
          },
        );
    
    // Send the request after setting up the subscription
    streetPickupRepository.sendStartStreetPickupRequest(
      startStreetPickupRequest: event.startStreetPickupRequest,
    );
  }

  FutureOr<void> _onListenForStartStreetPickup(
    ListenForStartStreetPickup event,
    Emitter<StreetPickupState> emit,
  ) async {
    // This method is no longer needed as we handle subscription in _onStartStreetPickupEvent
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
  ) async {
    emit(EndStreetPickupLoading());

    // Cancel existing subscription first
    await _endStreetPickupResponseSubscription?.cancel();
    _endStreetPickupResponseSubscription = null;
    
    // Set up the subscription before sending the request
    _endStreetPickupResponseSubscription = streetPickupRepository
        .getEndStreetPickupResponse()
        .timeout(
          const Duration(seconds: 30),
          onTimeout: () {
            emit(const EndStreetPickupError('Request timeout'));
            throw TimeoutException('Request timeout', const Duration(seconds: 30));
          },
        )
        .listen(
          (EndStreetPickupResponse endStreetPickupResponse) {
            add(
              ReceiveEndStreetPickupEvent(
                endStreetPickupResponse: endStreetPickupResponse,
              ),
            );
          },
          onError: (error) {
            if (error is! TimeoutException) {
              emit(EndStreetPickupError(error.toString()));
            }
          },
        );
    
    // Send the request after setting up the subscription
    streetPickupRepository.sendEndStreetPickup(
      endStreetPickup: event.endStreetPickupRequest,
    );
  }

  FutureOr<void> _onListenForEndStreetPickupEvent(
    ListenForEndStreetPickupEvent event,
    Emitter<StreetPickupState> emit,
  ) async {
    // This method is no longer needed as we handle subscription in _onEndStreetPickupEvent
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
    return super.close();
  }
}