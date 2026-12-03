# Navegación

El sitio tiene tres zonas: la carta (pública), las pantallas de ingreso y el panel (solo con sesión iniciada).

## Diagrama

```mermaid
flowchart TD
    subgraph Publico["Carta (sin usuario)"]
        Carta["/ Carta"]
        Categorias(["Categorías"])
        Buscar(["Buscar"])
        Info(["Info del comercio"])
        Consulta(["Hacer una consulta"])
        Carta --> Categorias
        Carta --> Buscar
        Carta --> Info
        Carta --> Consulta
    end

    subgraph Ingreso["Ingreso"]
        Login["/login"]
        Registro["/registro<br/>solo si no hay usuarios"]
        Recuperar["/recuperar"]
        Reset["/reset<br/>nueva contraseña"]
        Login --> Recuperar --> Reset --> Login
        Registro --> Login
        Login -.-> Registro
    end

    subgraph Panel["Panel (con sesión)"]
        Hoy["/admin/hoy"]
        Productos["/admin/productos"]
        CategoriasAdmin["/admin/categorias"]
        Mensajes["/admin/mensajes"]
        Comercio["/admin/comercio"]
        Equipo["/admin/equipo"]
        Perfil["/admin/perfil"]
        Hoy -- "consulta" --> Mensajes
        Hoy -- "plato agotado o incompleto" --> Productos
    end

    Carta -- "candado" --> Login
    Login -- "ingresa" --> Hoy
    Panel -- "Ver el menú" --> Carta
    Panel -- "Cerrar sesión" --> Carta
```

Las formas redondeadas no son páginas aparte: son paneles que se abren encima de la carta y se cierran sin salir de ella.

## Cómo se mueve cada uno

**El cliente** nunca sale de la carta. Desliza entre platos y abre los paneles de categorías, búsqueda, información o consulta según lo que necesite.

**El personal** entra por `/login` y cae en **Hoy**. Desde ahí, cada pendiente lo lleva a la pantalla donde se resuelve: una consulta abre ese mensaje en Mensajes, y un plato agotado o sin foto abre su ficha en Productos. El menú lateral (en el celular, la barra de arriba) lleva a cualquier sección. Si el Dueño o un Encargado entran a la carta con la sesión iniciada, pueden cambiar a "Vista Admin" y editar cada plato desde ahí mismo.

Si alguien sin sesión intenta entrar a una dirección del panel, lo manda a `/login`. Cualquier dirección que no existe vuelve a la carta.

## Qué secciones ve cada rol

| Pantalla | Dueño | Encargado | Atención |
| --- | --- | --- | --- |
| Hoy | Sí | Sí | Sí (solo consultas y agotados) |
| Productos | Sí | Sí | Sí (solo marca agotado o disponible) |
| Categorías | Sí | Sí | No |
| Mensajes | Sí | Sí | Sí |
| Comercio | Sí, edita | Sí, solo mira | No |
| Equipo | Sí, edita | Sí, solo mira | No |
| Mi perfil | Sí | Sí | Sí |

Si alguien escribe a mano la dirección de una sección que su rol no ve, vuelve a Hoy.
