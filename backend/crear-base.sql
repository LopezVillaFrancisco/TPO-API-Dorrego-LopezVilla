-- Crea las tablas del sistema en una base PostgreSQL vacía.
--
-- Antes de correrlo hay que crear la base (por ejemplo, menu_digital) y conectarse a ella.
-- Se puede correr más de una vez: si algo ya existe, lo deja como está.
-- Después de este script, correr datos-ejemplo.sql para cargar datos de prueba.
--
-- No es obligatorio: si se levanta el backend con la base vacía, crea estas mismas tablas solo.

BEGIN;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'enum_products_badge_type') THEN
    CREATE TYPE enum_products_badge_type AS ENUM
      ('ninguno', 'descuento', 'nuevo', 'mas_vendido', 'recomendado_chef', 'ultimas_unidades');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'enum_contact_messages_status') THEN
    CREATE TYPE enum_contact_messages_status AS ENUM ('pendiente', 'leido', 'respondido');
  END IF;
END
$$;

-- Usuarios que entran al panel
CREATE TABLE IF NOT EXISTS admin_users (
  id                     SERIAL PRIMARY KEY,
  first_name             VARCHAR(100) NOT NULL,
  last_name              VARCHAR(100) NOT NULL,
  email                  VARCHAR(150) NOT NULL UNIQUE,
  username               VARCHAR(30) UNIQUE,
  phone                  VARCHAR(30),
  role                   VARCHAR(20) NOT NULL DEFAULT 'encargado',
  password               VARCHAR(255) NOT NULL,
  reset_password_token   VARCHAR(255),
  reset_password_expires TIMESTAMPTZ,
  date                   TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Datos del comercio (se usa una sola fila)
CREATE TABLE IF NOT EXISTS business_info (
  id           SERIAL PRIMARY KEY,
  name         VARCHAR(150) NOT NULL,
  description  TEXT,
  address      VARCHAR(255),
  phone        VARCHAR(30),
  social_links JSON DEFAULT '{}',
  hours        VARCHAR(255),
  logo_url     VARCHAR(500)
);

CREATE TABLE IF NOT EXISTS categories (
  id      SERIAL PRIMARY KEY,
  name    VARCHAR(100) NOT NULL UNIQUE,
  "order" INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS products (
  id               SERIAL PRIMARY KEY,
  category_id      INTEGER NOT NULL REFERENCES categories (id) ON UPDATE CASCADE ON DELETE RESTRICT,
  name             VARCHAR(150) NOT NULL,
  description      TEXT,
  price            DECIMAL(10, 2) NOT NULL,
  discount_price   DECIMAL(10, 2),
  badge_type       enum_products_badge_type NOT NULL DEFAULT 'ninguno',
  badge_expires_at TIMESTAMPTZ,
  tags             VARCHAR(30)[] NOT NULL DEFAULT '{}',
  is_available     BOOLEAN NOT NULL DEFAULT TRUE,
  "order"          INTEGER NOT NULL DEFAULT 0
);

-- Fotos de cada producto. Si se borra el producto, se borran sus fotos.
CREATE TABLE IF NOT EXISTS product_images (
  id         SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES products (id) ON UPDATE CASCADE ON DELETE CASCADE,
  url        VARCHAR(500) NOT NULL,
  "order"    INTEGER NOT NULL DEFAULT 0
);

-- Consultas que mandan los clientes desde la carta
CREATE TABLE IF NOT EXISTS contact_messages (
  id            SERIAL PRIMARY KEY,
  name          VARCHAR(150) NOT NULL,
  email         VARCHAR(150) NOT NULL,
  phone         VARCHAR(30),
  subject       VARCHAR(200) NOT NULL,
  message       TEXT NOT NULL,
  status        enum_contact_messages_status NOT NULL DEFAULT 'pendiente',
  replied_at    TIMESTAMPTZ,
  replied_by    VARCHAR(150),
  internal_note TEXT,
  archived_at   TIMESTAMPTZ,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Textos guardados para contestar consultas más rápido
CREATE TABLE IF NOT EXISTS quick_replies (
  id      SERIAL PRIMARY KEY,
  title   VARCHAR(60) NOT NULL,
  text    TEXT NOT NULL,
  "order" INTEGER NOT NULL DEFAULT 0
);

COMMIT;
