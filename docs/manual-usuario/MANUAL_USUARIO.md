# PromoHunt – Manual de usuario

> Las capturas reales están en la carpeta `img/` de este directorio y se insertan en el **Anexo** con `scripts/anexar_capturas.sh`. Verifique cada texto contra el sistema desplegado antes de entregar.

## 1. Alcance
PromoHunt reúne ofertas y descuentos de videojuegos de varias tiendas para comparar precios. Este manual explica cómo usarlo (visitantes y usuarios registrados) y cómo gestionar el contenido (administradores).

## 2. Requisitos de conocimiento
Manejo básico de un navegador y del correo electrónico. Para administradores, conocer los datos de un videojuego (nombre, categoría, plataforma, precios).

## 3. Requerimientos del equipo cliente

| Elemento | Requisito |
|---|---|
| Dispositivo | Computador, tablet o celular |
| Navegador | Versión reciente de Chrome, Edge, Firefox o Safari **[verificar con sus pruebas]** |
| Conexión | Internet estable |
| Correo | Necesario para recuperar la contraseña |

## 4. Política de seguridad
- Use una contraseña que no repita en otros sitios.
- Cierre sesión al terminar, sobre todo en equipos compartidos.
- Nadie del equipo le pedirá su contraseña. Los enlaces de recuperación son personales y temporales.
- La administración solo está disponible para cuentas con rol de administrador.

## 5. Ingreso al sistema
1. Abra [COMPLETAR URL].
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
| Reseñas | Opiniones sobre los juegos | Todos ven; registrados escriben **[VERIFICAR]** |
| Reembolsos | Solicitar y consultar reembolsos | Usuario registrado |
| Tarjetas de regalo | Solicitar una tarjeta (se genera un correo) | **[VERIFICAR]** |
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

Contacto: [COMPLETAR correo / teléfono / herramienta]. Indique su nombre, correo, qué intentaba hacer y adjunte una captura del mensaje.

## 9. Mensajes de error
Verifique cada texto contra el sistema real.

| Situación | Causa probable | Qué hacer |
|---|---|---|
| Credenciales incorrectas (401) | Correo o contraseña mal escritos | Revisarlos o usar «¿Olvidaste tu contraseña?» |
| Correo ya registrado (400/409) | Ya existe una cuenta con ese correo | Iniciar sesión o recuperar la contraseña |
| Sin sesión / sesión vencida (401) | No inició sesión o el acceso expiró | Iniciar sesión de nuevo |
| Sin permisos (403) | Su cuenta no es de administrador | Solicitar el rol a un administrador |
| Datos inválidos (400/422) | Campos vacíos o con formato incorrecto | Revisar el formulario |
| No encontrado (404) | El juego o registro no existe | Volver al inicio |
| «Falta el token de recuperación en el enlace» | El enlace del correo está incompleto o vencido | Pedir un enlace nuevo |
| [COMPLETAR otros mensajes reales del sistema] | | |

<!-- ANEXO_CAPTURAS -->

## Anexo: capturas del sistema

Reemplace cada descripción por una frase que explique la pantalla.

### 01-inicio

![01-inicio](img/01-inicio.png)

[COMPLETAR descripción]

### 02-catalogo-ofertas

![02-catalogo-ofertas](img/02-catalogo-ofertas.png)

[COMPLETAR descripción]

### 03-busqueda

![03-busqueda](img/03-busqueda.png)

[COMPLETAR descripción]

### 04-detalle-juego

![04-detalle-juego](img/04-detalle-juego.png)

[COMPLETAR descripción]

### 05-login

![05-login](img/05-login.png)

[COMPLETAR descripción]

### 06-login-error

![06-login-error](img/06-login-error.png)

[COMPLETAR descripción]

### 07-registro

![07-registro](img/07-registro.png)

[COMPLETAR descripción]

### 08-registro-exitoso

![08-registro-exitoso](img/08-registro-exitoso.png)

[COMPLETAR descripción]

### 09-perfil

![09-perfil](img/09-perfil.png)

[COMPLETAR descripción]

### 10-admin-inicio

![10-admin-inicio](img/10-admin-inicio.png)

[COMPLETAR descripción]

### 11-admin-juegos

![11-admin-juegos](img/11-admin-juegos.png)

[COMPLETAR descripción]

### 12-admin-descuentos

![12-admin-descuentos](img/12-admin-descuentos.png)

[COMPLETAR descripción]

### 12b-admin-descuento-automatico

![12b-admin-descuento-automatico](img/12b-admin-descuento-automatico.png)

[COMPLETAR descripción]

### 13-admin-desarrolladores

![13-admin-desarrolladores](img/13-admin-desarrolladores.png)

[COMPLETAR descripción]

### 14-admin-generos

![14-admin-generos](img/14-admin-generos.png)

[COMPLETAR descripción]

### 15-admin-categorias

![15-admin-categorias](img/15-admin-categorias.png)

[COMPLETAR descripción]

### 16-admin-resenas

![16-admin-resenas](img/16-admin-resenas.png)

[COMPLETAR descripción]

### 17-inicio-movil

![17-inicio-movil](img/17-inicio-movil.png)

[COMPLETAR descripción]


---

Tablas de este documento en Excel: [MANUAL_USUARIO-tablas.xlsx](MANUAL_USUARIO-tablas.xlsx)
