<%@ page import="java.sql.*" %>
<%@ page import="com.productos.datos.Conexion" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // *** 1. Validar la Sesión y Obtener Datos ***
    Integer id_us_session = (Integer) session.getAttribute("id_us");
    Integer id_per_session = (Integer) session.getAttribute("id_per");
    String nombre_us_session = (String) session.getAttribute("nombre_us");
    
    if (id_per_session == null || (id_per_session != 1 && id_per_session != 2)) { 
        response.sendRedirect("login.jsp"); 
        return;
    }
    String perfil = (id_per_session == 1) ? "Administrador" : "Empleado"; 
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestión de Productos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background-color: #f9f9f9; color: #322f3e; }
        header { background-color: #f04842; color: white; }
        nav { background-color: #f6eee0; border-bottom: 2px solid black; }
        nav a { color: #322f3e; text-decoration: none; margin: 0 15px; font-weight: 500; }
        nav a:hover { color: #ffd700; }
        h2 { color: #f04842; font-weight: 700; }
        .table thead { background-color: #f6eee0; color: #322f3e; border-bottom: 3px solid #f04842; }
        .table-striped tbody tr:nth-of-type(odd) { background-color: #fff7f5; }
        .btn-icon { border: none; background: none; color: #f04842; }
        .btn-icon:hover { color: #b5322b; }
        footer { background-color: #1e1e2f; color: #fff; padding: 15px 0; text-align: center; }
        footer a { color: #fff; text-decoration: none; }
        footer a:hover { color: #ffd700; }
        .img-table { width: 50px; height: 50px; object-fit: cover; border-radius: 5px; }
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
    <% if (id_per_session == 1) { %>
        <a href="bitacora.jsp"><i class="bi bi-journal-text me-1"></i> Bitácora</a>
    <% } %>
</nav>

<main class="container my-5">
    <h2 class="mb-4 text-center">Gestión de Productos</h2>
    <p class="text-center text-muted">Usuario: **<%= nombre_us_session %>** | Perfil: **<%= perfil %>**</p>

    <form action="metodosProductos.jsp" method="post" enctype="multipart/form-data" class="card p-4 shadow-sm mb-5">
        <input type="hidden" name="accion" value="insertar">
        <div class="row g-3">
            <div class="col-md-3">
                <label class="form-label">Nombre del producto</label>
                <input type="text" class="form-control" name="nombre_pr" required>
            </div>
            <div class="col-md-2">
                <label class="form-label">Cantidad</label>
                <input type="number" class="form-control" name="cantidad_pr" required>
            </div>
            <div class="col-md-3">
                <label class="form-label">Precio ($)</label>
                <input type="number" step="0.01" class="form-control" name="precio_pr" required>
            </div>
            <div class="col-md-4">
                <label class="form-label">Categoría</label>
                <select class="form-select" name="id_cat" required>
                    <option value="">Seleccione...</option>
                    <option value="1">Alimentos</option>
                    <option value="2">Juguetes</option>
                    <option value="3">Accesorios</option>
                    <option value="4">Medicamentos</option>
                </select>
            </div>
            <div class="col-12">
                <label class="form-label">Imagen del producto</label>
                <input type="file" class="form-control" name="imagen_pr" accept="image/*">
            </div>
        </div>
        <div class="text-center mt-4">
            <button class="btn btn-danger px-5" type="submit"><i class="bi bi-plus-circle me-1"></i> Registrar Producto</button>
        </div>
    </form>

    <%
        Conexion cn = null;
        Connection con = null;
        ResultSet rs = null;
        try {
            cn = new Conexion();
            con = cn.getConexion(); 
            
            if (con == null) {
                 out.println("<div class='alert alert-danger text-center shadow-sm'>ERROR: La conexión a la base de datos es nula. Revise 'Conexion.java'.</div>");
            } else { // <-- LLAVE DE APERTURA (Else de con != null)
                String sql = "SELECT * FROM tb_producto ORDER BY id_pr";
                rs = con.createStatement().executeQuery(sql);

                if (!rs.isBeforeFirst()) {
    %>
        <div class="alert alert-warning text-center shadow-sm">No hay productos registrados.</div>
    <%
                } else { // <-- LLAVE DE APERTURA (Else de !rs.isBeforeFirst)
    %>
        <div class="table-responsive">
            <table class="table table-striped table-bordered shadow text-center align-middle">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Imagen</th> <th>Nombre</th>
                        <th>Cantidad</th>
                        <th>Precio</th>
                        <th>Categoría</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    int i = 1;
                    while (rs.next()) {
                        int id = rs.getInt("id_pr");
                        String nombre = rs.getString("nombre_pr");
                        int cantidad = rs.getInt("cantidad_pr");
                        double precio = rs.getDouble("precio_pr");
                        int cat = rs.getInt("id_cat");
                        
                        String rutaImagenDB = rs.getString("foto_pr");
                        String rutaLimpia = (rutaImagenDB != null) ? rutaImagenDB.trim() : "";
                        String rutaImagen = rutaLimpia.isEmpty() ? "Iconos/default.png" : rutaLimpia;


                        // INICIO DEL CÓDIGO CORREGIDO PARA JAVA < 14
                        String categoria;
                        switch (cat) { // Línea 145 (Corregida)
                            case 1:
                                categoria = "Alimentos";
                                break;
                            case 2:
                                categoria = "Juguetes";
                                break;
                            case 3:
                                categoria = "Accesorios";
                                break;
                            case 4:
                                categoria = "Medicamentos";
                                break;
                            default:
                                categoria = "Desconocido";
                                break;
                        }
                        // FIN DEL CÓDIGO CORREGIDO
                %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><img src="<%= rutaImagen %>" alt="Producto" class="img-table"></td>
                        <td><%= nombre %></td>
                        <td><%= cantidad %></td>
                        <td>$<%= String.format("%.2f", precio) %></td>
                        <td><%= categoria %></td>
                        <td>
                            <button 
                                class="btn-icon"
                                data-bs-toggle="modal"
                                data-bs-target="#editarModal"
                                data-id="<%= id %>"
                                data-nombre="<%= nombre %>"
                                data-cantidad="<%= cantidad %>"
                                data-precio="<%= precio %>"
                                data-cat="<%= cat %>"
                                data-imagen="<%= rutaLimpia %>" title="Editar">
                                <i class="bi bi-pencil-square fs-5"></i>
                            </button>

                            <form action="metodosProductos.jsp" method="post" style="display:inline;" onsubmit="return confirm('¿Deseas eliminar este producto?');">
                                <input type="hidden" name="accion" value="eliminar">
                                <input type="hidden" name="id_pr" value="<%= id %>">
                                <button class="btn-icon" title="Eliminar"><i class="bi bi-trash3 fs-5"></i></button>
                            </form>
                        </td>
                    </tr>
                <% } // <-- CIERRE DEL WHILE %>
                </tbody>
            </table>
        </div>
    <% } // <-- CIERRE DEL ELSE (!rs.isBeforeFirst) %>
    <% } // <-- CIERRE DEL ELSE (con != null) %> 
    <% } catch (Exception e) {
        out.println("<div class='alert alert-danger text-center'>Error al cargar productos (SQL/Runtime): " + e.getMessage() + "</div>");
    } finally {
        try { if (rs != null) rs.close(); if (con != null) con.close(); } catch (SQLException ex) {}
    } %>
</main>

<div class="modal fade" id="editarModal" tabindex="-1" aria-labelledby="editarModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <form action="metodosProductos.jsp" method="post" enctype="multipart/form-data" class="modal-content"> 
      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title" id="editarModalLabel">Editar Producto</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <input type="hidden" name="accion" value="actualizar">
        <input type="hidden" name="id_pr" id="idEdit">
        <input type="hidden" name="ruta_actual" id="rutaActualEdit"> 
        <div class="mb-3">
          <label class="form-label">Nombre</label>
          <input type="text" class="form-control" name="nombre_pr" id="nombreEdit" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Cantidad</label>
          <input type="number" class="form-control" name="cantidad_pr" id="cantidadEdit" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Precio</label>
          <input type="number" step="0.01" class="form-control" name="precio_pr" id="precioEdit" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Categoría</label>
          <select class="form-select" name="id_cat" id="catEdit" required>
            <option value="1">Alimentos</option>
            <option value="2">Juguetes</option>
            <option value="3">Accesorios</option>
            <option value="4">Medicamentos</option>
          </select>
        </div>
        <div class="mb-3">
          <label class="form-label">Nueva Imagen (Opcional)</label>
          <input type="file" class="form-control" name="imagen_pr_update" accept="image/*">
          <small class="form-text text-muted">Dejar vacío para mantener la imagen actual.</small>
        </div>
        <div class="text-center">
            <img id="imgPreviewEdit" src="" alt="Vista previa de imagen actual" class="img-table mb-2">
            <p id="rutaTextEdit" class="text-muted small"></p>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="submit" class="btn btn-danger">Guardar Cambios</button>
      </div>
    </form>
  </div>
</div>

<footer>
    <p>&copy; <%= java.time.Year.now().getValue() %> FOOD PET MARKET. Todos los derechos reservados.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const editarModal = document.getElementById('editarModal');
    editarModal.addEventListener('show.bs.modal', event => {
        const button = event.relatedTarget;
        const rutaImagen = button.getAttribute('data-imagen');
        
        document.getElementById('idEdit').value = button.getAttribute('data-id');
        document.getElementById('nombreEdit').value = button.getAttribute('data-nombre');
        document.getElementById('cantidadEdit').value = button.getAttribute('data-cantidad');
        document.getElementById('precioEdit').value = button.getAttribute('data-precio');
        document.getElementById('catEdit').value = button.getAttribute('data-cat');
        
        document.getElementById('rutaActualEdit').value = rutaImagen;
        document.getElementById('rutaTextEdit').textContent = 'Ruta: ' + (rutaImagen || 'Sin imagen');
        document.getElementById('imgPreviewEdit').src = rutaImagen || 'Iconos/default.png'; 
    });
</script>
</body>
</html>