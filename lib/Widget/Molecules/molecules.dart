import 'package:flutter/material.dart';
import '../Atoms/atoms.dart';

class CampoInputValidado extends StatelessWidget {
  final String etiqueta;
  final String pista;
  final TextEditingController controlador;
  final TextInputType tipoEntrada;
  final String? errorMessage;
  final Function(String)? onChanged;

  const CampoInputValidado({
    Key? key,
    required this.etiqueta,
    required this.pista,
    required this.controlador,
    this.tipoEntrada = TextInputType.text,
    this.errorMessage,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CampoTexto(
          controlador: controlador,
          etiqueta: etiqueta,
          pista: pista,
          tipoEntrada: tipoEntrada,
          onChanged: onChanged,
        ),
        if (errorMessage != null && errorMessage!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: TextoEtiqueta(
              texto: errorMessage!,
              tamanio: 12,
              color: Colors.red,
            ),
          ),
      ],
    );
  }
}

class TarjetaInfo extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String contenido;
  final Color colorIcono;

  const TarjetaInfo({
    Key? key,
    required this.icono,
    required this.titulo,
    required this.contenido,
    this.colorIcono = Colors.blue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icono, size: 32, color: colorIcono),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextoEtiqueta(
                    texto: titulo,
                    tamanio: 14,
                    peso: FontWeight.bold,
                  ),
                  const SizedBox(height: 4),
                  TextoEtiqueta(
                    texto: contenido,
                    tamanio: 16,
                    peso: FontWeight.bold,
                    color: colorIcono,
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

class BotonConIcono extends StatelessWidget {
  final String etiqueta;
  final IconData icono;
  final VoidCallback onPressed;
  final Color color;

  const BotonConIcono({
    Key? key,
    required this.etiqueta,
    required this.icono,
    required this.onPressed,
    this.color = Colors.blue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: Icon(icono),
      label: Text(etiqueta),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: onPressed,
    );
  }
}
