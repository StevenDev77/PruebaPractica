import '../Model/empleado_model.dart';

class EmpleadoController {
  
  static ResultadoSueldo calcularSueldo(int edad, int antiguedadAnos) {
    double sueldoBase = 35000;
    double sueldoPorEdad = edad.toDouble();
    int sumAnos = 0;
    for (int i = 1; i <= antiguedadAnos; i++) {
      sumAnos += i;
    }
    double sueldoPorAntiguedad = 100 * sumAnos.toDouble();
    double sueldoTotal = sueldoBase + sueldoPorEdad + sueldoPorAntiguedad;
    
    return ResultadoSueldo(
      sueldoBase: sueldoBase,
      sueldoPorEdad: sueldoPorEdad,
      sueldoPorAntiguedad: sueldoPorAntiguedad,
      sueldoTotal: sueldoTotal,
    );
  }
  
  static Map<String, dynamic> validarDatos(String nombre, String edadStr, String antiguedadStr) {
    if (nombre.isEmpty) {
      return {'valido': false, 'mensaje': 'Por favor ingresa el nombre'};
    }
    if (edadStr.isEmpty) {
      return {'valido': false, 'mensaje': 'Por favor ingresa la edad'};
    }
    int? edad = int.tryParse(edadStr);
    if (edad == null || edad < 18 || edad > 100) {
      return {'valido': false, 'mensaje': 'La edad debe estar entre 18 y 100 años'};
    }
    if (antiguedadStr.isEmpty) {
      return {'valido': false, 'mensaje': 'Por favor ingresa los años de antigüedad'};
    }
    int? antiguedad = int.tryParse(antiguedadStr);
    if (antiguedad == null || antiguedad < 0 || antiguedad > 60) {
      return {'valido': false, 'mensaje': 'La antigüedad debe estar entre 0 y 60 años'};
    }
    int maxAntiguedad = edad - 18;
    if (antiguedad > maxAntiguedad) {
      return {'valido': false, 'mensaje': 'La antigüedad no puede ser mayor a ${maxAntiguedad} años (empezó a trabajar a los 18)'};
    }
    
    return {
      'valido': true,
      'edad': edad,
      'antiguedad': antiguedad,
    };
  }
}
