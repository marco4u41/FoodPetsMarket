<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Servicios - Pet’s Food Market (Experiencia 3D WASD)</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <script src="https://aframe.io/releases/1.5.0/aframe.min.js"></script>

    <style>
        html, body {
            margin: 0;
            padding: 0;
            height: 100%;
            overflow: hidden; 
            font-family: Arial, sans-serif;
        }

        main {
            height: 100vh;
            width: 100vw;
            position: relative;
        }

        /* Barra superior flotante */
        .overlay-menu {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            background: rgba(0, 0, 0, 0.5);
            color: white;
            text-align: center;
            padding: 10px;
            z-index: 100; 
        }

        .overlay-menu a {
            color: #fff;
            font-weight: bold;
            margin: 0 10px;
            text-decoration: none;
        }

        .overlay-menu a:hover {
            color: yellow;
        }

        /* Escena 3D de A-Frame */
        a-scene {
            width: 100%;
            height: 100%;
            display: block;
            background-color: #000;
        }
        
        /* Hotspots (anuncios 3D) - Estilo para las esferas de A-Frame */
        .Hotspot {
            background: rgba(255, 100, 0, 0.85); 
            border: 2px solid #fff;
            border-radius: 50%;
            width: 35px; 
            height: 35px;
            cursor: pointer;
            box-shadow: 0 0 10px rgba(255, 100, 0, 0.8);
            transition: transform 0.3s ease;
        }

        /* Texto emergente - MODIFICADO PARA SER MÁS GRANDE */
        .info-popup {
            position: absolute;
            bottom: 70px;
            left: 50%;
            transform: translateX(-50%);
            background: rgba(255,255,255,0.98); 
            color: #333;
            border-radius: 15px;
            padding: 20px;
            max-width: 450px; 
            min-height: 200px; 
            box-shadow: 0 5px 20px rgba(0,0,0,0.4);
            display: none;
            text-align: center;
            z-index: 200; 
            /* Flexbox para centrar y organizar el contenido */
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }
        
        /* Estilo para la imagen del popup - MODIFICADO para dimensiones fijas */
        #popup-image {
            /* Dimensiones fijas para que todas las imágenes ocupen el mismo espacio */
            width: 150px; 
            height: 150px; 
            
            margin-bottom: 15px;
            border-radius: 50%; /* Opcional: para que las imágenes sean circulares */
            border: 3px solid #f04842; /* Opcional: añadir un borde para resaltarlas */
            
            /* Asegura que la imagen no se distorsione, sino que se recorte para llenar el espacio */
            object-fit: cover; 
            
            /* Mantiene la transición suave */
            transition: opacity 0.3s ease;
        }

        .info-popup h4 {
            color: #f04842;
            font-weight: bold;
            margin-bottom: 10px; 
        }

        .info-popup p {
            margin: 0;
            font-size: 1rem; 
        }
    </style>
</head>

<body>
    <main>
        <div class="overlay-menu">
            <a href="index.jsp" title="Ir a la página principal" style="display: flex; align-items: center; gap: 5px;">
                <img src="Iconos/pagina-principal.png" alt="Home Icon" width="20" height="20"> 
                Inicio
            </a>
            <a href="productos.jsp">Productos</a>
            <a href="servicios.jsp">Servicios</a>
            <a href="registro.jsp">Contacto</a>
        </div>

        <a-scene embedded vr-mode-ui="enabled: false">
            <a-entity
                gltf-model="Imagenes/hospital_waiting_room.glb"
                position="0 0 0"
                scale="1 1 1">
            </a-entity>

            <a-entity 
                camera 
                look-controls 
                wasd-controls="acceleration: 100; fly: false;" 
                position="0 1.6 0">
                
                <a-cursor color="#F04842" raycaster-enabled="true"></a-cursor>
            </a-entity>
            
            
            <a-sphere id="hotspot-1" 
                class="Hotspot" 
                radius="0.1" 
                color="#fa445f" 
                position="1 1 -1" 
                data-servicio="Venta de Productos">
            </a-sphere>

            <a-sphere id="hotspot-2" 
                class="Hotspot" 
                radius="0.1" 
                color="#5550ec" 
                position="-1 1 0" 
                data-servicio="Asesoría Nutricional">
            </a-sphere>

            <a-sphere id="hotspot-3" 
                class="Hotspot" 
                radius="0.1" 
                color="#a1f52d" 
                position="0 1 1.5" 
                data-servicio="Asistencia y Cuidado">
            </a-sphere>
            
            
            <a-entity light="type: ambient; color: #BBB; intensity: 0.5;"></a-entity>
            <a-entity light="type: directional; color: #FFF; intensity: 0.8;" position="-0.5 1 1"></a-entity>
        </a-scene>

        <div id="info-popup" class="info-popup">
            <img id="popup-image" src="" alt="Imagen del Servicio" style="display: none;"> <h4 id="popup-title"></h4>
            <p id="popup-text"></p>
        </div>
    </main>

    <script>
        document.querySelector('a-scene').addEventListener('loaded', function () {
            
            const popup = document.getElementById('info-popup');
            const image = document.getElementById('popup-image'); 
            const title = document.getElementById('popup-title');
            const text = document.getElementById('popup-text');

            function mostrarInfo(servicio) {
                // Ocultar la imagen por defecto
                image.style.display = 'none';
                image.src = ''; 
                
                // NOTA: Asegúrate de que todas estas rutas son correctas y los archivos existen.
                // Recuerda que la imagen de Asistencia y Cuidado ahora usa .png
                
                switch(servicio) {
                    case 'Venta de Productos':
                        title.textContent = 'Venta de Productos para Mascotas 🐾';
                        text.textContent = 'Encuentra comida, juguetes, accesorios y artículos de higiene de las mejores marcas. ¡Todo lo que tu amigo necesita!';
                        image.src = 'Imagenes/SProduct.jpg'; 
                        break;
                    case 'Asesoría Nutricional':
                        title.textContent = 'Asesoría Nutricional 🥦';
                        text.textContent = 'Nuestros expertos te ayudan a diseñar una dieta balanceada y saludable para tu mascota, sea cual sea su edad o condición.';
                        image.src = 'Imagenes/SAsesoria.jpg'; 
                        break;
                    case 'Asistencia y Cuidado':
                        title.textContent = 'Asistencia y Cuidado 🐶';
                        text.textContent = 'Ofrecemos servicios de guardería, baño, paseo y atención integral para tus mascotas con el mayor cariño.';
                        image.src = 'Imagenes/SCuidado.png'; 
                        break;
                    default:
                        title.textContent = 'Servicio Desconocido';
                        text.textContent = 'No se encontró información para este servicio.';
                        break;
                }
                
                // Mostrar la imagen solo si se le asignó una fuente (src)
                // Se modificó la validación para incluir .jpg y .png (la de cuidado)
                if (image.src && (image.src.endsWith('.jpg') || image.src.endsWith('.png'))) { 
                    image.style.display = 'block';
                }

                // Mostrar el popup
                popup.style.display = 'flex'; 
                
                // Se oculta después de 7s
                setTimeout(() => popup.style.display = 'none', 7000); 
            }
            
            // 1. Seleccionar todos los hotspots
            const hotspots = document.querySelectorAll('a-sphere[data-servicio]');
            
            // 2. Asignar el listener de clic a cada hotspot de A-Frame
            hotspots.forEach(hotspot => {
                hotspot.addEventListener('click', function(e) {
                    // Obtener el atributo data-servicio
                    const servicio = e.currentTarget.getAttribute('data-servicio');
                    mostrarInfo(servicio);
                });
            });
        });
    </script>
</body>
</html>