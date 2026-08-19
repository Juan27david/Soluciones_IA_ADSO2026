# Manual Técnico

## Arquitectura

Cliente (navegador/Postman) → API FastAPI (puerto 8000, endpoint POST /clasificar)
→ Motor elegido:
   - eco: clasificación por reglas (regex), sin modelo, sin consumo de memoria
   - ollama: modelo qwen2.5:0.5b vía Ollama (puerto 11434)
→ PostgreSQL (contenedor db-ia, puerto 5432): guarda cada inferencia en la tabla `inferencias`
→ Respuesta JSON con tipo y latencia

## Seguridad

- Puertos expuestos: 8000 (API), 5432 (PostgreSQL), 11434 (Ollama) — solo accesibles localmente en este despliegue.
- Roles en la base de datos: `postgres` (administrador, solo usado para crear la tabla y el rol) y `app_ia` (rol de aplicación con privilegios mínimos: solo SELECT e INSERT sobre la tabla `inferencias`, sin permisos de DELETE, UPDATE ni DROP).
- Manejo de secretos: las credenciales (contraseñas de base de datos) se guardan en el archivo `.env`, que está excluido del repositorio mediante `.gitignore`. Se publica un `.env.example` con las claves vacías como plantilla.
- Si se filtrara una contraseña: se cambiaría inmediatamente la contraseña del rol afectado en PostgreSQL (`ALTER ROLE app_ia WITH PASSWORD 'nueva_clave'`), se actualizaría el `.env` y se reiniciaría el servicio.

