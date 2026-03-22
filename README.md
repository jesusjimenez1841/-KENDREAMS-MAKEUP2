# 💄 KENDREAMS MAKEUP — Prototipo Web Funcional

Tienda en línea completa para **Kendreams Makeup**, emprendimiento de belleza en Soledad, Atlántico.

---

## 🗂️ Estructura del Proyecto

```
kendreams/
├── app.py                ← Backend Python/Flask (API REST)
├── database.sql          ← Esquema y datos iniciales MySQL
├── requirements.txt      ← Dependencias Python
├── .env.example          ← Variables de entorno (copia como .env)
├── templates/
│   └── index.html        ← Página principal (SPA shell)
└── static/
    ├── css/
    │   └── styles.css    ← Estilos (diseño luxury editorial)
    └── js/
        └── app.js        ← Frontend JavaScript (SPA + cliente API)
```

---

## ⚙️ Instalación paso a paso

### 1. Requisitos previos

- Python 3.9+
- MySQL 8.0+
- pip

### 2. Clonar / descargar el proyecto

```bash
cd tu/carpeta/de/trabajo
```

### 3. Crear base de datos MySQL

```bash
mysql -u root -p < database.sql
```

Esto creará la base de datos `kendreams` con todas las tablas y productos de ejemplo.

### 4. Configurar variables de entorno

```bash
cp .env.example .env
```

Edita `.env` con tus datos reales:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=tu_password
DB_NAME=kendreams
JWT_SECRET=algo_muy_largo_y_secreto
```

### 5. Instalar dependencias Python

```bash
pip install -r requirements.txt
```

### 6. Ejecutar el servidor

```bash
python app.py
```

La app estará disponible en: **http://localhost:5000**

---

## 🌐 Páginas disponibles

| Ruta (hash) | Descripción |
|---|---|
| `#home` | Página principal con hero, categorías y destacados |
| `#catalogo` | Catálogo completo con filtros y búsqueda |
| `#producto` | Detalle de producto con productos relacionados |
| `#carrito` | Carrito de compras con resumen del pedido |
| `#login` | Inicio de sesión |
| `#register` | Crear cuenta |
| `#pedidos` | Mis pedidos (requiere login) |
| `#admin` | Panel de administración (requiere rol admin) |

---

## 🔌 API REST — Endpoints

### Autenticación

| Método | Ruta | Descripción |
|---|---|---|
| POST | `/api/auth/register` | Registrar usuario |
| POST | `/api/auth/login` | Iniciar sesión → devuelve JWT |
| GET | `/api/auth/me` | Perfil del usuario autenticado |

**Ejemplo login:**
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@kendreams.com","password":"admin123"}'
```

### Categorías

| Método | Ruta | Descripción |
|---|---|---|
| GET | `/api/categorias` | Listar todas las categorías |

### Productos

| Método | Ruta | Query params | Descripción |
|---|---|---|---|
| GET | `/api/productos` | `categoria`, `destacado=1`, `q`, `limit` | Listar productos |
| GET | `/api/productos/:id` | — | Detalle + relacionados |
| POST | `/api/admin/productos` | — | Crear producto (admin) |
| PUT | `/api/admin/productos/:id` | — | Editar producto (admin) |
| DELETE | `/api/admin/productos/:id` | — | Desactivar producto (admin) |

**Ejemplo buscar productos:**
```bash
curl "http://localhost:5000/api/productos?categoria=labiales&q=rojo"
```

### Pedidos

| Método | Ruta | Descripción |
|---|---|---|
| POST | `/api/pedidos` | Crear pedido (requiere JWT) |
| GET | `/api/pedidos` | Mis pedidos (requiere JWT) |
| GET | `/api/pedidos/:id` | Detalle de un pedido (requiere JWT) |
| GET | `/api/admin/pedidos` | Todos los pedidos (admin) |
| PATCH | `/api/admin/pedidos/:id/estado` | Cambiar estado del pedido (admin) |

**Ejemplo crear pedido:**
```bash
curl -X POST http://localhost:5000/api/pedidos \
  -H "Authorization: Bearer TU_TOKEN_JWT" \
  -H "Content-Type: application/json" \
  -d '{"items":[{"producto_id":1,"cantidad":2},{"producto_id":4,"cantidad":1}]}'
```

---

## 🗄️ Base de Datos MySQL — Tablas

```
usuarios        → id, nombre, email, password (bcrypt), rol, creado_en
categorias      → id, nombre, slug, emoji
productos       → id, nombre, descripcion, precio, stock, imagen_url, categoria_id, destacado, activo
pedidos         → id, usuario_id, total, estado, notas, creado_en
detalle_pedido  → id, pedido_id, producto_id, cantidad, precio_unitario
```

---

## 🔐 Seguridad

- **Contraseñas** hasheadas con `bcrypt` (factor 12)
- **Autenticación** via JWT (expira en 24h)
- **Rutas admin** protegidas por middleware `@admin_required`
- **CORS** configurado para aceptar peticiones del frontend

---

## 👤 Usuario admin de prueba

- Email: `admin@kendreams.com`
- Password: `admin123`

⚠️ **Cambia esta contraseña en producción**

---

## 🛠️ Tecnologías utilizadas

| Capa | Tecnología |
|---|---|
| Frontend | HTML5 + CSS3 + JavaScript vanilla (SPA) |
| Backend | Python 3 + Flask |
| Base de datos | MySQL 8 |
| ORM/Driver | PyMySQL |
| Autenticación | JWT (PyJWT) + bcrypt |
| HTTP | REST API JSON |
| Estilos | CSS custom (variables, grid, flexbox, animaciones) |
| Tipografía | Playfair Display + DM Sans (Google Fonts) |
