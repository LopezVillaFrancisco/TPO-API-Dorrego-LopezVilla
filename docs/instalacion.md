# Manual de instalación

Estos pasos sirven para levantar el proyecto desde cero en una computadora nueva, con la base de datos instalada en la misma computadora. Están pensados para Windows, pero en Mac o Linux son iguales salvo la instalación de los programas.

Al terminar vas a tener:

- La base de datos con la carta de ejemplo cargada.
- La API en `http://localhost:4000/api`.
- La aplicación en `http://localhost:5173`.

## 1. Programas necesarios

| Programa | Versión | Dónde se consigue |
| --- | --- | --- |
| Node.js | 22 o más nueva (o 20.19 en adelante) | https://nodejs.org |
| PostgreSQL | 14 o más nueva | https://www.postgresql.org/download/ |
| Git | Cualquiera | https://git-scm.com (solo si se clona el repositorio) |

Al instalar PostgreSQL:

- Dejá marcado **pgAdmin**, que es el programa para manejar la base con ventanas.
- Anotá la **contraseña** que te pide para el usuario `postgres`, porque la vas a necesitar después.
- Dejá el puerto en **5432**.

Para comprobar que Node quedó instalado, abrí una terminal y escribí:

```bash
node -v
```

Tiene que mostrar un número de versión, por ejemplo `v22.12.0`.

## 2. Descomprimir el proyecto

Descomprimir el zip de la entrega en cualquier carpeta y abrir una terminal en la carpeta que se crea. Todos los comandos de este manual se corren desde ahí.

Adentro hay dos carpetas: `backend` (la API) y `frontend` (la aplicación web), y la documentación en `docs/` y en `Documentacion.pdf`.

Si en vez del zip se usa el repositorio de GitHub:

```bash
git clone https://github.com/LopezVillaFrancisco/TPO-API-Dorrego-LopezVilla.git
cd TPO-API-Dorrego-LopezVilla
```

## 3. Crear la base de datos

1. Abrí **pgAdmin** y conectate al servidor local con la contraseña que elegiste al instalar.
2. Hacé clic derecho en **Databases → Create → Database…**, poné de nombre `menu_digital` y guardá.
3. Seleccioná la base `menu_digital` y abrí **Tools → Query Tool**.
4. Abrí el archivo `backend/crear-base.sql` (con el ícono de carpeta del Query Tool), y ejecutalo con el botón ▶ o la tecla F5. Crea las tablas.
5. Hacé lo mismo con `backend/datos-ejemplo.sql`. Carga la carta de ejemplo y los usuarios de prueba.

Si preferís la terminal en vez de pgAdmin, desde la carpeta del proyecto:

```bash
psql -U postgres -c "CREATE DATABASE menu_digital"
psql -U postgres -d menu_digital -f backend/crear-base.sql
psql -U postgres -d menu_digital -f backend/datos-ejemplo.sql
```

Los dos scripts se pueden correr más de una vez sin duplicar nada.

## 4. Configurar y levantar el backend

Desde la carpeta del proyecto:

```bash
cd backend
npm install
```

Después hay que crear el archivo de configuración. Copiá `.env.example` y renombrá la copia a `.env`:

```bash
copy .env.example .env
```

(En Mac o Linux es `cp .env.example .env`.)

Abrí `.env` con cualquier editor de texto y cambiá dos cosas:

- `DB_PASSWORD`: la contraseña de PostgreSQL que elegiste al instalar.
- `JWT_SECRET`: cualquier texto largo inventado, por ejemplo `mi-clave-secreta-para-el-tp-2026`. Se usa para firmar las sesiones.

Lo demás ya viene listo para trabajar en la computadora. Qué es cada valor está explicado en el [README](../README.md#variables-de-entorno).

Ahora sí, levantá la API:

```bash
npm run dev
```

Tiene que aparecer:

```
Servidor escuchando en el puerto 4000
Conexión a la base de datos establecida
```

Dejá esa terminal abierta.

## 5. Configurar y levantar el frontend

En **otra** terminal, desde la carpeta del proyecto:

```bash
cd frontend
npm install
copy .env.example .env
npm run dev
```

El `.env` del frontend no hace falta tocarlo: ya apunta a la API en el puerto 4000.

Cuando aparezca `Local: http://localhost:5173/`, abrí esa dirección en el navegador.

> Atajo: con las dependencias ya instaladas en las dos carpetas, `npm run dev:todo` desde `frontend` levanta el backend y el frontend juntos en una sola terminal.

## 6. Probar el sistema

En `http://localhost:5173` se ve la carta con 19 platos de ejemplo.

Para entrar al panel, tocá el candado de la parte de arriba de la carta (o andá a `http://localhost:5173/login`). Los datos de ejemplo traen un usuario por rol, y la contraseña de los tres es **`demo1234`**:

| Usuario | Rol | Qué se puede probar |
| --- | --- | --- |
| `duenio@demo.com` | Dueño | Todo: carta, mensajes, datos del comercio y equipo. |
| `encargado@demo.com` | Encargado | Carta y mensajes. Comercio y equipo solo los ve. |
| `atencion@demo.com` | Atención | Contestar consultas y marcar platos agotados. |

También se puede entrar con el nombre de usuario en lugar del email (`duenio`, `encargado` o `atencion`).

Algunas cosas para probar:

1. Desde la carta, mandá una consulta. Después entrá al panel como Dueño: va a aparecer en **Hoy** y en **Mensajes**.
2. En **Productos**, marcá un plato como agotado y fijate cómo se ve en la carta.
3. Entrá como **Atención** y comprobá que no aparecen Categorías, Comercio ni Equipo.

## Si algo no funciona

| Problema | Qué revisar |
| --- | --- |
| `No se pudo conectar a la base de datos: password authentication failed` | La contraseña en `backend/.env` no es la de PostgreSQL. |
| `database "menu_digital" does not exist` | Falta el paso 3.2, o la base se creó con otro nombre. El nombre tiene que coincidir con `DB_NAME`. |
| `connect ECONNREFUSED 127.0.0.1:5432` | PostgreSQL no está corriendo. En Windows: Servicios → `postgresql-x64-…` → Iniciar. |
| La carta dice "No pudimos cargar el menú" | El backend no está levantado, o `VITE_API_URL` en `frontend/.env` no apunta al puerto correcto. |
| `Port 4000 is already in use` | Otro programa usa ese puerto. Cambiá `PORT` en `backend/.env` y la misma URL en `VITE_API_URL` del frontend. |
| `relation "products" does not exist` al correr `datos-ejemplo.sql` | Primero hay que correr `crear-base.sql`. |
| Error de versión al hacer `npm run dev` en el frontend | Node es muy viejo. Instalá la versión 22. |

## Sin los usuarios de ejemplo

Si se cargan solo las tablas y no los datos de ejemplo, no existe ningún usuario. En ese caso se entra a `http://localhost:5173/registro` y se crea el primero, que queda como Dueño. Después el registro se cierra solo.

## Crear otro Dueño u otros usuarios

Una vez que ya hay usuarios, `/registro` queda cerrado. Los usuarios nuevos los crea un Dueño desde el panel:

1. Entrar como Dueño (por ejemplo, `duenio@demo.com` / `demo1234`).
2. Ir a **Equipo** y tocar **Nuevo usuario**.
3. Completar los datos, elegir el rol (**Dueño**, **Encargado** o **Atención**) y guardar.

El rol de un usuario se puede cambiar después desde la misma pantalla. Un Encargado puede ver el equipo pero no modificarlo. Siempre tiene que quedar al menos un Dueño: el sistema no deja borrar ni cambiar de rol al último.

## Usar Supabase en vez de una base local

El proyecto también funciona con una base en Supabase (así lo usamos nosotros). Cambian solo los datos de conexión de `backend/.env`: se sacan de **Connect → Session pooler** en Supabase, con `DB_SSL=true`. Los scripts se corren en el **SQL Editor** de Supabase.
