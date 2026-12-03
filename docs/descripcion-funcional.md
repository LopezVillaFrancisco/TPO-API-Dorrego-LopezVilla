# Descripción funcional

## Qué es

Es una carta digital para un restaurante, bar o cualquier comercio gastronómico. Tiene dos partes:

- **La carta**, que ven los clientes desde el celular o la computadora, sin registrarse.
- **El panel**, donde el personal del comercio carga los platos, contesta consultas y mantiene todo al día.

La idea es que el comercio no tenga que reimprimir la carta cada vez que cambia un precio o se queda sin un plato: lo cambia en el panel y el cliente lo ve en el momento.

## La carta (clientes)

El cliente entra al sitio y ve los platos de a uno, a pantalla completa, con su foto. Pasa de un plato al siguiente deslizando, como en las aplicaciones de videos. En la computadora también se puede usar el teclado o las flechas de la pantalla.

De cada plato se ve:

- Nombre, descripción y precio.
- Si tiene varias fotos, se pueden pasar.
- Un destacado cuando corresponde: *Descuento*, *Nuevo*, *Más vendido*, *Recomendado del chef* o *Últimas unidades*. Con descuento se muestran el precio anterior tachado y el precio nuevo.
- Etiquetas como *Sin TACC*, *Vegetariano*, *Vegano* o *Picante*.
- Si está agotado, aparece en gris y avisa que no se puede pedir.

Desde la parte de arriba de la carta el cliente puede:

- **Ver las categorías** (Pizzas, Pastas, Bebidas…) y saltar directo a una.
- **Buscar** un plato por nombre. La búsqueda también muestra los platos destacados.
- **Ver la información del comercio**: dirección, horarios, teléfono y redes.
- **Hacer una consulta**: completa nombre, email, teléfono (opcional) y el mensaje. Si la hace mientras mira un plato, la consulta ya va con el nombre del plato. Si el comercio cargó su WhatsApp, también puede escribir por ahí. Sus datos quedan guardados en el dispositivo para la próxima vez.

## El panel (personal del comercio)

Se entra desde `/login` con email o usuario y contraseña. Las secciones son:

| Sección | Para qué sirve |
| --- | --- |
| **Hoy** | Primera pantalla al entrar. Junta lo que hay que resolver: consultas sin contestar, platos agotados, destacados que vencen esta semana y platos sin foto o sin descripción. Cada ítem lleva directo a donde se resuelve. |
| **Productos** | Alta, edición y baja de platos: precio, descripción, fotos, categoría, destacado (con fecha de vencimiento si se quiere), etiquetas y si está disponible o agotado. |
| **Categorías** | Crear, renombrar, borrar y ordenar las categorías. No deja borrar una categoría que todavía tiene platos. |
| **Mensajes** | Las consultas de los clientes. Se pueden leer, buscar, marcar como respondidas, archivar, dejar una nota interna y contestar por WhatsApp o por mail con un texto ya armado. Las **respuestas rápidas** son textos guardados para no escribir siempre lo mismo. |
| **Comercio** | Nombre, descripción, dirección, teléfono, horarios, logo y redes. Mientras se edita, al lado se ve cómo le va a quedar al cliente. |
| **Equipo** | Las personas que pueden entrar al panel y el rol de cada una. |
| **Mi perfil** | Cada uno cambia sus datos y su contraseña. |

El menú lateral muestra cuántas consultas hay sin leer y se actualiza solo, sin recargar la página.

### Roles

No todos ven lo mismo. Hay tres roles:

- **Dueño**: puede todo, incluido manejar el equipo y los datos del comercio.
- **Encargado**: maneja la carta y los mensajes. Ve el equipo y los datos del comercio, pero no los cambia.
- **Atención**: contesta consultas y marca platos como agotados o disponibles. Nada más.

El detalle de qué puede hacer cada rol está en [roles.md](roles.md).

### Acceso

- El **primer usuario** se crea desde `/registro` y queda como Dueño. Después el registro se cierra y los demás usuarios los agrega el Dueño desde Equipo.
- Si alguien se olvida la contraseña, la puede recuperar desde `/recuperar`. Como el sistema no manda mails, en modo desarrollo el link para cambiarla aparece directamente en pantalla.

## Más detalle

- [consultas.md](consultas.md): el recorrido completo de una consulta, desde que el cliente la manda hasta que se responde.
- [validaciones.md](validaciones.md): qué datos acepta cada formulario.
- [modelo-de-datos.md](modelo-de-datos.md): cómo se guarda la información.
- [navegacion.md](navegacion.md): cómo se pasa de una pantalla a otra.
