<%@ page import="java.sql.*" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="com.productos.datos.Conexion" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    request.setCharacterEncoding("UTF-8");

    String accion = request.getParameter("accion");
    if (accion == null) {
        out.println("<script>alert('Acción no especificada'); history.back();</script>");
        return;
    }

    Conexion cn = new Conexion();
    Connection con = cn.getConexion();
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        // ====================================
        //   ACTUALIZAR INFORMACIÓN PERSONAL
        // ====================================
        if ("actualizarPerfil".equals(accion)) {
            int id_us = Integer.parseInt(request.getParameter("id_us"));
            String correo = request.getParameter("correo_us");
            int id_est = Integer.parseInt(request.getParameter("id_est"));

            String sql = "UPDATE tb_usuario SET correo_us = ?, id_est = ? WHERE id_us = ?";
            ps = con.prepareStatement(sql);
            ps.setString(1, correo);
            ps.setInt(2, id_est);
            ps.setInt(3, id_us);

            int filas = ps.executeUpdate();
            if (filas > 0) {
                String msg = URLEncoder.encode("Información actualizada correctamente.", "UTF-8");
                response.sendRedirect("perfilCliente.jsp?msg=" + msg + "&tipo=success");
            } else {
                String msg = URLEncoder.encode("No se pudo actualizar la información.", "UTF-8");
                response.sendRedirect("perfilCliente.jsp?msg=" + msg + "&tipo=error");
            }
        }

        // ====================================
        //   CAMBIAR CONTRASEÑA
        // ====================================
        else if ("cambiarPassword".equals(accion)) {
            int id_us = Integer.parseInt(request.getParameter("id_us"));
            String oldpass = request.getParameter("clave_actual");
            String newpass = request.getParameter("nueva_clave");
            String confpass = request.getParameter("confirmar_clave");

            if (newpass == null || confpass == null || oldpass == null) {
                String msg = URLEncoder.encode("Por favor completa todos los campos.", "UTF-8");
                response.sendRedirect("perfilCliente.jsp?msg=" + msg + "&tipo=error");
                return;
            }

            // Validar que las nuevas contraseñas coincidan
            if (!newpass.equals(confpass)) {
                String msg = URLEncoder.encode("Las contraseñas nuevas no coinciden.", "UTF-8");
                response.sendRedirect("perfilCliente.jsp?msg=" + msg + "&tipo=error");
                return;
            }

            // Verificar contraseña actual
            String sql = "SELECT clave_us FROM tb_usuario WHERE id_us = ?";
            ps = con.prepareStatement(sql);
            ps.setInt(1, id_us);
            rs = ps.executeQuery();

            if (rs.next()) {
                String claveBD = rs.getString("clave_us");

                if (!claveBD.equals(oldpass)) {
                    String msg = URLEncoder.encode("La contraseña actual no es correcta.", "UTF-8");
                    response.sendRedirect("perfilCliente.jsp?msg=" + msg + "&tipo=error");
                } else {
                    // Actualizar contraseña
                    sql = "UPDATE tb_usuario SET clave_us = ? WHERE id_us = ?";
                    ps = con.prepareStatement(sql);
                    ps.setString(1, newpass);
                    ps.setInt(2, id_us);

                    int filas = ps.executeUpdate();
                    if (filas > 0) {
                        String msg = URLEncoder.encode("Contraseña cambiada exitosamente.", "UTF-8");
                        response.sendRedirect("perfilCliente.jsp?msg=" + msg + "&tipo=success");
                    } else {
                        String msg = URLEncoder.encode("No se pudo cambiar la contraseña.", "UTF-8");
                        response.sendRedirect("perfilCliente.jsp?msg=" + msg + "&tipo=error");
                    }
                }
            } else {
                String msg = URLEncoder.encode("Usuario no encontrado.", "UTF-8");
                response.sendRedirect("perfilCliente.jsp?msg=" + msg + "&tipo=error");
            }
        }

    } catch (Exception e) {
        String msg = URLEncoder.encode("Error: " + e.getMessage(), "UTF-8");
        response.sendRedirect("perfilCliente.jsp?msg=" + msg + "&tipo=error");
    } finally {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (con != null) con.close();
        } catch (SQLException ex) {}
    }
%>
