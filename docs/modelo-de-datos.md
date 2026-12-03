# Modelo de datos

La base es PostgreSQL y tiene siete tablas. Las tablas se pueden crear con [`backend/crear-base.sql`](../backend/crear-base.sql) o dejar que las cree el backend la primera vez que arranca. En los dos casos quedan iguales.

## Diagrama

Las únicas tablas relacionadas son las de la carta: una categoría tiene muchos productos y un producto tiene muchas fotos. Las otras cuatro son independientes.

```mermaid
erDiagram
    categories ||--o{ products : "tiene"
    products ||--o{ product_images : "tiene"

    categories {
        int id PK
        varchar name "único"
        int order
    }
    products {
        int id PK
        int category_id FK
        varchar name
        text description
        decimal price
        decimal discount_price
        enum badge_type
        timestamptz badge_expires_at
        varchar_array tags
        boolean is_available
        int order
    }
    product_images {
        int id PK
        int product_id FK
        varchar url
        int order
    }
    contact_messages {
        int id PK
        varchar name
        varchar email
        varchar phone
        varchar subject
        text message
        enum status
        timestamptz replied_at
        varchar replied_by
        text internal_note
        timestamptz archived_at
        timestamptz created_at
    }
    quick_replies {
        int id PK
        varchar title
        text text
        int order
    }
    admin_users {
        int id PK
        varchar first_name
        varchar last_name
        varchar email "único"
        varchar username "único"
        varchar phone
        varchar role
        varchar password
        varchar reset_password_token
        timestamptz reset_password_expires
        timestamptz date
    }
    business_info {
        int id PK
        varchar name
        text description
        varchar address
        varchar phone
        json social_links
        varchar hours
        varchar logo_url
    }
```

## Tablas

### `categories`

Las secciones de la carta (Pizzas, Pastas, Bebidas…). `order` define en qué orden aparecen. El nombre no se puede repetir.

### `products`

Cada plato de la carta.

- `category_id` dice a qué categoría pertenece. Mientras una categoría tenga productos, no se puede borrar.
- `price` es el precio normal y `discount_price` el precio con descuento, que solo se usa si el destacado es *descuento*.
- `badge_type` es el destacado: `ninguno`, `descuento`, `nuevo`, `mas_vendido`, `recomendado_chef` o `ultimas_unidades`. Si tiene fecha en `badge_expires_at`, al pasar esa fecha el destacado deja de mostrarse solo.
- `tags` es la lista de etiquetas para el cliente (`sin_tacc`, `vegetariano`, `picante`, etc.).
- `is_available` en falso significa agotado: se sigue viendo en la carta, pero en gris.
- `order` es el orden dentro de su categoría.

### `product_images`

Las fotos de cada producto, guardadas como links. Un producto puede tener varias y `order` dice cuál va primero. Si se borra el producto, se borran sus fotos.

### `contact_messages`

Las consultas que mandan los clientes desde la carta.

- `status` va de `pendiente` (recién llegada) a `leido` y después a `respondido`.
- Cuando se responde, `replied_at` guarda la fecha y `replied_by` quién la respondió.
- `internal_note` es una nota para el equipo; el cliente no la ve.
- `archived_at` tiene fecha si la consulta se archivó. Archivar no la borra, solo la saca de la bandeja.

No está relacionada con `products`: si la consulta es sobre un plato, el nombre del plato queda en el asunto (`subject`).

### `quick_replies`

Textos guardados para contestar consultas más rápido, por ejemplo "Reservas" o "Sin TACC". En el texto, `{nombre}` se cambia por el nombre del cliente.

### `admin_users`

Las personas que pueden entrar al panel.

- Se entra con `email` o con `username`. Ninguno de los dos se puede repetir.
- `password` no guarda la contraseña sino una versión encriptada (bcrypt).
- `role` es `dueno`, `encargado` o `atencion`. Ver [roles.md](roles.md).
- `reset_password_token` y `reset_password_expires` se usan solo mientras alguien está recuperando la contraseña.
- `date` es la fecha de alta.

### `business_info`

Los datos del comercio que ve el cliente. Tiene una sola fila. `social_links` guarda los links de Instagram, Facebook, WhatsApp y la web.
