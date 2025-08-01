part of 'street_pickup_bloc.dart';

abstract class StreetPickupEvent extends Equatable {
  const StreetPickupEvent();

  @override
  List<Object> get props => [];
}

// Request Street Pickup Events
class RequestStreetPickupEvent extends StreetPickupEvent {
  final StreetPickupRequest streetPickupRequest;

  const RequestStreetPickupEvent({
    required this.streetPickupRequest,
  });

  @override
  List<Object> get props => [streetPickupRequest];
}

class ListenForRequestStreetPickupEvent extends StreetPickupEvent {}

class ReceivedRequestStreetPickupEvent extends StreetPickupEvent {
  final StreetPickupResponse streetPickupResponse;

  const ReceivedRequestStreetPickupEvent({
    required this.streetPickupResponse,
  });

  @override
  List<Object> get props => [streetPickupResponse];
}

// Start Street Pickup Events
class StartStreetPickupEvent extends StreetPickupEvent {
  final StartStreetPickupRequest startStreetPickupRequest;

  const StartStreetPickupEvent({
    required this.startStreetPickupRequest,
  });

  @override
  List<Object> get props => [startStreetPickupRequest];
}

class ListenForStartStreetPickup extends StreetPickupEvent {}

class ReceivedStartStreetPickupEvent extends StreetPickupEvent {
  final StreetPickupResponse streetPickupResponse;

  const ReceivedStartStreetPickupEvent({
    required this.streetPickupResponse,
  });

  @override
  List<Object> get props => [streetPickupResponse];
}

// End Street Pickup Events
class EndStreetPickupEvent extends StreetPickupEvent {
  final EndStreetPickupRequest endStreetPickupRequest;

  const EndStreetPickupEvent({
    required this.endStreetPickupRequest,
  });

  @override
  List<Object> get props => [endStreetPickupRequest];
}

class ListenForEndStreetPickupEvent extends StreetPickupEvent {}

class ReceiveEndStreetPickupEvent extends StreetPickupEvent {
  final EndStreetPickupResponse endStreetPickupResponse;

  const ReceiveEndStreetPickupEvent({
    required this.endStreetPickupResponse,
  });

  @override
  List<Object> get props => [endStreetPickupResponse];
}