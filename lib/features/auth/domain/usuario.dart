class Usuario {
  const Usuario({required this.id, required this.correo, this.nombre = ''});

  final String id;
  final String correo;
  final String nombre;
}
