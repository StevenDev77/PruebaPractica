import 'package:flutter/material.dart';
import '../Atoms/atoms.dart';
import '../Molecules/molecules.dart';

class FormularioEmpleado extends StatefulWidget {
  final Function(String, String, String) onCalcular;

  const FormularioEmpleado({
    Key? key,
    required this.onCalcular,
  }) : super(key: key);

  @override
  State<FormularioEmpleado> createState() => _FormularioEmpleadoState();
}

class _FormularioEmpleadoState extends State<FormularioEmpleado> {
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();
  final TextEditingController _antiguedadController = TextEditingController();
  String? _errorNombre;
  String? _errorEdad;
  String? _errorAntiguedad;

  @override
  void dispose() {
    _nombreController.dispose();
    _edadController.dispose();
    _antiguedadController.dispose();
    super.dispose();
  }

  void _limpiarErrores() {
    setState(() {
      _errorNombre = null;
      _errorEdad = null;
      _errorAntiguedad = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextoEtiqueta(
              texto: 'Datos del Empleado',
              tamanio: 22,
              peso: FontWeight.bold,
              color: Colors.blue.shade700,
            ),
            const SizedBox(height: 24),
            CampoInputValidado(
              etiqueta: 'Nombre',
              pista: 'Juan Pérez',
              controlador: _nombreController,
              tipoEntrada: TextInputType.text,
              errorMessage: _errorNombre,
              onChanged: (_) => _limpiarErrores(),
            ),
            const SizedBox(height: 16),
            CampoInputValidado(
              etiqueta: 'Edad',
              pista: '30',
              controlador: _edadController,
              tipoEntrada: TextInputType.number,
              errorMessage: _errorEdad,
              onChanged: (_) => _limpiarErrores(),
            ),
            const SizedBox(height: 16),
            CampoInputValidado(
              etiqueta: 'Años de Antigüedad',
              pista: '5',
              controlador: _antiguedadController,
              tipoEntrada: TextInputType.number,
              errorMessage: _errorAntiguedad,
              onChanged: (_) => _limpiarErrores(),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: BotonAccion(
                    etiqueta: 'Calcular',
                    color: Colors.green,
                    onPressed: () {
                      widget.onCalcular(
                        _nombreController.text,
                        _edadController.text,
                        _antiguedadController.text,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: BotonAccion(
                    etiqueta: 'Limpiar',
                    color: Colors.grey,
                    onPressed: () {
                      _nombreController.clear();
                      _edadController.clear();
                      _antiguedadController.clear();
                      _limpiarErrores();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PanelResultados extends StatelessWidget {
  final String nombre;
  final double sueldoBase;
  final double sueldoTotal;
  final int edad;
  final int antiguedadDisplay;

  const PanelResultados({
    Key? key,
    required this.nombre,
    required this.sueldoBase,
    required this.sueldoTotal,
    required this.edad,
    required this.antiguedadDisplay,
  }) : super(key: key);

  String _formatearMoneda(double valor) {
    return '\$${valor.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (Match m) => '.')}';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextoEtiqueta(
              texto: 'Sueldo de: $nombre',
              tamanio: 20,
              peso: FontWeight.normal,
              color: Colors.blue.shade700,
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextoEtiqueta(
                    texto: 'Sueldo Base: ' + _formatearMoneda(sueldoBase),
                    tamanio: 16,
                    peso: FontWeight.normal,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextoEtiqueta(
                    texto: 'Edad: $edad años',
                    tamanio: 16,
                    peso: FontWeight.normal,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextoEtiqueta(
                    texto: 'Años de Experiencia: $antiguedadDisplay',
                    tamanio: 16,
                    peso: FontWeight.normal,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  TextoEtiqueta(
                    texto: 'SUELDO SEMANAL TOTAL',
                    tamanio: 16,
                    peso: FontWeight.normal,
                    color: Colors.black,
                  ),
                  const SizedBox(height: 8),
                  TextoEtiqueta(
                    texto: _formatearMoneda(sueldoTotal),
                    tamanio: 28,
                    peso: FontWeight.normal,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
