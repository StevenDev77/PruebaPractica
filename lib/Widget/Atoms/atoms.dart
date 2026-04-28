import 'package:flutter/material.dart';

class TextoEtiqueta extends StatelessWidget {
  final String texto;
  final double tamanio;
  final FontWeight peso;
  final Color color;

  const TextoEtiqueta({
    Key? key,
    required this.texto,
    this.tamanio = 16,
    this.peso = FontWeight.normal,
    this.color = Colors.black87,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: TextStyle(
        fontSize: tamanio,
        fontWeight: peso,
        color: color,
      ),
    );
  }
}

class CampoTexto extends StatefulWidget {
  final TextEditingController? controlador;
  final String etiqueta;
  final String pista;
  final TextInputType tipoEntrada;
  final Function(String)? onChanged;

  const CampoTexto({
    Key? key,
    this.controlador,
    required this.etiqueta,
    required this.pista,
    this.tipoEntrada = TextInputType.text,
    this.onChanged,
  }) : super(key: key);

  @override
  State<CampoTexto> createState() => _CampoTextoState();
}

class _CampoTextoState extends State<CampoTexto> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controlador,
      keyboardType: widget.tipoEntrada,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        labelText: widget.etiqueta,
        hintText: widget.pista,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.blue, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}

class BotonAccion extends StatelessWidget {
  final String etiqueta;
  final VoidCallback onPressed;
  final Color color;
  final double ancho;

  const BotonAccion({
    Key? key,
    required this.etiqueta,
    required this.onPressed,
    this.color = Colors.blue,
    this.ancho = double.infinity,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ancho,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: onPressed,
        child: TextoEtiqueta(
          texto: etiqueta,
          tamanio: 18,
          peso: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}

class TarjetaResultado extends StatelessWidget {
  final String titulo;
  final String valor;
  final Color colorFondo;

  const TarjetaResultado({
    Key? key,
    required this.titulo,
    required this.valor,
    this.colorFondo = Colors.blue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorFondo.withOpacity(0.1),
        border: Border.all(color: colorFondo),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextoEtiqueta(
            texto: titulo,
            tamanio: 14,
            color: Colors.grey.shade700,
          ),
          const SizedBox(height: 8),
          TextoEtiqueta(
            texto: valor,
            tamanio: 20,
            peso: FontWeight.bold,
            color: colorFondo,
          ),
        ],
      ),
    );
  }
}
