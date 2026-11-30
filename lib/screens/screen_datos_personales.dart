import 'package:flutter/material.dart';
import '../controllers/datos_personales_controller.dart';

// Pantalla principal para registrar los datos personales.
class ScreenDatosPersonales extends StatefulWidget {
  const ScreenDatosPersonales({super.key});

  @override
  State<ScreenDatosPersonales> createState() =>
      _ScreenDatosPersonalesState();
}

class _ScreenDatosPersonalesState extends State<ScreenDatosPersonales> {

  // Instancia del controlador para administrar los datos.
  final DatosPersonalesController _controller =
      DatosPersonalesController();

  // Controladores para los campos de texto.
  final _nombreController = TextEditingController();
  final _edadController = TextEditingController();

  // Lista de carreras disponibles.
  final List<String> _carreras = [
    'Desarrollo de Sistemas de Información',
    'Enfermería Técnica',
    'Producción Agropecuaria',
    'Construcción Civil',
    'Contabilidad',
  ];

  // Carrera seleccionada inicialmente.
  String? _carreraSeleccionada =
      'Desarrollo de Sistemas de Información';

  // Variable para controlar el modo oscuro.
  bool _modoOscuro = false;

  // Indica si se están recuperando los datos.
  bool _cargando = true;

  @override
  void initState() {
    super.initState();

    // Recupera los datos cuando se abre la pantalla.
    _cargarDatos();
  }

  // Método para recuperar los datos guardados.
  Future<void> _cargarDatos() async {

    final datos = await _controller.obtenerDatos();
    final oscuro = await _controller.obtenerModoOscuro();

    if (!mounted) return;

    setState(() {
      _nombreController.text = datos['nombre'];
      _edadController.text =
          datos['edad'] == 0 ? '' : datos['edad'].toString();

      // Recupera la carrera si existe en la lista.
      if (_carreras.contains(datos['carrera'])) {
        _carreraSeleccionada = datos['carrera'];
      }

      _modoOscuro = oscuro;
      _cargando = false;
    });
  }

  // Método para guardar los datos personales.
  Future<void> _guardarDatos() async {

    final nombre = _nombreController.text.trim();
    final edad = int.tryParse(_edadController.text);

    // Comprueba que los campos estén completos.
    if (nombre.isEmpty || edad == null || edad <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingrese un nombre y una edad válida'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Guarda los datos mediante el controlador.
    await _controller.guardarDatos(
      nombre: nombre,
      edad: edad,
      carrera: _carreraSeleccionada!,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Datos guardados correctamente'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Método para eliminar los datos personales.
  Future<void> _eliminarDatos() async {

    await _controller.eliminarDatos();

    if (!mounted) return;

    setState(() {
      _nombreController.clear();
      _edadController.clear();
      _carreraSeleccionada =
          'Desarrollo de Sistemas de Información';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Datos eliminados correctamente'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  // Método para cambiar y guardar el modo oscuro.
  Future<void> _cambiarModoOscuro(bool valor) async {

    setState(() {
      _modoOscuro = valor;
    });

    await _controller.guardarModoOscuro(valor);
  }

  @override
  void dispose() {

    // Libera los recursos de los controladores.
    _nombreController.dispose();
    _edadController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    // Aplica el tema claro u oscuro.
    return Theme(
      data: _modoOscuro
          ? ThemeData.dark(useMaterial3: true)
          : ThemeData.light(useMaterial3: true),

      child: Scaffold(

        // Barra superior de la aplicación.
        appBar: AppBar(
          title: const Text('Datos personales'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),

        // Contenido principal de la pantalla.
        body: _cargando
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    // Icono principal.
                    const Icon(
                      Icons.person,
                      size: 80,
                      color: Colors.blue,
                    ),

                    const SizedBox(height: 25),

                    // CAMPO NOMBRE.
                    TextField(
                      controller: _nombreController,
                      decoration: const InputDecoration(
                        labelText: 'Nombre del estudiante',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // CAMPO EDAD.
                    TextField(
                      controller: _edadController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Edad del estudiante',
                        prefixIcon: Icon(Icons.calendar_today),
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // SELECCIÓN DE CARRERA.
                    const Text(
                      'Seleccione su carrera profesional',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    DropdownButton<String>(
                      value: _carreraSeleccionada,
                      isExpanded: true,

                      // Opciones disponibles.
                      items: _carreras.map((carrera) {
                        return DropdownMenuItem<String>(
                          value: carrera,
                          child: Text(carrera),
                        );
                      }).toList(),

                      // Actualiza la carrera seleccionada.
                      onChanged: (valor) {
                        setState(() {
                          _carreraSeleccionada = valor;
                        });
                      },
                    ),

                    const SizedBox(height: 25),

                    // BOTÓN GUARDAR.
                    ElevatedButton.icon(
                      onPressed: _guardarDatos,
                      icon: const Icon(Icons.save),
                      label: const Text('GUARDAR DATOS'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(16),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // BOTÓN ELIMINAR.
                    ElevatedButton.icon(
                      onPressed: _eliminarDatos,
                      icon: const Icon(Icons.delete),
                      label: const Text('ELIMINAR DATOS'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(16),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // INTERRUPTOR DEL MODO OSCURO.
                    SwitchListTile(
                      title: const Text('Modo oscuro'),
                      secondary: const Icon(Icons.dark_mode),
                      value: _modoOscuro,
                      onChanged: _cambiarModoOscuro,
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
