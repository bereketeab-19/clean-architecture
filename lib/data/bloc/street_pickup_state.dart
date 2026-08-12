part of 'street_pickup_bloc.dart';

abstract class StreetPickupState extends Equatable {
  const StreetPickupState();

  @override
  List<Object> get props => [];
}

class StreetPickupInitial extends StreetPickupState {}

// Request Street Pickup States
class RequestStreetPickupLoading extends StreetPickupState {}

class RequestStreetPickupSuccessState extends StreetPickupState {
  final StreetPickupResponse streetPickupRequestResponse;

  const RequestStreetPickupSuccessState({
    required this.streetPickupRequestResponse,
  });

  @override
  List<Object> get props => [streetPickupRequestResponse];
}

class RequestStreetPickupError extends StreetPickupState {
  final String message;

  const RequestStreetPickupError(this.message);

  @override
  List<Object> get props => [message];
}

// Start Street Pickup States
class StartStreetPickupLoading extends StreetPickupState {}

class StartStreetPickupSuccessState extends StreetPickupState {
  final StreetPickupResponse streetPickupStartResponse;

  const StartStreetPickupSuccessState({
    required this.streetPickupStartResponse,
  });

  @override
  List<Object> get props => [streetPickupStartResponse];
}

class StartStreetPickupError extends StreetPickupState {
  final String message;

  const StartStreetPickupError(this.message);

  @override
  List<Object> get props => [message];
}

// End Street Pickup States
class EndStreetPickupLoading extends StreetPickupState {}

class EndStreetPickupSuccessState extends StreetPickupState {
  final EndStreetPickupResponse endStreetPickupResponse;

  const EndStreetPickupSuccessState({
    required this.endStreetPickupResponse,
  });

  @override
  List<Object> get props => [endStreetPickupResponse];
}

class EndStreetPickupError extends StreetPickupState {
  final String message;

  const EndStreetPickupError(this.message);

  @override
  List<Object> get props => [message];
}