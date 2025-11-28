<%@ page import="java.sql.*" %>
<%@ page import="com.productos.datos.Conexion" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page pageEncoding="UTF-8"%>

<%
    // VALIDACIÓN DE SESIÓN (Solo Administradores, Perfil 1)
    Integer id_per_session = (Integer) session.getAttribute("id_per");
    String nombre_us_session = (String) session.getAttribute("nombre_us");
    
    if (id_per_session == null || id_per_session != 1) { 
        response.sendRedirect("login.jsp"); 
        return;
    }
    String perfil = "Administrador"; 
    
    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bitácora de Auditoría</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        /* Estilos básicos para la página de Bitácora */
        body { background-color: #f9f9f9; color: #322f3e; }
        header { background-color: #f04842; color: white; }
        nav { background-color: #f6eee0; border-bottom: 2px solid black; }
        nav a { color: #322f3e; text-decoration: none; margin: 0 15px; font-weight: 500; }
        nav a:hover { color: #ffd700; }
        h2 { color: #f04842; font-weight: 700; }
        .table thead { background-color: #f6eee0; color: #322f3e; border-bottom: 3px solid #f04842; }
        .table-striped tbody tr:nth-of-type(odd) { background-color: #fff7f5; }
        .op-I { color: green; font-weight: bold; }
        .op-U { color: orange; font-weight: bold; }
        .op-D { color: red; font-weight: bold; }
        .op-L { color: blue; font-weight: bold; } /* NUEVO: Estilo para LOGIN */
        footer { background-color: #1e1e2f; color: #fff; padding: 15px 0; text-align: center; }
    </style>
</head>

<body>
<header class="d-flex align-items-center p-3 shadow-sm">
    <img src="Iconos/logo.png" alt="Logo de la empresa" width="70" height="70" class="me-3">
    <h1 class="flex-grow-1 m-0">FOOD PET MARKET</h1>
</header>

<nav class="d-flex justify-content-center py-3">
    <a href="menu.jsp"><i class="bi bi-house-door-fill me-1"></i> Menú Principal</a>
    <a href="administracionProductos.jsp"><i class="bi bi-box-seam me-1"></i> Productos</a> 
    <a href="cerrarSesion.jsp"><i class="bi bi-door-closed me-1"></i> Cerrar Sesión</a>
    <a href="bitacora.jsp"><i class="bi bi-journal-text me-1"></i> Bitácora</a>
</nav>

<main class="container my-5">
    <h2 class="mb-4 text-center">Registro de Auditoría (PostgreSQL)</h2>
    <p class="text-center text-muted">Usuario: **<%= nombre_us_session %>** | Perfil: **<%= perfil %>**</p>

    <%
        Conexion cn = null;
        Connection con = null;
        ResultSet rs = null;
        try {
            cn = new Conexion();
            con = cn.getConexion(); 
            
            if (con == null) {
                 out.println("<div class='alert alert-danger text-center shadow-sm'>ERROR: La conexión a la base de datos es nula. Revise 'Conexion.java'.</div>");
            } else {
                // Selecciona los campos clave de la tabla de auditoría, ordenados por fecha descendente
                String sql = "SELECT id_aud, tabla_aud, operacion_aud, valoranterior_aud, valornuevo_aud, fecha_aud, usuario_aud " +
                             "FROM auditoria.tb_auditoria " +
                             "ORDER BY id_aud DESC LIMIT 100"; // Muestra los últimos 100 registros

                rs = con.createStatement().executeQuery(sql);

                if (!rs.isBeforeFirst()) {
    %>
        <div class="alert alert-warning text-center shadow-sm">No hay registros de auditoría.</div>
    <%
                } else {
    %>
        <div class="table-responsive">
            <table class="table table-striped table-bordered shadow text-center align-middle small">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Fecha</th>
                        <th>Usuario DB</th>
                        <th>Tabla</th>
                        <th>Operación</th>
                        <th>Valor Anterior</th>
                        <th>Valor Nuevo</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    while (rs.next()) {
                        String operacion = rs.getString("operacion_aud");
                        String cssClass = "";
                        String operacionCompleta = "";
                        
                        // Determinar color y nombre de la operación
                        if ("I".equals(operacion)) {
                            cssClass = "op-I";
                            operacionCompleta = "INSERTAR";
                        } else if ("U".equals(operacion)) {
                            cssClass = "op-U";
                            operacionCompleta = "ACTUALIZAR";
                        } else if ("D".equals(operacion)) {
                            cssClass = "op-D";
                            operacionCompleta = "ELIMINAR";
                        } else if ("L".equals(operacion)) { // NUEVO: Lógica para Login
                            cssClass = "op-L";
                            operacionCompleta = "LOGIN"; 
                        }
                %>
                    <tr>
                        <td><%= rs.getInt("id_aud") %></td>
                        <td><%= dateFormat.format(rs.getTimestamp("fecha_aud")) %></td>
                        <td><%= rs.getString("usuario_aud") %></td>
                        <td><%= rs.getString("tabla_aud") %></td>
                        <td class="<%= cssClass %>"><%= operacionCompleta %></td>
                        <td class="text-start"><%= rs.getString("valoranterior_aud") %></td>
                        <td class="text-start"><%= rs.getString("valornuevo_aud") %></td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    <% } } } catch (Exception e) {
        out.println("<div class='alert alert-danger text-center'>Error al cargar la Bitácora: " + e.getMessage() + "</div>");
    } finally {
        try { if (rs != null) rs.close(); if (con != null) con.close(); } catch (SQLException ex) {}
    } %>
</main>

<footer>
    <ul class="list-inline m-0">
        <li class="list-inline-item"><a href="#">Facebook</a></li>
        <li class="list-inline-item"><a href="#">Instagram</a></li>
        <li class="list-inline-item"><a href="#">TikTok</a></li>
    </ul>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>