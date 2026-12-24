function fn() {
  var config = {
    baseUrl: 'https://serverest.dev',
    generador: Java.type('helpers.GeneradorDatos'),
    schemas: {
      usuario: read('classpath:schemas/usuario.json'),
      registroExitoso: read('classpath:schemas/registro-exitoso.json'),
      mensaje: read('classpath:schemas/mensaje.json')
    }
  };

  karate.configure('connectTimeout', 10000);
  karate.configure('readTimeout', 15000);

  return config;
}
