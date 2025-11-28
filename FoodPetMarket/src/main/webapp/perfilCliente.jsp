<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.productos.datos.Conexion" %>

<%
    Integer id_us = (Integer) session.getAttribute("id_us");
    String nombre_us = (String) session.getAttribute("nombre_us");

    if (id_us == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String correo = "", estado = "";
    try {
        Conexion cn = new Conexion();
        Connection con = cn.getConexion();

        String sql = "SELECT u.correo_us, e.descripcion_est " +
                     "FROM tb_usuario u LEFT JOIN tb_estadocivil e ON u.id_est = e.id_est " +
                     "WHERE u.id_us = ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id_us);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            correo = rs.getString("correo_us");
            estado = rs.getString("descripcion_est");
        }

        rs.close(); ps.close(); con.close();
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error al cargar datos: " + e.getMessage() + "</p>");
    }

    String msg = request.getParameter("msg");
    String tipo = request.getParameter("tipo");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Perfil del Cliente</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>
<main>
    <!-- ENCABEZADO -->
    <header class="d-flex align-items-center justify-content-between p-3" style="background-color:#f04842; color:white;">
        <div class="d-flex align-items-center">
            <img src="Iconos/logo.png" alt="Logo" width="70" height="70" class="me-3">
            <h2 class="m-0">FOOD PET MARKET</h2>
        </div>
        <div>
            <strong><%= nombre_us %></strong><br>
            <a href="cerrarSesion.jsp" class="text-white text-decoration-none">
                <i class="bi bi-box-arrow-right"></i> Cerrar sesión
            </a>
        </div>
    </header>

    <!-- MENÚ -->
    <nav class="d-flex justify-content-center gap-4 py-3" style="background-color:#f6eee0; border-bottom:2px solid black;">
        <a href="index.jsp" class="fw-bold text-dark text-decoration-none"><i class="bi bi-house-door"></i> Inicio</a>
        <a href="productos.jsp" class="fw-bold text-dark text-decoration-none"><i class="bi bi-box-seam"></i> Productos</a>
        <a href="servicios.jsp" class="fw-bold text-dark text-decoration-none"><i class="bi bi-heart-pulse"></i> Servicios</a>
        <a href="perfilCliente.jsp" class="fw-bold text-danger text-decoration-none"><i class="bi bi-person-circle"></i> Mi Perfil</a>
    </nav>

    <!-- CONTENIDO -->
    <div class="container my-5">
        <div class="card shadow-lg p-4 rounded-4">
            <h3 class="text-center mb-4" style="color:#f04842;">Perfil del Cliente</h3>

            <% if (msg != null && !msg.isEmpty()) { %>
                <div class="alert alert-<%= tipo != null ? tipo : "info" %> alert-dismissible fade show" role="alert">
                    <i class="bi bi-info-circle"></i> <%= msg %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
                </div>
            <% } %>

            <div class="mb-4">
                <h5 class="text-secondary mb-3">Información actual</h5>
                <ul class="list-group">
                    <li class="list-group-item"><strong>Nombre:</strong> <%= nombre_us %></li>
                    <li class="list-group-item"><strong>Correo:</strong> <%= correo %></li>
                    <li class="list-group-item"><strong>Estado civil:</strong> <%= estado != null ? estado : "No registrado" %></li>
                </ul>
            </div>

            <div class="accordion" id="accordionPerfil">

                <!-- ACTUALIZAR INFORMACIÓN -->
                <div class="accordion-item">
                    <h2 class="accordion-header" id="headingInfo">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseInfo">
                            ✏️ Actualizar información personal
                        </button>
                    </h2>
                    <div id="collapseInfo" class="accordion-collapse collapse" data-bs-parent="#accordionPerfil">
                        <div class="accordion-body">
                            <form method="post" action="metodosCliente.jsp">
                                <input type="hidden" name="accion" value="actualizarPerfil">
                                <input type="hidden" name="id_us" value="<%= id_us %>">
                                <div class="mb-3">
                                    <label class="form-label">Correo electrónico</label>
                                    <input type="email" name="correo_us" class="form-control" value="<%= correo %>" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Estado civil</label>
                                    <select name="id_est" class="form-select" required>
                                        <option value="1">Soltero/a</option>
                                        <option value="2">Casado/a</option>
                                        <option value="3">Divorciado/a</option>
                                        <option value="4">Unión libre</option>
                                    </select>
                                </div>
                                <button type="submit" class="btn btn-primary w-100">
                                    <i class="bi bi-save"></i> Guardar cambios
                                </button>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- CAMBIAR CONTRASEÑA -->
                <div class="accordion-item mt-3">
                    <h2 class="accordion-header" id="headingPass">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapsePass">
                            🔒 Cambiar contraseña
                        </button>
                    </h2>
                    <div id="collapsePass" class="accordion-collapse collapse" data-bs-parent="#accordionPerfil">
                        <div class="accordion-body">
                            <form method="post" action="metodosCliente.jsp">
                                <input type="hidden" name="accion" value="cambiarPassword">
                                <input type="hidden" name="id_us" value="<%= id_us %>">
                                <div class="mb-3">
                                    <label class="form-label">Contraseña actual</label>
                                    <input type="password" name="clave_actual" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Nueva contraseña</label>
                                    <input type="password" name="nueva_clave" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Confirmar nueva contraseña</label>
                                    <input type="password" name="confirmar_clave" class="form-control" required>
                                </div>
                                <button type="submit" class="btn btn-warning w-100">
                                    <i class="bi bi-key"></i> Cambiar contraseña
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="text-center py-3" style="background-color:#1e1e2f; color:white;">
        <ul class="list-inline m-0">
            <li class="list-inline-item"><a href="#" class="text-white">Facebook</a></li>
            <li class="list-inline-item"><a href="#" class="text-white">Instagram</a></li>
            <li class="list-inline-item"><a href="#" class="text-white">TikTok</a></li>
        </ul>
    </footer>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
