<%@ page import="java.sql.*" %>
<%@ page import="com.productos.datos.Conexion" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestión de Usuarios</title>

    <!-- Bootstrap -->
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
    </style>
</head>

<body>
<header class="d-flex align-items-center p-3 shadow-sm">
    <img src="Iconos/logo.png" alt="Logo de la empresa" width="70" height="70" class="me-3">
    <h1 class="flex-grow-1 m-0">FOOD PET MARKET</h1>
</header>

<nav class="d-flex justify-content-center py-3">
    <a href="menu.jsp"><i class="bi bi-house-door-fill me-1"></i> Menú Principal</a>
    <a href="productos.jsp"><i class="bi bi-box-seam me-1"></i> Productos</a>
    <a href="servicios.jsp"><i class="bi bi-bag-heart-fill me-1"></i> Servicios</a>
    <a href="cerrarSesion.jsp"><i class="bi bi-door-closed me-1"></i> Cerrar Sesión</a>
</nav>

<main class="container my-5">
    <h2 class="mb-4 text-center">Gestión de Usuarios</h2>

    <%
        Conexion cn = new Conexion();
        Connection con = cn.getConexion();
        ResultSet rs = null;

        try {
            String sql = "SELECT id_us, nombre_us, correo_us, id_est FROM tb_usuario ORDER BY id_us";
            PreparedStatement ps = con.prepareStatement(sql);
            rs = ps.executeQuery();

            if (!rs.isBeforeFirst()) {
    %>
        <div class="alert alert-warning text-center shadow-sm">No hay usuarios registrados.</div>
    <%
            } else {
    %>
        <div class="table-responsive">
            <table class="table table-striped table-bordered shadow text-center align-middle">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Nombre</th>
                        <th>Correo</th>
                        <th>Estado Civil</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        int i = 1;
                        while (rs.next()) {
                            int id = rs.getInt("id_us");
                            String nombre = rs.getString("nombre_us");
                            String correo = rs.getString("correo_us");
                            int idEst = rs.getInt("id_est");

                            String estadoCivil = switch (idEst) {
                                case 1 -> "Soltero";
                                case 2 -> "Casado";
                                case 3 -> "Divorciado";
                                case 4 -> "Unión libre";
                                default -> "No especificado";
                            };
                    %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><%= nombre %></td>
                        <td><%= correo %></td>
                        <td><%= estadoCivil %></td>
                        <td>
                            <!-- Botón Editar -->
                            <button 
                                class="btn-icon"
                                data-bs-toggle="modal"
                                data-bs-target="#editarModal"
                                data-id="<%= id %>"
                                data-nombre="<%= nombre %>"
                                data-correo="<%= correo %>"
                                data-idest="<%= idEst %>"
                                title="Editar">
                                <i class="bi bi-pencil-square fs-5"></i>
                            </button>

                            <!-- Botón Eliminar -->
                            <form action="metodos.jsp" method="post" style="display:inline;" onsubmit="return confirm('¿Deseas eliminar este usuario?');">
                                <input type="hidden" name="accion" value="eliminar">
                                <input type="hidden" name="id" value="<%= id %>">
                                <button class="btn-icon" title="Eliminar"><i class="bi bi-trash3 fs-5"></i></button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    <%
            }
        } catch (Exception e) {
            out.println("<div class='alert alert-danger text-center'>Error: " + e.getMessage() + "</div>");
        } finally {
            try { if (rs != null) rs.close(); if (con != null) con.close(); } catch (SQLException ex) {}
        }
    %>
</main>

<!-- Modal de Edición -->
<div class="modal fade" id="editarModal" tabindex="-1" aria-labelledby="editarModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <form action="metodos.jsp" method="post" class="modal-content">
      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title" id="editarModalLabel">Editar Usuario</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <input type="hidden" name="accion" value="editar">
        <input type="hidden" name="id" id="idEdit">

        <div class="mb-3">
          <label class="form-label">Nombre</label>
          <input type="text" class="form-control" name="nombre" id="nombreEdit" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Correo</label>
          <input type="email" class="form-control" name="correo" id="correoEdit" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Estado Civil</label>
          <select class="form-select" name="id_est" id="estadoEdit" required>
            <option value="1">Soltero</option>
            <option value="2">Casado</option>
            <option value="3">Divorciado</option>
            <option value="4">Unión libre</option>
          </select>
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
    <ul class="list-inline m-0">
        <li class="list-inline-item"><a href="#">Facebook</a></li>
        <li class="list-inline-item"><a href="#">Instagram</a></li>
        <li class="list-inline-item"><a href="#">TikTok</a></li>
    </ul>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const editarModal = document.getElementById('editarModal');
    editarModal.addEventListener('show.bs.modal', event => {
        const button = event.relatedTarget;
        const id = button.getAttribute('data-id');
        const nombre = button.getAttribute('data-nombre');
        const correo = button.getAttribute('data-correo');
        const idEst = button.getAttribute('data-idest');

        document.getElementById('idEdit').value = id;
        document.getElementById('nombreEdit').value = nombre;
        document.getElementById('correoEdit').value = correo;
        document.getElementById('estadoEdit').value = idEst;
    });
</script>
</body>
</html>
