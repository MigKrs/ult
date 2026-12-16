import 'package:flutter_test/flutter_test.dart';
import 'package:salud_digital_epl/core/utils/validadores.dart';

void main() {
  test('valida correos y rechaza correo incompleto', () {
    expect(Validadores.correo('demo@ejemplo.pe'), isNull);
    expect(Validadores.correo('demo@'), isNotNull);
  });

  test('exige una contraseña de ocho caracteres y su confirmación', () {
    expect(Validadores.contrasena('demo1234'), isNull);
    expect(Validadores.contrasena('123'), isNotNull);
    expect(Validadores.confirmacion('clave1234', 'clave1234'), isNull);
    expect(Validadores.confirmacion('otra', 'clave1234'), isNotNull);
  });
}
