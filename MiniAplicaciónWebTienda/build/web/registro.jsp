<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="tienda.dao.ProductoDAO"%>

<%
    request.setCharacterEncoding("UTF-8");

    String msg = null;
    String err = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            String nombre = request.getParameter("nombre");
            String precioStr = request.getParameter("precio");
            String stockStr  = request.getParameter("stock");

            BigDecimal precio = new BigDecimal(precioStr);
            int stock = Integer.parseInt(stockStr);

            ProductoDAO dao = new ProductoDAO();
            boolean ok = dao.insertar(nombre, precio, stock);

            if (ok) msg = " Producto registrado correctamente.";
            else err = " No se pudo registrar (verifica datos).";

        } catch (Exception ex) {
            err = " Error: " + ex.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Tienda - Registro</title>
  <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
  <main class="card">
    <header class="head">
      <h1>Registro de Productos</h1>
      <p>Ingrese los productos que desear registrar</p>
    </header>

    <% if (msg != null) { %>
      <div class="alert ok"><%= msg %></div>
    <% } %>
    <% if (err != null) { %>
      <div class="alert bad"><%= err %></div>
    <% } %>

    <form class="form" method="post" action="registro.jsp">
      <label>Nombre</label>
      <input type="text" name="nombre" required maxlength="120" placeholder="Ej: Laptop"/>

      <label>Precio</label>
      <input type="number" name="precio" required step="0.01" min="0.01" placeholder="Ej: 250000.00"/>

      <label>Stock</label>
      <input type="number" name="stock" required step="1" min="0" placeholder="Ej: 10"/>

      <button type="submit">Guardar</button>
    </form>

    <div class="actions">
      <a class="link" href="lista.jsp">Ver lista </a>
      <a class="link" href="productos">Productos</a>
    </div>
  </main>
</body>
</html>
