class Empleado {
  String nombre;
  int edad;
  int antiguedadAnos;

  Empleado({
    required this.nombre,
    required this.edad,
    required this.antiguedadAnos,
  });
}

class ResultadoSueldo {
  double sueldoBase;
  double sueldoPorEdad;
  double sueldoPorAntiguedad;
  double sueldoTotal;

  ResultadoSueldo({
    required this.sueldoBase,
    required this.sueldoPorEdad,
    required this.sueldoPorAntiguedad,
    required this.sueldoTotal,
  });
}
