<%@ page import="java.sql.*" %>
<%@ page import="com.productos.datos.Conexion" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Productos - Pet's Food Market</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/estilos.css" rel="stylesheet" type="text/css">
    
    <style>
        /* Ajustes de estilo para las tarjetas dinámicas */
        .product-card {
            border: 1px solid #ccc;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        .product-img {
            height: 200px; 
            object-fit: cover;
            width: 100%;
        }
        .product-name {
            font-weight: bold;
            height: 60px; 
            overflow: hidden;
            margin-bottom: 10px;
        }
        .product-price {
            font-size: 1.2em;
            color: #f04842; 
        }
        .add-to-cart-btn {
            background-color: #f04842;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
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
             <% if (session.getAttribute("id_per") != null) { %>
                <a href="administracionProductos.jsp">Admin Productos</a>
            <% } %>
        </nav>

        <div id="content" class="productos-page">
            <section class="container my-5">
                <h2 class="text-center mb-4 product-title-header">Comida, productos y accesorios para perros, gatos y mascotas en general 🐶🐱</h2>
                
                <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 g-4">
                    
                    <%-- ---------------------------------------------------- --%>
                    <%--           PRODUCTOS 100% DINÁMICOS (DESDE LA DB)      --%>
                    <%-- ---------------------------------------------------- --%>
                    <%
                        Conexion cn = null;
                        Connection con = null;
                        ResultSet rs = null;
                        try {
                            cn = new Conexion();
                            con = cn.getConexion(); 
                            
                            if (con != null) {
                                String sql = "SELECT * FROM tb_producto ORDER BY id_pr DESC"; 
                                rs = con.createStatement().executeQuery(sql);

                                if (!rs.isBeforeFirst()) {
                    %>
                        <div class="col-12">
                            <div class="alert alert-info text-center">¡Lo sentimos! No hay productos disponibles en este momento.</div>
                        </div>
                    <%
                                } else {
                                    while (rs.next()) {
                                        String nombre = rs.getString("nombre_pr");
                                        double precio = rs.getDouble("precio_pr");
                                        
                                        String rutaImagenDB = rs.getString("foto_pr");
                                        // Aseguramos que la ruta sea válida o usamos una imagen por defecto
                                        String rutaLimpia = (rutaImagenDB != null) ? rutaImagenDB.trim() : "";
                                        String ruta_imagen = rutaLimpia.isEmpty() ? "Iconos/generico.png" : rutaLimpia;
                    %>
                    
                        <div class="col">
                            <div class="card product-card h-100">
                                <img src="<%= ruta_imagen %>" class="card-img-top product-img" alt="<%= nombre %>"> 
                                <div class="card-body text-center">
                                    <p class="card-text product-name"><%= nombre %></p>
                                    <p class="product-price">
                                        <span class="price-value">$<%= String.format("%.2f", precio) %></span>
                                    </p>
                                    <button class="btn add-to-cart-btn" data-id="<%= rs.getInt("id_pr") %>">AÑADIR AL CARRITO</button>
                                </div>
                            </div>
                        </div>
                    
                    <% 
                                    } // Fin del bucle while dinámico
                                } // Fin del else (si hay productos)
                            } else {
                    %>
                        <div class="col-12">
                            <div class="alert alert-danger text-center">No se pudo establecer la conexión a la base de datos.</div>
                        </div>
                    <%
                            }
                        } catch (Exception e) {
                            out.println("<div class='alert alert-danger text-center'>Error al cargar productos: " + e.getMessage() + "</div>");
                            System.err.println("Error en productos.jsp (Dinámico): " + e.getMessage());
                        } finally {
                            // Cierre de recursos
                            try { 
                                if (rs != null) rs.close(); 
                                if (con != null) con.close(); 
                            } catch (SQLException ex) {
                                System.err.println("Error al cerrar recursos: " + ex.getMessage());
                            }
                        }
                    %>
                </div>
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

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>