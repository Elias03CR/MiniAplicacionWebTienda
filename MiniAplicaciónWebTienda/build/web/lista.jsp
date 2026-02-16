<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="tienda.model.Producto"%>
<%@page import="tienda.dao.ProductoDAO"%>

<%
    request.setCharacterEncoding("UTF-8");

    String error = (String) request.getAttribute("error");
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");

    if (productos == null) {
        try {
            ProductoDAO dao = new ProductoDAO();
            productos = dao.listarTodos();
        } catch (Exception e) {
            error = "Error consultando productos: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Tienda - Lista</title>
  <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
  <main class="card">
    <header class="head">
      <h1>Listado de Productos</h1>
      <p>Mostrando registros </p>
    </header>

    <% if (error != null) { %>
      <div class="alert bad"><%= error %></div>
    <% } %>

    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th>ID</th><th>Nombre</th><th>Precio</th><th>Stock</th>
          </tr>
        </thead>
        <tbody>
        <% if (productos != null && !productos.isEmpty()) {
             for (Producto p : productos) { %>
          <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getNombre() %></td>
            <td>₡ <%= p.getPrecio() %></td>
            <td><%= p.getStock() %></td>
          </tr>
        <%   }
           } else { %>
          <tr><td colspan="4" class="muted">No hay productos registrados.</td></tr>
        <% } %>
        </tbody>
      </table>
    </div>

    <div class="actions">
      <a class="link" href="registro.jsp">Volver a registro</a>
      <a class="link" href="productos">Refrescar </a>
    </div>
  </main>
</body>
</html>
