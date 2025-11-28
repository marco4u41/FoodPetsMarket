<%@ page import="java.sql.*" %>
<%@ page import="com.productos.datos.Conexion" %>
<%@ page import="java.io.File" %> 
<%@ page import="java.util.List" %>
<%@ page import="org.apache.commons.fileupload.FileItem" %>
<%@ page import="org.apache.commons.fileupload.FileItemFactory" %>
<%@ page import="org.apache.commons.fileupload.disk.DiskFileItemFactory" %>
<%@ page import="org.apache.commons.fileupload.servlet.ServletFileUpload" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page pageEncoding="UTF-8"%>

<%
    // ===============================================
    // 1. OBTENER DATOS DE SESIÓN
    // ===============================================
    
    Integer id_us_session = (Integer) session.getAttribute("id_us");
    
    if (id_us_session == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ===============================================
    // 2. LÓGICA CRUD (Commons FileUpload)
    // ===============================================
    
    Conexion cn = new Conexion();
    Connection con = null;
    
    // Variables para capturar los datos del formulario 
    String accion = null;
    String nombre = null;
    int cantidad = 0;
    double precio = 0.0;
    int id_cat = 0;
    int id = 0;
    String rutaDB = "";
    String nombreUnico = null;
    String rutaActual = null; 
    
    try {
        con = cn.getConexion(); 
        
        boolean isMultipart = ServletFileUpload.isMultipartContent(request);
        
        if (isMultipart) {
            
            FileItemFactory factory = new DiskFileItemFactory();
            ServletFileUpload upload = new ServletFileUpload(factory);
            List<FileItem> items = upload.parseRequest(request);
            
            FileItem imagenFileItem = null; 
            FileItem imagenFileItemUpdate = null; 

            // 2. Iterar sobre los campos y extraer los valores
            for (FileItem item : items) {
                String fieldName = item.getFieldName();
                
                if (item.isFormField()) {
                    String fieldValue = item.getString("UTF-8"); 

                    if (fieldName.equals("accion")) {
                        accion = fieldValue;
                    } else if (fieldName.equals("nombre_pr")) {
                        nombre = fieldValue;
                    } else if (fieldName.equals("cantidad_pr") && !fieldValue.trim().isEmpty()) {
                        cantidad = Integer.parseInt(fieldValue);
                    } else if (fieldName.equals("precio_pr") && !fieldValue.trim().isEmpty()) {
                        precio = Double.parseDouble(fieldValue);
                    } else if (fieldName.equals("id_cat") && !fieldValue.trim().isEmpty()) {
                        id_cat = Integer.parseInt(fieldValue);
                    } else if (fieldName.equals("id_pr") && !fieldValue.trim().isEmpty()) {
                        id = Integer.parseInt(fieldValue);
                    } else if (fieldName.equals("ruta_actual")) {
                         rutaActual = fieldValue;
                    }
                } else {
                    if (fieldName.equals("imagen_pr") && item.getSize() > 0) {
                        imagenFileItem = item;
                    } else if (fieldName.equals("imagen_pr_update") && item.getSize() > 0) {
                        imagenFileItemUpdate = item;
                    }
                }
            }
            
            // --- LÓGICA DE INSERCIÓN ---
            if ("insertar".equals(accion)) {
                
                if (imagenFileItem != null) {
                    String fileName = imagenFileItem.getName();
                    String extension = fileName.substring(fileName.lastIndexOf('.'));
                    nombreUnico = "prod_" + System.currentTimeMillis() + extension;
                    
                    String uploadPath = request.getServletContext().getRealPath("/") + "Imagenes";
                    File fileSaveDir = new File(uploadPath);
                    if (!fileSaveDir.exists()) fileSaveDir.mkdirs();
                    
                    File file = new File(uploadPath + File.separator + nombreUnico);
                    imagenFileItem.write(file); 
                    
                    rutaDB = "Imagenes/" + nombreUnico;
                } else {
                    rutaDB = ""; 
                }
                
                String sql = "INSERT INTO tb_producto (nombre_pr, cantidad_pr, precio_pr, id_cat, foto_pr) VALUES (?, ?, ?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, nombre);
                ps.setInt(2, cantidad);
                ps.setDouble(3, precio);
                ps.setInt(4, id_cat);
                ps.setString(5, rutaDB); 
                ps.executeUpdate();
            } 
            
            // --- LÓGICA DE ACTUALIZACIÓN ---
            else if ("actualizar".equals(accion)) {
                
                String sql;
                
                if (imagenFileItemUpdate != null) {
                    if (rutaActual != null && !rutaActual.isEmpty()) {
                        String oldFilePath = request.getServletContext().getRealPath("/") + rutaActual;
                        File oldFile = new File(oldFilePath);
                        if (oldFile.exists() && !oldFile.isDirectory()) {
                            oldFile.delete(); 
                        }
                    }
                    
                    String fileName = imagenFileItemUpdate.getName();
                    String extension = fileName.substring(fileName.lastIndexOf('.'));
                    nombreUnico = "prod_" + System.currentTimeMillis() + extension;
                    
                    String uploadPath = request.getServletContext().getRealPath("/") + "Imagenes";
                    File fileSaveDir = new File(uploadPath);
                    if (!fileSaveDir.exists()) fileSaveDir.mkdirs();
                    
                    File file = new File(uploadPath + File.separator + nombreUnico);
                    imagenFileItemUpdate.write(file);
                    rutaDB = "Imagenes/" + nombreUnico;
                    
                    sql = "UPDATE tb_producto SET nombre_pr=?, cantidad_pr=?, precio_pr=?, id_cat=?, foto_pr=? WHERE id_pr=?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, nombre);
                    ps.setInt(2, cantidad);
                    ps.setDouble(3, precio);
                    ps.setInt(4, id_cat);
                    ps.setString(5, rutaDB); 
                    ps.setInt(6, id);
                    ps.executeUpdate();

                } else {
                    sql = "UPDATE tb_producto SET nombre_pr=?, cantidad_pr=?, precio_pr=?, id_cat=? WHERE id_pr=?";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, nombre);
                    ps.setInt(2, cantidad);
                    ps.setDouble(3, precio);
                    ps.setInt(4, id_cat);
                    ps.setInt(5, id);
                    ps.executeUpdate();
                }
            }
            
        } 
        
        // --- LÓGICA PARA PETICIONES NO MULTIPART (ELIMINAR) ---
        else {
            accion = request.getParameter("accion");
            
            if ("eliminar".equals(accion)) {
                id = Integer.parseInt(request.getParameter("id_pr"));
                
                // 1. Obtener la ruta de la foto antes de eliminar
                String sqlSelect = "SELECT foto_pr FROM tb_producto WHERE id_pr=?";
                PreparedStatement psSelect = con.prepareStatement(sqlSelect);
                psSelect.setInt(1, id);
                ResultSet rs = psSelect.executeQuery();
                String rutaAEliminar = null;
                if (rs.next()) {
                    rutaAEliminar = rs.getString("foto_pr");
                }
                rs.close();
                
                // 2. Eliminar el registro
                String sqlDelete = "DELETE FROM tb_producto WHERE id_pr=?";
                PreparedStatement psDelete = con.prepareStatement(sqlDelete);
                psDelete.setInt(1, id);
                psDelete.executeUpdate();
                
                // 3. Eliminar el archivo físico (si existe)
                if (rutaAEliminar != null && !rutaAEliminar.trim().isEmpty()) {
                    String oldFilePath = request.getServletContext().getRealPath("/") + rutaAEliminar.trim();
                    File oldFile = new File(oldFilePath);
                    if (oldFile.exists() && !oldFile.isDirectory()) {
                        oldFile.delete(); 
                    }
                }
            } else {
                 response.sendRedirect("administracionProductos.jsp"); 
                 return;
            }
        }
        
        // Redirección Final
        response.sendRedirect("administracionProductos.jsp"); 

    } catch (Exception e) {
        // Manejo de Fallo
        out.println("<p style='color:red;'>Error al procesar la acción de producto: " + e.getMessage() + "</p>");
        
    } finally {
        try { if (con != null) con.close(); } catch (SQLException ex) {}
    }
%>