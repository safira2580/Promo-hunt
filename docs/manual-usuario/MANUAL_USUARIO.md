# PromoHunt – Manual de usuario

**Proyecto:** Promo-hunt · SENA CGMLTI, ficha 228118  
**Integrantes:** Juan Felipe Maradey Navarro · Óscar Fabián Avellaneda Sandoval · Juan Sebastián Aguilar García · Ángel Sebastián Sánchez Calderón  
**Versión y fecha:** 1.0 · 11/12/2026

## 1. Alcance
PromoHunt reúne ofertas y descuentos de videojuegos de varias tiendas para comparar precios. Este manual explica cómo usarlo (visitantes y usuarios registrados) y cómo gestionar el contenido (administradores).

## 2. Requisitos de conocimiento
Manejo básico de un navegador y del correo electrónico. Para administradores, conocer los datos de un videojuego (nombre, categoría, plataforma, precios).

## 3. Requerimientos del equipo cliente

| Elemento | Requisito |
|---|---|
| Dispositivo | Computador, tablet o celular |
| Navegador | Versión reciente de Chrome, Edge, Firefox o Safari |
| Conexión | Internet estable |
| Correo | Necesario para recuperar la contraseña |

## 4. Política de seguridad
- Use una contraseña que no repita en otros sitios.
- Cierre sesión al terminar, sobre todo en equipos compartidos.
- Nadie del equipo le pedirá su contraseña. Los enlaces de recuperación son personales y temporales.
- La administración solo está disponible para cuentas con rol de administrador.

## 5. Ingreso al sistema
1. Abra https://promo-hunt-production.up.railway.app.
2. **Registro:** pantalla «Registro»; escriba nombre, correo y contraseña.
3. **Inicio de sesión:** pantalla «Login»; escriba correo y contraseña.
4. **Olvidé mi contraseña:** en el login, «¿Olvidaste tu contraseña?». Escriba su correo; recibirá un mensaje con un enlace. Ábralo, escriba la nueva contraseña y confírmela.

## 6. Mapa de navegación

| Pantalla | Qué hace | Acceso |
|---|---|---|
| Inicio | Banner, categorías, ofertas y blogs | Todos |
| Detalle de juego | Descuentos por plataforma, mejor precio y reseñas | Todos |
| Registro / Login | Crear cuenta o ingresar | Visitante |
| Recuperar / Restablecer contraseña | Recuperar el acceso | Visitante |
| Perfil | Ver y editar sus datos | Usuario registrado |
| Favoritos | Juegos guardados | Usuario registrado |
| Reseñas | Opiniones sobre los juegos | Todos las ven; solo un usuario registrado puede escribir |
| Reembolsos | Solicitar y consultar reembolsos | Usuario registrado |
| Tarjetas de regalo | Solicitar una tarjeta: se abre su programa de correo con el pedido a promohunt@gmail.com | Usuario registrado (sin sesión lo lleva a iniciar sesión) |
| Administración | Gestión de contenido | Administrador |

## 7. Descripción de las funciones
- **Consultar ofertas:** el inicio muestra los descuentos activos de mayor a menor porcentaje.
- **Buscar y filtrar:** use el buscador del encabezado o elija una categoría.
- **Detalle de un juego:** haga clic en un juego para ver sus descuentos por plataforma, el mejor precio y las reseñas.
- **Favoritos:** con la sesión iniciada, marque un juego como favorito y consúltelo después en «Favoritos». Puede quitarlo cuando quiera.
- **Reseñas:** escriba su opinión y calificación sobre un juego.
- **Reembolsos:** complete el formulario para solicitar un reembolso y revise el estado en la misma pantalla.
- **Perfil:** cambie su nombre, correo o contraseña.
- **Administración (solo administradores):** cree, edite y elimine juegos, descuentos, desarrolladores, géneros, categorías y reseñas, y gestione el catálogo. Antes de eliminar, confirme que el registro no esté en uso por otros datos (por ejemplo, una categoría con juegos).

## 8. Mesa de ayuda

| Nivel | Atiende | Para qué | Tiempo sugerido |
|---|---|---|---|
| 1 | Mesa de ayuda | Dudas de uso, restablecer acceso, errores de captura | 1 día hábil |
| 2 | Soporte técnico | Fallas del sistema, datos incorrectos | 2 días hábiles |
| 3 | Desarrollo | Errores de código, base de datos, despliegue | 5 días hábiles |

Contacto: promohunt@gmail.com o +57 319 689 6747 (también están en el pie de página del sitio). Indique su nombre, correo, qué intentaba hacer y adjunte una captura del mensaje.

## 9. Mensajes de error
Los textos entre comillas son los que muestra el sistema.

| Situación | Causa probable | Qué hacer |
|---|---|---|
| «Correo o contraseña incorrectos» (401) | Correo o contraseña mal escritos | Revisarlos o usar «¿Olvidaste tu contraseña?» |
| «El correo ya está registrado» (400/409) | Ya existe una cuenta con ese correo | Iniciar sesión o recuperar la contraseña |
| Sin sesión / sesión vencida (401) | No inició sesión o el acceso expiró | Iniciar sesión de nuevo |
| «No tienes permisos de administrador» (403) | Su cuenta no es de administrador | Solicitar el rol a un administrador |
| Datos inválidos (400/422) | Campos vacíos o con formato incorrecto | Revisar el formulario |
| «Juego no encontrado» (404) | El juego o registro no existe | Volver al inicio |
| «Falta el token de recuperación en el enlace» | El enlace del correo está incompleto o vencido | Pedir un enlace nuevo |
| «Ese correo no existe» | Pidió recuperar la contraseña con un correo que no tiene cuenta | Revisar el correo o registrarse |
| «El enlace ha expirado» / «Enlace inválido» | El enlace para restablecer la contraseña venció o ya se usó | Pedir un enlace nuevo en «¿Olvidaste tu contraseña?» |
| «La nueva contraseña debe tener al menos 6 caracteres» | Contraseña nueva muy corta | Escribir una de 6 caracteres o más |
| «Las contraseñas nuevas no coinciden» | Las dos casillas de la contraseña nueva son distintas | Escribir la misma contraseña en ambas |
| «La calificación debe ser de 1 a 5» | La reseña no tiene estrellas válidas | Elegir de 1 a 5 estrellas |
| «Cuenta desactivada» | Un administrador desactivó la cuenta | Escribir a la mesa de ayuda |
| «Base de datos no disponible» | Falla temporal del servidor | Intentar de nuevo en unos minutos; si sigue, avisar a la mesa de ayuda |

<!-- ANEXO_CAPTURAS -->

## Anexo: capturas del sistema

### 01-inicio

![01-inicio](img/01-inicio.png)

Página de inicio: buscador, banner «Mejores juegos a mejores precios» y accesos a reseñas, reembolsos, tarjeta de regalo y servicio al cliente.

### 02-catalogo-ofertas

![02-catalogo-ofertas](img/02-catalogo-ofertas.png)

Catálogo «Mejores opciones en descuento»: cada tarjeta muestra el juego, el porcentaje de descuento, el precio con oferta y el precio anterior; las pestañas filtran por destacados, más recientes y más vendidos.

### 03-busqueda

![03-busqueda](img/03-busqueda.png)

Búsqueda: al escribir en el buscador aparecen sugerencias de juegos que coinciden con el texto.

### 04-detalle-juego

![04-detalle-juego](img/04-detalle-juego.png)

Detalle de un juego: portada, fecha de lanzamiento y la oferta de cada tienda con su precio y el botón «Ver oferta», que abre la tienda.

### 05-login

![05-login](img/05-login.png)

Inicio de sesión con correo y contraseña, opción «Recuérdame» y enlaces para recuperar la contraseña y registrarse.

### 06-login-error

![06-login-error](img/06-login-error.png)

Inicio de sesión fallido: con datos incorrectos aparece el mensaje «Correo o contraseña incorrectos».

### 07-registro

![07-registro](img/07-registro.png)

Registro: formulario «Crear cuenta» con nombre, correo y contraseña.

### 08-registro-exitoso

![08-registro-exitoso](img/08-registro-exitoso.png)

Registro exitoso: el formulario confirma «Cuenta creada correctamente».

### 09-perfil

![09-perfil](img/09-perfil.png)

Perfil del usuario: datos de la cuenta (nombre, correo, fecha de registro y rol), botón «Editar perfil», plataformas vinculadas y «Cerrar sesión».

### 10-admin-inicio

![10-admin-inicio](img/10-admin-inicio.png)

Panel de administración: menú lateral y accesos a juegos, descuentos, desarrolladores, géneros, categorías y reseñas.

### 11-admin-juegos

![11-admin-juegos](img/11-admin-juegos.png)

Administración de juegos: tabla con fecha, categoría, género, desarrollador, edad, modo y estado, con acciones para ver, editar y eliminar, y el botón «Agregar juego».

### 12-admin-descuentos

![12-admin-descuentos](img/12-admin-descuentos.png)

Administración de descuentos: precio original, precio con descuento, porcentaje, ahorro, fechas y estado de cada oferta por plataforma.

### 12b-admin-descuento-automatico

![12b-admin-descuento-automatico](img/12b-admin-descuento-automatico.png)

Agregar descuento: al escribir el precio original y el precio con descuento, el sistema calcula el porcentaje y el ahorro.

### 13-admin-desarrolladores

![13-admin-desarrolladores](img/13-admin-desarrolladores.png)

Administración de desarrolladores: país, ciudad, fecha de fundación, sitio web, logo y descripción.

### 14-admin-generos

![14-admin-generos](img/14-admin-generos.png)

Administración de géneros: nombre, descripción y fecha de creación, con acciones para ver, editar y eliminar.

### 15-admin-categorias

![15-admin-categorias](img/15-admin-categorias.png)

Administración de categorías: nombre, descripción y fecha de creación de cada categoría.

### 16-admin-resenas

![16-admin-resenas](img/16-admin-resenas.png)

Administración de reseñas: usuario, juego, título, calificación en estrellas y fecha de cada reseña.

### 17-inicio-movil

![17-inicio-movil](img/17-inicio-movil.png)

Inicio en el celular: el menú se recoge en un botón y la barra inferior da acceso a inicio, categorías, ofertas y perfil.


---

Tablas de este documento en Excel: [MANUAL_USUARIO-tablas.xlsx](MANUAL_USUARIO-tablas.xlsx)
