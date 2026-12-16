import 'dart:async';
import 'package:flutter/foundation.dart';
import 'features/auth/presentation/sesion_bloc.dart';

class RouterRefresh extends ChangeNotifier {
  RouterRefresh(SesionBloc bloc) {
    _suscripcion = bloc.stream.listen((_) => notifyListeners());
  }
  late final StreamSubscription<SesionEstado> _suscripcion;
  @override
  void dispose() {
    _suscripcion.cancel();
    super.dispose();
  }
}
