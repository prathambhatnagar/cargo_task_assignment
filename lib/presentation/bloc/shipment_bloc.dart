import 'package:bloc/bloc.dart';
import 'package:shipment_tracking_dashboard/core/usecase/usecase.dart';
import 'package:shipment_tracking_dashboard/domain/usecases/shipment/get_shipment_usecase.dart';
import 'package:shipment_tracking_dashboard/presentation/bloc/shipment_bloc_event.dart';
import 'package:shipment_tracking_dashboard/presentation/bloc/shipment_state.dart';

class ShipmentBloc extends Bloc<ShipmentBlocEvent, ShipmentState> {
  GetShipmentUsecase getShipmentUsecase;
  ShipmentBloc({required this.getShipmentUsecase})
    : super(ShipmentLoadingState()) {
    on<GetShipmentEvent>((event, emit) {
      _onGetShipment(event, emit);
    });
  }

  Future<void> _onGetShipment(
    GetShipmentEvent event,
    Emitter<ShipmentState> emit,
  ) async {
    final result = await getShipmentUsecase.call(param: NoParam());
    result.fold(
      (failure) {
        emit(ShipmentErrorState(message: failure.message));
      },
      (shipments) {
        emit(ShipmentLoadedState(shipments: shipments));
      },
    );
  }
}
