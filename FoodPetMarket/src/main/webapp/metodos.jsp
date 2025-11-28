<%@ page import="java.sql.*" %>
<%@ page import="com.productos.datos.Conexion" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String accion = request.getParameter("accion");
    Conexion cn = new Conexion();
    Connection con = cn.getConexion();

    try {
        if ("eliminar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String sql = "DELETE FROM tb_usuario WHERE id_us = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            response.sendRedirect("usuarios.jsp");

        } else if ("editar".equals(accion)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String nombre = request.getParameter("nombre");
            String correo = request.getParameter("correo");
            int idEst = Integer.parseInt(request.getParameter("id_est"));

            String sql = "UPDATE tb_usuario SET nombre_us = ?, correo_us = ?, id_est = ? WHERE id_us = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setString(2, correo);
            ps.setInt(3, idEst);
            ps.setInt(4, id);
            ps.executeUpdate();

            response.sendRedirect("usuarios.jsp");
        }
    } catch (Exception e) {
        out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
    } finally {
        try { if (con != null) con.close(); } catch (SQLException ex) {}
    }
%>
