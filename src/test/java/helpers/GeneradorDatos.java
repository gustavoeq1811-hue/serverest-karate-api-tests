package helpers;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;

/** Genera datos de prueba únicos para que los escenarios sean independientes entre sí. */
public final class GeneradorDatos {

    private GeneradorDatos() {
    }

    private static String aleatorio(int largo) {
        return UUID.randomUUID().toString().replace("-", "").substring(0, largo);
    }

    /** Usuario válido con email único. */
    public static Map<String, Object> usuario() {
        String sufijo = aleatorio(12);
        Map<String, Object> usuario = new LinkedHashMap<>();
        usuario.put("nome", "QA Usuario " + sufijo);
        usuario.put("email", "qa." + sufijo + "@example.com");
        usuario.put("password", "Pwd_" + aleatorio(8));
        usuario.put("administrador", "true");
        return usuario;
    }

    /** Usuario válido sobrescribiendo los campos indicados. */
    public static Map<String, Object> usuario(Map<String, Object> cambios) {
        Map<String, Object> usuario = usuario();
        usuario.putAll(cambios);
        return usuario;
    }

    /** ID con formato válido (16 alfanuméricos) que no existe en la base. */
    public static String idInexistente() {
        return aleatorio(16);
    }
}
