# Catálogo Web

Aplicación web Java para mostrar un catálogo de productos, filtrarlos por nombre o categoría y agregarlos a un carrito de compras simple.

## Funcionalidades

- Listado de productos cargados desde `CatalogoServlet`.
- Filtro por texto y categoría.
- Agregar productos al carrito.
- Vista del carrito con el detalle de los artículos agregados.

## Tecnologías usadas

- Java 11
- Maven
- Jakarta Servlet API
- JSTL / JSP
- Apache Tomcat 10+

## Requisitos previos

Antes de ejecutar el proyecto asegúrate de tener instalado:

- **JDK 11** o superior
- **Maven 3.8+**
- **Apache Tomcat 10** o superior

## Estructura general

- `src/main/java/com/ejemplo/model` → modelos de datos.
- `src/main/java/com/ejemplo/servlet` → controladores del catálogo y carrito.
- `src/main/webapp/WEB-INF/views` → vistas JSP.
- `src/main/webapp/css` → estilos visuales.
- `src/main/resources/img.png` → captura del resultado final.

## Cómo ejecutar el proyecto

### 1. Compilar el WAR

Desde la carpeta raíz del proyecto ejecuta:

```powershell
mvn clean package
```

Esto genera el archivo `target/catalogo-web.war`.

### 2. Desplegar en Tomcat

Copiar el archivo `target/catalogo-web.war` a la carpeta `webapps` de Tomcat.

Ejemplo:

```powershell
copy target\catalogo-web.war C:\ruta\a\tomcat\webapps\
```

### 3. Iniciar Tomcat

Arranca el servidor Tomcat normalmente (desde consola, servicio o IDE).

### 4. Abrir la aplicación

En el navegador visita la siguiente ruta:

```text
http://localhost:8080/catalogo-web/
```

La página inicial redirige al catálogo principal.

## Flujo de uso

1. Se carga el catálogo con los productos definidos en `CatalogoServlet`.
2. Puedes buscar por texto o filtrar por categoría.
3. Cada producto puede agregarse al carrito con el botón `+ Carrito`.
4. El carrito muestra los productos añadidos en la sesión actual.

## Captura de pantalla

Resultado de la ejecución del catálogo:

![Captura del catálogo](src/main/resources/img.png)

## Notas importantes

- Si cambias el código y no ves el resultado en el navegador, reinicia Tomcat y limpia las carpetas `work` y `temp`.
- Si tu IDE o servidor usa otra versión de Java, verifica que esté configurado en **Java 11** para evitar incompatibilidades.

## Autor
Sebastian Soledad - 1152172.
