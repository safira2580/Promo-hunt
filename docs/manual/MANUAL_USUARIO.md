# PromoHunt – Manual de usuario

> Reemplacen cada **[CAPTURA]** por una imagen real del sistema (carpeta `docs/manual/capturas/`) y completen lo marcado como [COMPLETAR].

## 1. Alcance
Este manual explica cómo consultar y comparar ofertas de videojuegos (visitantes y usuarios registrados) y cómo gestionar el contenido del sistema (administradores).

## 2. Requisitos de conocimiento
Manejo básico de un navegador web y del correo electrónico. Para administradores: conocer los datos de un videojuego (nombre, categoría, plataforma, precios).

## 3. Requerimientos del equipo cliente

| Elemento | Requisito |
|---|---|
| Dispositivo | Computador, tablet o celular |
| Navegador | Versión reciente de Chrome, Edge, Firefox o Safari [verificar] |
| Conexión | Internet estable |
| Otros | Cookies habilitadas (necesarias para iniciar sesión) |

## 4. Política de seguridad
- Use una contraseña que no repita en otros sitios.
- Cierre sesión al terminar, sobre todo en equipos compartidos.
- No comparta su cuenta. La administración solo está disponible para cuentas con rol `admin`.

## 5. Ingreso al sistema
1. Abra [COMPLETAR URL].
2. **Registro:** `/registro`, complete nombre, correo y contraseña. **[CAPTURA]**
3. **Inicio de sesión:** `/login`, escriba correo y contraseña. **[CAPTURA]**
4. Si falla, vea la sección 9.

## 6. Mapa de navegación

| Ruta | Pantalla | Acceso |
|---|---|---|
| `/` | Inicio: banner, categorías, ofertas y blogs | Todos |
| `/login` | Inicio de sesión | Visitante |
| `/registro` | Registro | Visitante |
| `/juego/:id` | Detalle de un juego | Todos |
| `/perfil` | Perfil | Usuario registrado |
| `/admin` | Panel de administración | Administrador |

## 7. Funciones del sistema
- **Consultar ofertas:** el inicio muestra los descuentos activos de mayor a menor porcentaje. **[CAPTURA]**
- **Buscar y filtrar:** escriba el nombre o elija una categoría. **[CAPTURA]**
- **Detalle de un juego:** muestra las ofertas por plataforma y el mejor precio. El botón «Ver oferta» registra su selección (todavía no abre la tienda). **[CAPTURA]**
- **Perfil:** cambie nombre, correo y contraseña; consulte su rol. **[CAPTURA]**
- **Cerrar sesión:** desde el menú.
- **Administración** (solo admin) en `/admin`: crear, editar y eliminar juegos, descuentos, desarrolladores, géneros, categorías y reseñas. **[CAPTURA de lista y formulario de cada módulo]** Antes de eliminar, confirme que el registro no esté en uso por otros datos.

## 8. Mesa de ayuda

| Nivel | Atiende | Para qué | Tiempo sugerido |
|---|---|---|---|
| 1 | Mesa de ayuda | Dudas de uso, restablecer acceso, errores de captura | 1 día hábil |
| 2 | Soporte técnico | Fallas del sistema, datos incorrectos | 2 días hábiles |
| 3 | Desarrollo | Errores de código, base de datos, despliegue | 5 días hábiles |

Contacto: [COMPLETAR correo / teléfono / herramienta]. Indique su nombre, correo, qué intentaba hacer y adjunte una captura del mensaje.

## 9. Mensajes de error
Verifiquen cada texto contra el sistema real antes de entregar.

| Mensaje / situación | Causa probable | Qué hacer |
|---|---|---|
| «No tienes permisos de administrador» (403) | Su cuenta no tiene rol `admin` | Pedir el rol a un administrador |
| Sin sesión (401) | No inició sesión o expiró | Iniciar sesión de nuevo |
| Datos inválidos (400) | Campos vacíos o con formato incorrecto | Revisar el formulario |
| No encontrado (404) | El juego o registro no existe | Volver al inicio |
| No puede iniciar sesión en Safari | Cookies de terceros bloqueadas | Probar otro navegador o permitir cookies |
| [COMPLETAR otros mensajes reales] | | |
