// cSpell:disable
void main() {
  ...
}
void main() {
  List<Map<String, dynamic>> agenda = [
    {'nombre': 'Juan Pérez', 'telefono': '555-1234'},
    {'nombre': 'María López', 'telefono': '555-5678'},
  ];

  print('--- Agenda Inicial ---');
  printAgenda(agenda);

  Map<String, dynamic> nuevoContacto = {
    'nombre': 'Carlos Mendoza',
    'telefono': '555-9012'
  };
  agenda.add(nuevoContacto);

  print('\n--- Después de AGREGAR a Carlos ---');
  printAgenda(agenda);

  String nombreABuscar = 'María López';
  
  for (var contacto in agenda) {
    if (contacto['nombre'] == nombreABuscar) {
      contacto['telefono'] = '555-1111'; // Modificamos el valor de la clave
      break; 
    }
  }

  print('\n--- Después de EDITAR el teléfono de María ---');
  printAgenda(agenda);

  agenda.removeWhere((contacto) => contacto['nombre'] == 'Juan Pérez');

  print('\n--- Después de ELIMINAR a Juan ---');
  printAgenda(agenda);
}

void printAgenda(List<Map<String, dynamic>> lista) {
  if (lista.isEmpty) {
    print('La agenda está vacía.');
    return;
  }
  for (int i = 0; i < lista.length; i++) {
    print('$i. Nombre: ${lista[i]['nombre']} | Teléfono: ${lista[i]['telefono']}');
  }
}