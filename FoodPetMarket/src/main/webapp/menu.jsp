<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // --- Verificamos si hay sesión activa ---
    Integer id_per = (Integer) session.getAttribute("id_per");
    String nombre = (String) session.getAttribute("nombre_us");
    String hora = (String) session.getAttribute("hora_login");

    if (id_per == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // --- Determinamos el tipo de perfil ---
    String perfil = "";
    if (id_per == 1) perfil = "Administrador";
    else if (id_per == 2) perfil = "Empleado";
    else if (id_per == 3) perfil = "Cliente";
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Menú Principal - Pet's Food Market</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Estilos personalizados -->
    <link href="css/estilos.css" rel="stylesheet" type="text/css">

    <style>
        header {
            background-color: #f04842;
            color: #fff;
        }
        nav {
            background-color: #f6eee0;
            border-bottom: 2px solid black;
        }
        nav a {
            color: #322f3e;
            font-weight: bold;
            text-decoration: none;
            transition: color 0.3s;
        }
        nav a:hover {
            color: #ffd700;
        }
        footer {
            background-color: #1e1e2f;
            color: #fff;
        }
        footer a {
            color: #fff;
            text-decoration: none;
        }
        footer a:hover {
            color: #ffd700;
        }
        .btn-primary {
            background-color: #f04842;
            border: none;
        }
        .btn-primary:hover {
            background-color: #d93c36;
        }
        .btn-secondary {
            background-color: #322f3e;
            border: none;
        }
        .btn-secondary:hover {
            background-color: #444058;
        }
        .btn-danger {
            background-color: #b3201a;
            border: none;
        }
        .btn-danger:hover {
            background-color: #911a15;
        }
    </style>
</head>

<body>
<main>
    <!-- ENCABEZADO -->
    <header class="d-flex align-items-center justify-content-between p-3">
        <div class="d-flex align-items-center">
            <img src="Iconos/logo.png" alt="Logo de la empresa" width="80" height="80" class="me-3">
            <h1 class="m-0">FOOD PET MARKET</h1>
        </div>

        <!-- Indicador de sesión -->
        <div class="text-end">
            <p class="m-0 fw-bold text-warning">👋 Usuario logueado</p>
            <p class="m-0"><strong><%= nombre %></strong></p>
            <p class="m-0 small text-light"><%= perfil %> | Inició a las <%= hora %></p>
        </div>
    </header>

    <!-- MENÚ DE NAVEGACIÓN -->
    <nav class="d-flex justify-content-center gap-4 py-3">
        <a href="index.jsp"><i class="bi bi-house-door-fill me-1"></i>Inicio</a>

        <% if (id_per == 1) { %>
            <a href="usuarios.jsp"><i class="bi bi-people-fill me-1"></i>Usuarios</a>
            <a href="productos.jsp"><i class="bi bi-box-seam me-1"></i>Productos</a>
            <a href="bitacora.jsp"><i class="bi bi-journal-text me-1"></i>Bitácora</a>
        <% } else if (id_per == 2) { %>
            <a href="administracionProductos.jsp"><i class="bi bi-box-seam me-1"></i>Productos</a>
        <% } else if (id_per == 3) { %>
    		<a href="perfilCliente.jsp"><i class="bi bi-person-circle me-1"></i>Mi Perfil</a>
    		<a href="servicios.jsp"><i class="bi bi-heart-pulse me-1"></i>Servicios</a>
    		<a href="carrito.jsp"><i class="bi bi-cart4 me-1"></i>Carrito</a>
		<% } %>


        <a href="cerrarSesion.jsp" class="text-danger">
            <i class="bi bi-box-arrow-right me-1"></i>Salir
        </a>
    </nav>

    <!-- CONTENIDO PRINCIPAL -->
    <div class="container mt-4 mb-5">
        <div class="card shadow-lg p-4 rounded-4">
            <h2 class="text-center" style="color:#f04842;">Bienvenido, <%= nombre %> 🐾</h2>
            <p class="text-center text-muted">Perfil: <strong><%= perfil %></strong></p>
            <p class="text-center text-muted mb-4">Hora de acceso: <%= hora %></p>
            <hr>

            <div class="d-flex flex-column align-items-center gap-3">
                <% if (id_per == 1) { %>
                    <a href="usuarios.jsp" class="btn btn-primary w-50">
                        <i class="bi bi-people-fill me-2"></i>Gestionar Usuarios
                    </a>
                    <a href="administracionProductos.jsp" class="btn btn-secondary w-50">
                        <i class="bi bi-box-seam me-2"></i>Gestionar Productos
                    </a>
                    <a href="bitacora.jsp" class="btn btn-secondary w-50">
                        <i class="bi bi-journal-text me-2"></i>Ver Bitácora
                    </a>
                <% } else if (id_per == 2) { %>
                    <a href="administracionProductos.jsp" class="btn btn-primary w-50">
                        <i class="bi bi-box-seam me-2"></i>Gestionar Productos
                    </a>
                <% } else if (id_per == 3) { %>
                    <a href="carrito.jsp" class="btn btn-primary w-50">
                        <i class="bi bi-cart4 me-2"></i>Ir al Carrito
                    </a>
                <% } %>

                <a href="cerrarSesion.jsp" class="btn btn-danger w-50">
                    <i class="bi bi-door-closed me-2"></i>Cerrar Sesión
                </a>
            </div>
        </div>

        <!-- Modelo 3D opcional -->
        <div id="floating-mascot-container" class="mt-5 text-center">
            <div class="welcome-message-bubble mb-3">
                🐶 ¡Hola <%= nombre %>! Nos alegra verte en tu cuenta.
            </div>
            <model-viewer 
                src="Imagenes/free_toon_shiba_inu_3d_model.glb" 
                alt="Shiba Inu 3D Flotante"
                auto-rotate 
                camera-controls 
                ar 
                shadow-intensity="1" 
                exposure="1"
                style="width: 200px; height: 200px;">
            </model-viewer>
        </div>
    </div>

    <!-- PIE DE PÁGINA -->
    <footer class="text-center py-3">
        <ul class="list-inline m-0">
            <li class="list-inline-item"><a href="https://www.facebook.com/share/1KYn8KJUXT/">Facebook</a></li>
            <li class="list-inline-item"><a href="https://www.instagram.com/moshb4u">Instagram</a></li>
            <li class="list-inline-item"><a href="https://www.tiktok.com/@marco_4u0">TikTok</a></li>
        </ul>
    </footer>
</main>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
