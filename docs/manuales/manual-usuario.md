# PromoHunt — Manual de usuario

**Versión 2.0** · Para visitantes, usuarios registrados y administradores. Reemplaza al manual 1.0.
PromoHunt reúne las ofertas y descuentos de videojuegos de varias tiendas para comparar precios y encontrar el mejor descuento. No requiere instalación: se usa desde el navegador.

> Las imágenes están en `docs/manual-usuario/img/` (indicadas como *[Captura NN]*). Las pantallas nuevas están marcadas con 📷 **por capturar**.

## 1. Requisitos
- Navegador reciente (Chrome, Edge, Firefox o Safari) con JavaScript activado.
- Conexión a internet estable; computador, tableta o teléfono con 4 GB de RAM.
- Conocimientos básicos: usar un navegador, llenar formularios y manejar contraseñas con cuidado.

| Perfil | Qué puede hacer |
|---|---|
| Visitante | Ver ofertas, buscar, filtrar, ver el detalle de un juego, leer reseñas |
| Usuario registrado | Lo anterior + perfil, favoritos, reseñas, reembolsos |
| Administrador | Lo anterior + panel de administración |

## 2. Política de seguridad
1. La cuenta es personal: no comparta su correo ni su contraseña.
2. Use una contraseña difícil de adivinar, distinta a la de otros servicios.
3. Cierre la sesión al terminar, sobre todo en equipos compartidos.
4. Los administradores usan su acceso solo para gestionar el catálogo.
5. Reporte a la mesa de ayuda cualquier acceso sospechoso. El incumplimiento puede causar la suspensión de la cuenta.

## 3. Ingreso al sistema
Abra la dirección de la aplicación que le entregó el equipo (por ejemplo, `http://IP:3000`). Para ver ofertas **no necesita iniciar sesión**. *[Captura 01]*

### 3.1 Crear una cuenta
1. Entre a **Perfil** (menú inferior) y elija **Registrarse**, o vaya a `/registro`.
2. Complete **Nombre**, **Correo** y **Contraseña** (todos obligatorios).
3. Pulse **Registrarse**. Si todo es correcto, verá «Usuario registrado correctamente» y pasará al inicio de sesión. *[Capturas 07 y 08]*

Cada correo se registra una sola vez («Este correo ya está registrado»).

### 3.2 Iniciar sesión
Escriba su **Correo** y **Contraseña** y pulse **Iniciar sesión**. *[Captura 05]* Si los datos no coinciden, aparece «Correo o contraseña incorrectos». *[Captura 06]*

### 3.3 Recuperar la contraseña *(nuevo)*
1. En el inicio de sesión pulse **¿Olvidaste tu contraseña?**.
2. Escriba su correo y pulse **Enviar enlace**. 📷 **por capturar**
3. Abra el correo que recibirá, pulse el enlace y escriba la nueva contraseña dos veces (mínimo 6 caracteres).
4. Inicie sesión con la nueva contraseña.

Si el correo no está registrado, el sistema lo indica. El enlace caduca; si vence, solicite otro.

### 3.4 Cerrar sesión
En **Perfil**, pulse **Cerrar sesión**. La sesión también se cierra sola cuando vence (unos 30 minutos); vuelva a iniciar sesión si ve «No hay una sesión activa».

## 4. Navegación
- **Menú inferior:** Inicio · Categorías · Ofertas · Perfil (abre el inicio de sesión si no hay sesión).
- **Encabezado:** logotipo, menú y cuadro **Buscar juegos…**.

| Ruta | Pantalla | Acceso |
|---|---|---|
| `/` | Inicio: banner, categorías, ofertas, noticias | Todos |
| `/login`, `/registro`, `/recuperar-contrasena` | Acceso | Todos |
| `/juego/:id` | Detalle de un juego | Todos |
| `/resenas` | Reseñas | Todos |
| `/perfil`, `/favoritos`, `/reembolsos` | Cuenta | Usuario con sesión |
| `/admin` | Panel de administración | Solo administradores |

## 5. Funciones

### 5.1 Consultar ofertas
El inicio muestra las tarjetas de los juegos con descuento activo, del mayor al menor porcentaje, con imagen, categoría, plataforma, precio original, precio con descuento y porcentaje. Si el precio es $0 se muestra «Gratis». *[Captura 02]*

### 5.2 Filtrar por categoría
En **Categorías** pulse la que desee (Acción y Aventura, Mundo Abierto, Multijugador, Carreras, Deportes…). La lista se actualiza. Para ver todo, elija **Todas**.

### 5.3 Buscar un juego
Escriba parte del nombre en **Buscar juegos…** (no distingue mayúsculas) y elija un resultado. *[Captura 03]*

### 5.4 Detalle de un juego
Al pulsar una tarjeta verá: las ofertas por plataforma (precio original, con descuento y porcentaje), la tarjeta **Mejor precio**, las tiendas disponibles, la descripción y la calificación del juego en cada tienda (estrellas de 0 a 5; en Steam, «me gusta / no me gusta»). *[Captura 04]*
El botón **Ver oferta** lleva **a la página del juego en la tienda** para comprarlo. Si el juego no existe se muestra «Juego no encontrado» y un botón para volver al inicio.

### 5.5 Favoritos *(nuevo)*
Con la sesión iniciada, marque un juego como favorito desde su tarjeta o detalle. Para verlos o quitarlos, abra **Favoritos**. Quitar un favorito no afecta al juego del catálogo. 📷 **por capturar**

### 5.6 Reseñas *(nuevo)*
En **Reseñas** se muestran las mejores reseñas. Para escribir una, inicie sesión, pulse **Nueva reseña**, elija el juego, escriba título, comentario y calificación, y guarde. Cada usuario puede reseñar un juego una sola vez. 📷 **por capturar**

### 5.7 Reembolsos y tarjetas de regalo *(nuevo)*
- **Reembolsos:** con sesión iniciada, solicite un reembolso eligiendo el juego e indicando el motivo. El estado inicial es **Pendiente** y puede consultar sus solicitudes en la misma pantalla.
- **Tarjetas de regalo:** muestra la información de las tarjetas disponibles.
📷 **por capturar**

### 5.8 Perfil
Entre a **Perfil**: verá nombre, correo y rol. Pulse **Editar perfil**, cambie nombre o correo y, si desea cambiar la contraseña, escriba la **contraseña actual** y la **nueva**. Pulse **Guardar cambios** (o **Cancelar**). Mensaje de éxito: «Perfil actualizado correctamente». *[Captura 09]* La sección **Mis plataformas** muestra las plataformas vinculadas a su cuenta.

### 5.9 Panel de administración (solo administradores)
Si su rol es administrador verá el botón **Panel de administrador** en el perfil. El menú lateral tiene: Inicio, Juegos, Descuentos, Desarrolladores, Géneros, Categorías y Reseñas. *[Capturas 10 a 16]*

Procedimiento general: elija el módulo → **Agregar** (complete el formulario y guarde) / **Editar** (elija el registro, modifique y guarde) / **Eliminar** (elija y confirme).

| Módulo | Campos obligatorios |
|---|---|
| Juegos | Nombre |
| Descuentos | Juego, plataforma, precio original y precio con descuento (el porcentaje y el ahorro se calculan solos) *[Captura 12b]* |
| Desarrolladores, Géneros, Categorías | Nombre |
| Reseñas | Usuario, juego, título, comentario y calificación |

Al eliminar: borrar un **juego** elimina también sus descuentos; un género, categoría o desarrollador eliminado deja sus juegos sin ese dato; **no se puede eliminar** una plataforma que tenga descuentos (el sistema avisa que está relacionada con otros datos).

## 6. Mensajes del sistema

| Mensaje | Qué hacer |
|---|---|
| Correo o contraseña incorrectos | Revise los datos e intente de nuevo; si olvidó la clave, use «¿Olvidaste tu contraseña?» |
| No se pudo conectar con el servidor | Revise su conexión; si continúa, avise a la mesa de ayuda |
| Todos los campos son obligatorios | Complete nombre, correo y contraseña |
| Este correo ya está registrado | Inicie sesión o use otro correo |
| Ese correo ya está siendo utilizado | Al editar el perfil, escriba un correo distinto |
| La contraseña actual es incorrecta | Escríbala de nuevo |
| Las contraseñas nuevas no coinciden | Escriba la misma contraseña en ambos campos |
| No hay una sesión activa | Inicie sesión de nuevo |
| No tienes permisos de administrador | Use una cuenta con rol administrador |
| Juego no encontrado | Vuelva al inicio y búsquelo otra vez |
| El registro está relacionado con otros datos (conflicto) | Elimine o cambie primero los datos que dependen de él |
| Campos obligatorios del administrador («El nombre es obligatorio», «El juego es obligatorio», etc.) | Complete el campo indicado |

## 7. Mesa de ayuda
Acuda a ella si olvidó su contraseña y el enlace no llega, necesita crear o desactivar una cuenta, ve precios o datos incorrectos, o aparece un error que no está en este manual.

| Dato | Valor |
|---|---|
| Responsable | Felipe Maradey |
| Correo | juanfelipemaradey898@gmail.com |
| Teléfono | 304 682 9643 |
| Horario | Lunes a viernes, 8:00 a. m. a 5:00 p. m. (hora de Colombia) |
| Respuesta | Hasta 1 día hábil |

**Al reportar un caso indique:** su nombre y correo registrado, la pantalla donde ocurrió, qué estaba haciendo y el mensaje que apareció (o una captura). La mesa de ayuda resuelve el nivel 1 y escala al soporte técnico (nivel 2) y a desarrollo (nivel 3) si hace falta; usted no debe hacer nada más.
