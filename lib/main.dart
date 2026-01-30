import 'package:flutter/material.dart';

void main() {
  runApp(const MiAppContador());
}

class MiAppContador extends StatefulWidget {
  const MiAppContador({super.key});

  @override
  State<MiAppContador> createState() => _MiAppContadorState();
}

class _MiAppContadorState extends State<MiAppContador> {
  // Estado para el tema: false = claro, true = oscuro
  bool _esModoOscuro = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contador Pro',
      // Definimos el tema basado en el estado
      theme: _esModoOscuro ? ThemeData.dark() : ThemeData.light(),
      home: PantallaContador(
        esModoOscuro: _esModoOscuro,
        alCambiarTema: () {
          setState(() {
            _esModoOscuro = !_esModoOscuro;
          });
        },
      ),
    );
  }
}

class PantallaContador extends StatefulWidget {
  final bool esModoOscuro;
  final VoidCallback alCambiarTema;

  const PantallaContador({
    super.key,
    required this.esModoOscuro,
    required this.alCambiarTema,
  });

  @override
  State<PantallaContador> createState() => _PantallaContadorState();
}

class _PantallaContadorState extends State<PantallaContador> {
  int _contador = 0;

  void _incrementar() {
    setState(() => _contador++);
  }

  void _decrementar() {
    setState(() {
      // Validación: No permite que sea menor a 0
      if (_contador > 0) {
        _contador--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Proyecto Flutter'),
        actions: [
          IconButton(
            icon: Icon(widget.esModoOscuro ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.alCambiarTema,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Valor del contador:',
              style: TextStyle(fontSize: 20),
            ),
            Text(
              '$_contador',
              style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: _decrementar,
                  backgroundColor: Colors.red,
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 30),
                FloatingActionButton(
                  onPressed: _incrementar,
                  backgroundColor: Colors.green,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}