import 'package:flutter/material.dart';

void main() => runApp(const AppEdad());

class AppEdad extends StatefulWidget {
  const AppEdad({super.key});

  @override
  State<AppEdad> createState() => _AppEdadState();
}

class _AppEdadState extends State<AppEdad> {

  bool _modoOscuro = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bienvenido Daniel Mechan',
      themeMode: _modoOscuro ? ThemeMode.dark : ThemeMode.light,

      //AQUI SE PUEDE CAMBIAR EL COLOR DE LA APLICACIÓN
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
      ),
      // ESTE EL EL MODO OSCURO DE LA APLICACION
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
      ),

      home: PantallaEdad(
        modoOscuro: _modoOscuro,
        cambiarTema: () {
          setState(() {
            _modoOscuro = !_modoOscuro;
          });
        },
      ),
    );
  }
}

class PantallaEdad extends StatefulWidget {
  final bool modoOscuro;
  final VoidCallback cambiarTema;
  const PantallaEdad({
    super.key,
    required this.modoOscuro,
    required this.cambiarTema,
  });
  @override
  State<PantallaEdad> createState() => _PantallaEdadState();
}
class _PantallaEdadState extends State<PantallaEdad> {
  final TextEditingController _controller = TextEditingController();
  int? _edad;
  String? _error;
  void _calcularEdad() {
    final texto = _controller.text.trim();
    final anio = int.tryParse(texto);
    final anioActual = DateTime.now().year;
    setState(() {
      if (anio == null) {
        _error = 'Ingrese un año válido';
        _edad = null;
      } else if (anio < 1900 || anio > anioActual) {
        _error = 'El año debe estar entre 1900 y $anioActual';
        _edad = null;
      } else {
        _error = null;
        _edad = anioActual - anio;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Edad'),
        actions: [
          IconButton(
            onPressed: widget.cambiarTema,
            icon: Icon(
              widget.modoOscuro
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              maxLength: 4,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: 'Año de nacimiento',
                helperText: 'Ingrese un año entre 1900 y actual',
                errorText: _error,
                prefixIcon: const Icon(Icons.cake),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _calcularEdad,
              icon: const Icon(Icons.calculate),
              label: const Text('Calcular Edad'),
            ),
            const SizedBox(height: 30),
            if (_edad != null)
              Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.person,
                        size: 60,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Tu edad es $_edad años',
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}