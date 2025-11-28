<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Iniciar Sesión - Pet's Food Market</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <link href="css/estilos.css" rel="stylesheet" type="text/css">
    
    <script type="module" src="https://unpkg.com/@google/model-viewer/dist/model-viewer.min.js"></script>
</head>
<body class="bg-light">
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
            
            <a href="login.jsp" title="Iniciar sesión" style="display: flex; align-items: center; gap: 5px;">
   			 <i class="bi bi-box-arrow-in-right"></i> Login
			</a>
        </nav>

        <div id="content" class="d-flex justify-content-center align-items-center">
            
            <div class="card shadow-lg p-4 align-self-center" style="max-width: 400px; width: 100%;">
                <h2 class="text-center mb-4">Iniciar Sesión</h2>
                <form action="validarLogin.jsp" method="post">
                    <div class="mb-3">
                        <label for="usuario" class="form-label">Usuario</label>
                        <input type="text" class="form-control" id="usuario" name="usuario" required>
                    </div>
                    <div class="mb-3">
                        <label for="contrasena" class="form-label">Contraseña</label>
                        <input type="password" class="form-control" id="contrasena" name="contrasena" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100">Entrar</button>
                </form>
            </div>
            
        </div>

        
    </main>
    
    <div id="floating-mascot-container">
        <div class="welcome-message-bubble">
            👋 ¡Bienvenido a Food Pet Market! Explora nuestros productos.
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
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>