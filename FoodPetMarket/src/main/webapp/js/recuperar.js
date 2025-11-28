/**
 * recuperar.js
 * * Contiene la lógica para capturar todos los datos de un formulario
 * con el ID 'registroForm' y CREAR UN OBJETO JSON para imprimirlo en la consola.
 */

function capturarYMostrarDatos() {
    // 1. Obtener el formulario por su ID
    const form = document.getElementById('registroForm');
    if (!form) {
        console.error("Error: No se encontró el formulario con ID 'registroForm'.");
        return;
    }
    
    // 2. Usar FormData para capturar todos los campos por su atributo 'name'
    const formData = new FormData(form);
    const dataObject = {}; // Objeto vacío para construir el JSON

    // 3. Iterar sobre los datos y construir el objeto JS
    for (let [name, value] of formData.entries()) {
        // Manejo especial para archivos
        if (value instanceof File) {
            dataObject[name] = `Archivo: ${value.name} (Tipo: ${value.type})`;
        } else {
            // El resto de campos (incluida la contraseña y otros)
            dataObject[name] = value;
        }
    }

    // 4. Convertir el objeto JS a una cadena JSON formateada
    const jsonOutput = JSON.stringify(dataObject, null, 2); 
    
    console.log("--- CAPTURA DE DATOS DEL FORMULARIO (JSON en Consola) ---");
    console.log(jsonOutput);
    console.log("----------------------------------------------------------");
}

// Nota: Esta función es llamada desde validarFormulario en registro.jsp