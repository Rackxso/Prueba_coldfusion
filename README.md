# 📬 Correo.

Aplicación web de mensajería interna desarrollada con ColdFusion, HTML, CSS y JavaScript.

---

## 🛠️ Tecnologías

- **Backend:** ColdFusion (CFML)
- **Frontend:** HTML, CSS, JavaScript
- **Base de datos:** MySQL
- **Gestor de paquetes / servidor:** CommandBox (Box)

---

## ⚙️ Requisitos previos

Asegúrate de tener instalado lo siguiente:

- [Java JDK 11+](https://adoptium.net/)
- [CommandBox](https://www.ortussolutions.com/products/commandbox#download)
- [Lucee](https://download.lucee.org/)
- [MySQL 8+](https://dev.mysql.com/downloads/)

---

## 🚀 Instalación y puesta en marcha

### 1. Clonar el repositorio

```bash
git clone https://github.com/tu-usuario/correo.git
cd correo
```

### 2. Configurar la base de datos

1. Inicia sesión en MySQL:
   ```bash
   mysql -u root -p
   ```

2. Crea la base de datos e importa el esquema:
   ```sql
   CREATE DATABASE correo;
   USE correo;
   SOURCE db_schema.sql;
   ```

3. Asegúrate de que las credenciales de conexión en la aplicación apuntan a tu instancia de MySQL.

### 3. Iniciar el servidor con CommandBox

```bash
box start
```

Esto levantará un servidor ColdFusion/Lucee local. Por defecto la aplicación estará disponible en:

```
http://localhost:8080
```

> Si quieres cambiar el puerto, edita el archivo `server.json` en la raíz del proyecto.

---

## 📁 Estructura del proyecto

```
correo/
├── resources/                  # Planificación y script de la BBDD
└── web/
    ├── app/                    # Núcleo de la aplicación
    │   ├── controllers/        # Controladores (lógica de peticiones)
    │   ├── layouts/
    │   │   └── main/           # Layout principal
    │   ├── models/             # Modelos de datos
    │   │   └── services/       # Capa de servicios
    │   └── views/              # Vistas de la aplicación
    │       ├── lang/           # Archivos de internacionalización
    │       ├── main/           # Vistas principales
    │       └── shared/         # Componentes de vista reutilizables
    ├── framework/              # Framework base
    ├── testbox/                # Framework de testing (TestBox)
    └── tests/
        └── specs/              # Especificaciones de tests
```

---

## 🔍 Búsqueda de mensajes

En la bandeja de entrada (`home`) dispones de una barra de búsqueda que permite filtrar los mensajes:

- **Por remitente**: se busca sobre el campo `Nickname` del usuario que envía el mensaje.
- **Por asunto**: se busca texto dentro del campo `Subject`.
- **Por contenido**: se busca texto dentro del campo `Body`.

La búsqueda se realiza en el servidor y respeta la **paginación** ya existente en la bandeja de mensajes.

---

## 👤 Autor

Desarrollado por Óscar Ureña y Asier Belmonte



