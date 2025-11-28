<%@ page import="java.sql.*" %>
<%@ page import="com.productos.datos.Conexion" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String correo = request.getParameter("usuario");
    String clave = request.getParameter("contrasena");

    Conexion cn = new Conexion();
    Connection con = null;
    ResultSet rs = null;
    
    // Variables para almacenar datos
    int idUsuario = 0;
    String nombreUsuario = "";
    int idPerfil = 0;
    String perfilString = "";
    String horaLogin = "";

    try {
        con = cn.getConexion();
        if (con != null) {
            String sql = "SELECT id_us, nombre_us, id_per FROM tb_usuario WHERE correo_us = ? AND clave_us = ?";
            
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, correo);
            ps.setString(2, clave);
            rs = ps.executeQuery();

            if (rs.next()) {
                // 1. Obtener y almacenar datos del usuario
                idUsuario = rs.getInt("id_us");
                nombreUsuario = rs.getString("nombre_us");
                idPerfil = rs.getInt("id_per"); 
                
                // 2. Determinar perfil
                if (idPerfil == 1) perfilString = "Administrador";
                else if (idPerfil == 2) perfilString = "Empleado";
                else if (idPerfil == 3) perfilString = "Cliente";
                
                // 3. Crear formato de hora
                SimpleDateFormat sdf = new SimpleDateFormat("HH:mm:ss");
                horaLogin = sdf.format(new java.util.Date());

                // 4. GUARDAR DATOS EN SESIÓN
                session.setAttribute("id_us", idUsuario);
                session.setAttribute("nombre_us", nombreUsuario);
                session.setAttribute("id_per", idPerfil);
                session.setAttribute("hora_login", horaLogin);
                
                
                // 5. MIGRACIÓN: REGISTRAR LOGIN EN auditoria.tb_auditoria
                
                String sqlLoginAudit = "INSERT INTO auditoria.tb_auditoria (tabla_aud, operacion_aud, valornuevo_aud, fecha_aud, usuario_aud) " +
                                       "VALUES (?, ?, ?, now(), ?)";

                PreparedStatement psAudit = null;
                try {
                    psAudit = con.prepareStatement(sqlLoginAudit);
                    psAudit.setString(1, "tb_usuario"); 
                    psAudit.setString(2, "L"); // Código de Operación: L de Login
                    
                    // Detalle del evento para VALORNUEVO_AUD
                    String log_info = String.format("ID:%d - %s (Perfil: %s)", 
                                                    idUsuario, 
                                                    nombreUsuario, 
                                                    perfilString);
                    
                    psAudit.setString(3, log_info); 
                    psAudit.setString(4, nombreUsuario); // Usuario de la aplicación
                    
                    psAudit.executeUpdate();
                } catch (SQLException e) {
                    // Loguear el error sin detener el login principal
                    System.err.println("Error al registrar Login en auditoría: " + e.getMessage());
                } finally {
                    if (psAudit != null) { psAudit.close(); }
                }
                
                
                // 6. Redirigir al menú principal
                response.sendRedirect("menu.jsp");
            } else {
%>
                <script>
                    alert("Correo o contraseña incorrectos");
                    window.location.href = "login.jsp";
                </script>
<%
            }
        } else {
            out.println("<p style='color:red;'>Error al conectar con la base de datos.</p>");
        }
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error grave en el sistema de login: " + e.getMessage() + "</p>");
        e.printStackTrace();
    } finally {
        try {
            if (rs != null) rs.close();
            if (con != null) con.close();
        } catch (SQLException ex) {}
    }
%>