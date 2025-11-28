<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="user.Usuario" %>
<%@ page import="java.io.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Respuesta de Registro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="css/estilos.css" rel="stylesheet" type="text/css">
</head>
<body>
    <main>
        <header>
            <img src="Iconos/logo.png" alt="Logo de la empresa" width="80" height="80">
            <h1>FOOD PET MARKET</h1>
        </header>

        <nav>
            <a href="index.jsp" title="Ir a la página principal" style="display: flex; align-items: center; gap: 5px;">
                <img src="Iconos/pagina-principal.png" alt="Home Icon" width="20" height="20"> 
                Inicio
            </a>
            <a href="productos.jsp">Productos</a>
            <a href="servicios.jsp">Servicios</a>
            <a href="registro.jsp">Contacto</a>
        </nav>

        <div id="content" class="container my-5">
            <%
                // Permitir caracteres especiales (acentos, ñ, etc.)
                request.setCharacterEncoding("UTF-8");

                // Capturar los parámetros del formulario
                String nombre = request.getParameter("nombre");
                String cedula = request.getParameter("cedula");
                String fecha = request.getParameter("mFecha");
                String estadoCivil = request.getParameter("estadoCivil");
                String residencia = request.getParameter("residencia");
                String correo = request.getParameter("correo");
                String clave = request.getParameter("password");
                String colorFav = request.getParameter("colorFav");

                // Crear objeto Usuario
                Usuario nuevoUsuario = new Usuario();
                nuevoUsuario.setId_est(1); // estado activo
                nuevoUsuario.setNombre(nombre);
                nuevoUsuario.setCedula(cedula);
                nuevoUsuario.setCorreo(correo);
                nuevoUsuario.setClave(clave);

                // Insertar en la base de datos
                String resultado = nuevoUsuario.ingresarCliente();
            %>

            <div class="alert alert-success text-center" role="alert">
                <h4 class="alert-heading">
    <%= resultado.equalsIgnoreCase("Insercion correcta") ? "¡Registro Exitoso!" : "Ocurrió un problema al registrar" %>
</h4>

<p>
    <%= resultado.equalsIgnoreCase("Insercion correcta") 
        ? "Los siguientes datos se han registrado correctamente en el sistema:" 
        : "Verifique los datos ingresados o contacte con soporte técnico." %>
</p>

                <hr>
            </div>

            <div class="card shadow-sm p-4">
                <h5 class="card-title text-center" style="color: #f04842;">Datos del Nuevo Cliente</h5>
                <ul class="list-group list-group-flush mt-3">
                    <li class="list-group-item"><strong>Nombre Completo:</strong> <%= nombre %></li>
                    <li class="list-group-item"><strong>Cédula:</strong> <%= cedula %></li>
                    <li class="list-group-item"><strong>Fecha de Nacimiento:</strong> <%= fecha %></li>
                    <li class="list-group-item"><strong>Estado Civil:</strong> <%= estadoCivil %></li>
                    <li class="list-group-item"><strong>Lugar de Residencia:</strong> <%= residencia %></li>
                    <li class="list-group-item"><strong>Correo Electrónico:</strong> <%= correo %></li>
                    <li class="list-group-item text-muted small">
                        Contraseña encriptada para almacenamiento (no visible por seguridad).
                    </li>
                    <li class="list-group-item" style="color: <%= colorFav %>;">
                        <strong>Color Favorito:</strong>
                        <span style="background-color: <%= colorFav %>; padding: 2px 10px; border-radius: 5px; border: 1px solid #ccc;">&nbsp;</span> 
                        (<%= colorFav %>)
                    </li>
                    
                </ul>
            </div>

            <div class="text-center mt-4">
                <a href="registro.jsp" class="btn btn-primary" style="background-color: #f04842; border-color: #f04842;">Volver al Formulario</a>
                <a href="index.jsp" class="btn btn-secondary ms-2">Ir al Inicio</a>
            </div>
        </div>

        <footer>
            <ul>
                <li><a href="#">Facebook</a></li>
                <li><a href="#">Instagram</a></li>
                <li><a href="#">TikTok</a></li>
            </ul>
        </footer>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
