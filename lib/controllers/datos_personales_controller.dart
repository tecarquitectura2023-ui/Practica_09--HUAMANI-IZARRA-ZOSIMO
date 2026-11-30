import 'package:shared_preferences/shared_preferences.dart';

// Controlador encargado de administrar los datos personales.
class DatosPersonalesController {

  // Método para guardar nombre, edad y carrera.
  Future<void> guardarDatos({
    required String nombre,
    required int edad,
    required String carrera,
  }) async {

    // Obtiene acceso al almacenamiento local.
    final prefs = await SharedPreferences.getInstance();

    // Guarda cada dato utilizando una clave.
    await prefs.setString('nombre', nombre);
    await prefs.setInt('edad', edad);
    await prefs.setString('carrera', carrera);
  }

  // Método para recuperar los datos guardados.
  Future<Map<String, dynamic>> obtenerDatos() async {

    final prefs = await SharedPreferences.getInstance();

    // Devuelve los datos almacenados.
    return {
      'nombre': prefs.getString('nombre') ?? '',
      'edad': prefs.getInt('edad') ?? 0,
      'carrera': prefs.getString('carrera') ?? '',
    };
  }

  // Método para eliminar los datos personales.
  Future<void> eliminarDatos() async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('nombre');
    await prefs.remove('edad');
    await prefs.remove('carrera');
  }

  // Método para guardar la preferencia del modo oscuro.
  Future<void> guardarModoOscuro(bool oscuro) async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('modoOscuro', oscuro);
  }

  // Método para recuperar la preferencia del modo oscuro.
  Future<bool> obtenerModoOscuro() async {

    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool('modoOscuro') ?? false;
  }
}
