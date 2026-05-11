<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.ejemplo.model.Producto" %>
<%@ page import="java.util.Collections" %>
<%
    @SuppressWarnings("unchecked")
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
    @SuppressWarnings("unchecked")
    List<String> categorias = (List<String>) request.getAttribute("categorias");
    if (productos == null) {
        productos = Collections.emptyList();
    }
    if (categorias == null) {
        categorias = Collections.emptyList();
    }
    String busqueda = (String) request.getAttribute("busqueda");
    String catActual = (String) request.getAttribute("catActual");
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Catálogo</title>
    <link rel="stylesheet" href="<%= contextPath %>/css/estilos.css">
</head>
<body>
<h1>Catálogo de Productos</h1>

<form method="get" action="<%= contextPath %>/catalogo">
    <label for="busqueda" style="display:none;">Buscar producto</label>
    <input id="busqueda" type="text" name="q" value="<%= busqueda == null ? "" : busqueda %>" placeholder="Buscar producto...">
    <label for="categoria" style="display:none;">Filtrar por categoría</label>
    <select id="categoria" name="cat">
        <option value="">Todas las categorías</option>
        <%
            for (String cat : categorias) {
                String selected = cat != null && cat.equals(catActual) ? "selected" : "";
        %>
        <option value="<%= cat %>" <%= selected %>><%= cat %></option>
        <%
            }
        %>
    </select>
    <button type="submit">Buscar</button>
    <a href="<%= contextPath %>/carrito">Ver carrito</a>
</form>

<table>
    <thead>
    <tr>
        <th>Nombre</th><th>Categoría</th><th>Precio</th><th>Stock</th><th></th>
    </tr>
    </thead>
    <tbody>
    <%
        if (productos.isEmpty()) {
    %>
    <tr><td colspan="5">No se encontraron productos.</td></tr>
    <%
        } else {
            for (Producto producto : productos) {
    %>
    <tr>
        <td><%= producto.getNombre() %></td>
        <td><%= producto.getCategoria() %></td>
        <td><%= producto.getPrecioFormateado() %></td>
        <td><%= producto.getStock() %></td>
        <td>
            <form method="post" action="<%= contextPath %>/carrito">
                <input type="hidden" name="accion" value="agregar">
                <input type="hidden" name="idProducto" value="<%= producto.getId() %>">
                <button type="submit">+ Carrito</button>
            </form>
        </td>
    </tr>
    <%
            }
        }
    %>
    </tbody>
</table>
</body>
</html>
