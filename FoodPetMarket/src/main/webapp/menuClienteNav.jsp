<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
    Integer id_us = (Integer) session.getAttribute("id_us");
    String nombre_us = (String) session.getAttribute("nombre_us");

    if (id_us == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<nav class="navbar navbar-expand-lg" style="background-color: #f6eee0; border-bottom: 2px solid #222;">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold text-danger" href="menuCliente.jsp">
      <img src="Iconos/logo.png" alt="Logo" width="45" height="45" class="me-2">
      FOOD PET MARKET
    </a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCliente">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse justify-content-end" id="navbarCliente">
      <ul class="navbar-nav mb-2 mb-lg-0">
        <li class="nav-item"><a class="nav-link" href="menuCliente.jsp"><i class="bi bi-house-door"></i> Inicio</a></li>
        <li class="nav-item"><a class="nav-link" href="perfilCliente.jsp"><i class="bi bi-person-circle"></i> Mi Perfil</a></li>
        <li class="nav-item"><a class="nav-link" href="servicios.jsp"><i class="bi bi-heart-pulse"></i> Servicios</a></li>
        <li class="nav-item"><a class="nav-link" href="carrito.jsp"><i class="bi bi-cart4"></i> Carrito</a></li>
        <li class="nav-item"><a class="nav-link text-danger fw-bold" href="cerrarSesion.jsp"><i class="bi bi-box-arrow-right"></i> Salir</a></li>
      </ul>
    </div>
  </div>
</nav>
