<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro de Cliente - Pet's Food Market</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <script type="module" src="https://unpkg.com/@google/model-viewer/dist/model-viewer.min.js"></script>
    
    <script src="js/recuperar.js"></script>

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

        <div id="content">
            <section class="container my-5">
                <h2 class="text-center mb-4" style="color: #f04842; font-weight: bold;">Registro de Nuevo Cliente 🐾</h2>
                <p class="text-center mb-5 text-muted">Datos obligatorios: La cédula y contraseña requieren validación estricta (Ecuador).</p>

                <form id="registroForm" class="row g-3 p-4 bg-light rounded shadow-sm" 
                      action="respuesta.jsp" 
                      method="POST" 
                      onsubmit="return validarFormulario(event);" novalidate>
                    
                    <div class="col-md-6">
                        <label for="nombre" class="form-label">Nombre Completo</label>
                        <input type="text" class="form-control" id="nombre" name="nombre" placeholder="Ej: Juan Pérez" required pattern="[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]{3,}" title="Solo se permiten letras y espacios.">
                        <div class="invalid-feedback">
                            Ingrese un nombre válido (solo letras y espacios, mín. 3 caracteres).
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="cedula" class="form-label">Cédula Ecuatoriana (10 dígitos)</label>
                        <input type="text" class="form-control" id="cedula" name="cedula" placeholder="Ej: 1705000000" pattern="\d{10}" maxlength="10" required>
                        <div id="cedula-feedback" class="invalid-feedback">
                            La cédula ingresada no es válida para Ecuador (formato/checksum).
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="nacimiento" class="form-label">Fecha de Nacimiento (Día, Mes y Año)</label>
                        <input type="date" class="form-control" id="nacimiento" name="mFecha" required>
                        <div class="invalid-feedback">Por favor, ingrese el día, mes y año de nacimiento.</div>
                    </div>
                    
                    <div class="col-md-6">
                        <label for="colorFav" class="form-label">Color Favorito</label>
                        <input type="color" class="form-control form-control-color" id="colorFav" name="colorFav" value="#f04842" title="Elija su color" required>
                        <div class="invalid-feedback">Por favor, elija un color.</div>
                    </div>
                    
                    <div class="col-md-6">
                        <label for="estadoCivil" class="form-label">Estado Civil</label>
                        <select class="form-select" id="estadoCivil" name="estadoCivil" required>
                            <option selected disabled value="">Seleccione...</option>
                            <option value="soltero">Soltero(a)</option>
                            <option value="casado">Casado(a)</option>
                            <option value="divorciado">Divorciado(a)</option>
                            <option value="union">Unión Libre</option>
                        </select>
                        <div class="invalid-feedback">Por favor, seleccione su estado civil.</div>
                    </div>

                    <div class="col-md-6">
                        <label for="residencia" class="form-label">Lugar de Residencia</label>
                        <select class="form-select" id="residencia" name="residencia" required>
                            <option selected disabled value="">Seleccione...</option>
                            <option value="norte">Norte</option>
                            <option value="centro">Centro</option>
                            <option value="sur">Sur</option>
                        </select>
                        <div class="invalid-feedback">Por favor, seleccione su lugar de residencia.</div>
                    </div>
                    
                    <div class="col-12">
                        <label for="correo" class="form-label">Correo Electrónico</label>
                        <input type="email" class="form-control" id="correo" name="correo" placeholder="ejemplo@dominio.com" required>
                        <div class="invalid-feedback">Ingrese un correo electrónico válido (ej: usuario@dominio.com).</div>
                    </div>
                    
                    <div class="col-12">
                        <label for="password" class="form-label">Contraseña</label>
                        <input type="password" class="form-control" id="password" name="password" required>
                        <div class="form-text">Debe tener al menos 8 caracteres, incluyendo mayúsculas, minúsculas y un número.</div>
                        <div id="password-feedback" class="invalid-feedback">
                            La contraseña no cumple con los requisitos de seguridad.
                        </div>
                    </div>
                    
                    <!--<div class="col-12">
                        <label for="documento" class="form-label">Subir Foto (PNG) o Documento (PDF)</label>
                        <input class="form-control" type="file" id="documento" name="foto" accept=".png, .pdf" required>
                        <div class="invalid-feedback">
                            Por favor, suba un archivo PNG o PDF.
                        </div>
                    </div>-->

                    <div class="col-12 text-center mt-5">
                        <button class="btn btn-lg me-3" type="submit" style="background-color: #f04842; color: white;">Enviar Registro</button>
                        <input class="btn btn-lg btn-secondary" type="reset" value="Restablecer">
                    </div>

                </form>
            </section>
        </div>

        <footer>
            <ul>
                <li><a href="#">Facebook</a></li>
                <li><a href="#">Instagram</a></li>
                <li><a href="#">TikTok</a></li>
            </ul>
        </footer>
    </main>
    
    <div id="floating-mascot-container">
        <div class="welcome-message-bubble">
            👋 ¡Regístrate para ver promociones exclusivas!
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
    
    <script>
        // Función de validación de cédula ecuatoriana (se mantiene aquí)
        function validarCedulaEcuatoriana(cedula) {
            if (!/^\d{10}$/.test(cedula)) return false; 
            
            const provincia = parseInt(cedula.substring(0, 2));
            if (provincia < 1 || provincia > 24) return false;

            const tercerDigito = parseInt(cedula.substring(2, 3));
            if (tercerDigito >= 6) return false;

            const digitoVerificador = parseInt(cedula.substring(9, 10));
            let total = 0;
            const coeficientes = [2, 1, 2, 1, 2, 1, 2, 1, 2];

            for (let i = 0; i < 9; i++) {
                let valor = parseInt(cedula.substring(i, i + 1)) * coeficientes[i];
                if (valor >= 10) { valor -= 9; }
                total += valor;
            }

            const residuo = total % 10;
            const resultado = residuo === 0 ? 0 : 10 - residuo;

            return resultado === digitoVerificador;
        }

        // Función principal de validación 
        function validarFormulario(event) {
            const form = document.getElementById('registroForm');
            let isCustomValid = true;

            // 1. Cédula (Validación Ecuatoriana)
            const cedula = document.getElementById('cedula');
            const cedulaValue = cedula.value.trim();
            if (cedulaValue.length === 10 && !validarCedulaEcuatoriana(cedulaValue)) {
                cedula.classList.add('is-invalid');
                isCustomValid = false;
            } else if (cedulaValue.length === 10) {
                 cedula.classList.remove('is-invalid');
            }


            // 2. Contraseña (Mínimo 8 caracteres, mayúscula, minúscula, número)
            const password = document.getElementById('password');
            const passRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d\W]{8,}$/; 
            if (password.value && !passRegex.test(password.value)) {
                password.classList.add('is-invalid');
                isCustomValid = false;
            } else if (password.value) {
                password.classList.remove('is-invalid');
            }


            // 3. Documento (PNG o PDF) - Validación de tipo
            const documento = document.getElementById('documento');
            if (documento.files.length > 0) {
                const file = documento.files[0];
                const allowedTypes = ['image/png', 'application/pdf'];
                if (!allowedTypes.includes(file.type)) {
                    documento.classList.add('is-invalid');
                    isCustomValid = false;
                } else {
                    documento.classList.remove('is-invalid');
                }
            }


            // 4. Validación nativa de Bootstrap (HTML5 validation)
            if (!form.checkValidity() || !isCustomValid) {
                event.preventDefault(); // Evita el envío si la validación falla
                event.stopPropagation();
                form.classList.add('was-validated');
                return false; // No enviar
            }
            
            // 5. LLAMADA AL SCRIPT EXTERNO (recuperar.js) para imprimir en consola
            capturarYMostrarDatos();
            
            form.classList.add('was-validated');
            return true; // Si la validación pasa, permite que el formulario se envíe a respuesta.jsp
        }
    </script>
</body>
</html>