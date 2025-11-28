<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Detectar sesión activa
    Integer id_us = (Integer) session.getAttribute("id_us");
    String nombre_us = (String) session.getAttribute("nombre_us");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pet's Food Market</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Model Viewer -->
    <script type="module" src="https://unpkg.com/@google/model-viewer/dist/model-viewer.min.js"></script>

    <!-- Estilos personalizados -->
    <link href="css/estilos.css" rel="stylesheet" type="text/css">
</head>
<body>
    <main>
        <!-- ENCABEZADO -->
        <header>
            <img src="Iconos/logo.png" alt="Logo de la empresa" width="80" height="80">
            <h1>FOOD PET MARKET</h1>
        </header>

        <!-- MENÚ DE NAVEGACIÓN -->
        <nav>
            <a href="index.jsp" title="Ir a la página principal" style="display: flex; align-items: center; gap: 5px;">
                <img src="Iconos/pagina-principal.png" alt="Home Icon" width="20" height="20"> 
                Inicio
            </a>
            <a href="productos.jsp">Productos</a>
            <a href="servicios.jsp">Servicios</a>

            <% if (id_us == null) { %>
                <!-- 🔸 Usuario no logueado -->
                <a href="registro.jsp">Contacto</a>
                <a href="login.jsp" title="Iniciar sesión" style="display: flex; align-items: center; gap: 5px;">
                    <i class="bi bi-box-arrow-in-right"></i> Login
                </a>
            <% } else { %>
                <!-- 🔹 Usuario logueado -->
                <a href="perfilCliente.jsp" title="Ver perfil" style="display: flex; align-items: center; gap: 5px;">
                    <i class="bi bi-person-circle"></i> Mi Perfil
                </a>
                <a href="cerrarSesion.jsp" title="Cerrar sesión" style="display: flex; align-items: center; gap: 5px;">
                    <i class="bi bi-box-arrow-right"></i> Cerrar Sesión
                </a>
            <% } %>
        </nav>

        <!-- CONTENIDO PRINCIPAL -->
        <div id="content">
            <section>
                <article>
                    <h2>Nuestra misión</h2>
                    <p>
                        Nuestra misión es mejorar la calidad de vida de las mascotas y fortalecer el vínculo con sus familias, ofreciendo productos, 
                        alimentos y servicios de la más alta calidad. Promovemos el bienestar animal a través de una atención personalizada, 
                        asesoramiento responsable y un compromiso constante con la salud, felicidad y cuidado integral de cada mascota.
                    </p>
                    <img src="Imagenes/gr.jpg" alt="Imagen de misión" width="400" height="250">
                </article>

                <!-- CARRUSEL -->
                <div id="carouselExampleIndicators" class="carousel slide mt-4" data-bs-ride="carousel">
                    <div class="carousel-indicators">
                        <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active"></button>
                        <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1"></button>
                        <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2"></button>
                    </div>

                    <div class="carousel-inner">
                        <div class="carousel-item active">
                            <img src="Imagenes/catfood.jpg" class="d-block w-100 rounded" alt="Mascota feliz 1">
                        </div>
                        <div class="carousel-item">
                            <img src="Imagenes/petbag.png" class="d-block w-100 rounded" alt="Mascota feliz 2">
                        </div>
                        <div class="carousel-item">
                            <img src="Imagenes/petbed.png" class="d-block w-100 rounded" alt="Mascota feliz 3">
                        </div>
                    </div>

                    <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon"></span>
                        <span class="visually-hidden">Anterior</span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
                        <span class="carousel-control-next-icon"></span>
                        <span class="visually-hidden">Siguiente</span>
                    </button>
                </div>

                <!-- MAPA -->
                <article>
                    <iframe src="https://www.google.com/maps/d/embed?mid=1tFthg47JLB3bCu7LLgCVI46KPXCD9iI&ehbc=2E312F"
                            width="640" height="480"></iframe>
                </article>
            </section>

            <aside>
                <article class="welcome-developers">
                    <h3>Conoce a los desarrolladores</h3>
                    <p>Explora nuestros perfiles de LinkedIn y GitHub para saber más sobre nosotros.</p>
                    <div class="social-icons-center">
                        <a href="https://www.linkedin.com/in/marco-espinosa-5278bb38a" target="_blank" title="LinkedIn">
                            <img src="Iconos/linkedin.png" alt="LinkedIn" class="social-icon" width="50" height="50">
                        </a>
                        <a href="https://github.com/marco4u41" target="_blank" title="GitHub">
                            <img src="Iconos/github.png" alt="GitHub" class="social-icon" width="50" height="50">
                        </a>
                    </div>
                </article>
            </aside>
        </div>

        <!-- PIE DE PÁGINA -->
        <footer>
            <ul>
                <li><a href="https://www.facebook.com/share/1KYn8KJUXT/">Facebook</a></li>
                <li><a href="https://www.instagram.com/moshb4u?igsh=M3VkdDEwYzd6YTlm">Instagram</a></li>
                <li><a href="https://www.tiktok.com/@marco_4u0?_t=ZM-90tz16TDWjz&_r=1">TikTok</a></li>
            </ul>
        </footer>
    </main>

    <!-- MASCOTA FLOTANTE -->
    <div id="floating-mascot-container">
        <div class="welcome-message-bubble">
            <% if (id_us != null) { %>
                👋 ¡Hola <%= nombre_us %>! Bienvenido nuevamente a Food Pet Market.
            <% } else { %>
                👋 ¡Bienvenido a Food Pet Market! Explora nuestros productos.
            <% } %>
        </div>
        <div class="modelo-3d-avatar-fixed">
            <model-viewer 
                src="Imagenes/free_toon_shiba_inu_3d_model.glb" 
                alt="Shiba Inu 3D Flotante" 
                auto-rotate 
                camera-controls 
                ar 
                shadow-intensity="1" 
                exposure="1">
            </model-viewer>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
