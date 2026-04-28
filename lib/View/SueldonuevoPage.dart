import 'package:flutter/material.dart';
import '../Controller/empleado_controller.dart';
import '../Model/empleado_model.dart';
import '../Widget/Organisms/organisms.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cálculo de Sueldos - Compañía XYZ'),
        centerTitle: true,
        backgroundColor: Colors.blue[700],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            FormularioEmpleado(
              onCalcular: (nombre, edad, antiguedad) {
                _procesarCalcular(nombre, edad, antiguedad);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _procesarCalcular(String nombre, String edad, String antiguedad) {
    Map<String, dynamic> validacion = EmpleadoController.validarDatos(
      nombre,
      edad,
      antiguedad,
    );

    if (!validacion['valido']) {
      _mostrarError(validacion['mensaje']);
      return;
    }
    int edadInt = validacion['edad'];
    int antiguedadInt = validacion['antiguedad'];

    var resultado = EmpleadoController.calcularSueldo(edadInt, antiguedadInt);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultadoPage(
          nombre: nombre,
          resultado: resultado,
          edad: edadInt,
          antiguedad: antiguedadInt,
        ),
      ),
    );
  }

  void _mostrarError(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}

class ResultadoPage extends StatelessWidget {
  final String nombre;
  final ResultadoSueldo resultado;
  final int edad;
  final int antiguedad;

  const ResultadoPage({
    Key? key,
    required this.nombre,
    required this.resultado,
    required this.edad,
    required this.antiguedad,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado del Cálculo'),
        centerTitle: true,
        backgroundColor: Colors.green[700],
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            PanelResultados(
              nombre: nombre,
              sueldoBase: resultado.sueldoBase,
              sueldoTotal: resultado.sueldoTotal,
              edad: edad,
              antiguedadDisplay: antiguedad,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'Calcular otro empleado',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
