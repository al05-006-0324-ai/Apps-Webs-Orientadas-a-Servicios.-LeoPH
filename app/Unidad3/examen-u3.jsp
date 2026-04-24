<%@ page contentType="text/html; charset=utf-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Examen Unidad 3</title>
</head>
<body>
    <center>
        <h2 style="color: #9E22C6;">Examen Unidad 3</h2>
        
        <form action="examen-u3.jsp" method="post">
            <table border="1" cellpadding="5" style="border-collapse: collapse;">
                <tr>
                    <td colspan="2" bgcolor="#e0e0e0"><center><b>Datos Personales</b></center></td>
                </tr>
                <tr>
                    <td>Nombre(s):</td>
                    <td><input type="text" name="nombre" required="true" maxlength="30"></td>
                </tr>
                <tr>
                    <td>Apellido Paterno:</td>
                    <td><input type="text" name="apPaterno" required="true" maxlength="30"></td>
                </tr>
                <tr>
                    <td>Apellido Materno:</td>
                    <td><input type="text" name="apMaterno" required="true" maxlength="30"></td>
                </tr>
                
                <tr>
                    <td colspan="2" bgcolor="#e0e0e0"><center><b>Ingresa 10 números (del 1 al 100)</b></center></td>
                </tr>
                <%-- Usamos un ciclo for en JSP para no escribir 10 veces el input --%>
                <% for(int i = 1; i <= 10; i++) { %>
                    <tr>
                        <td>Número <%= i %>:</td>
                        <td><input type="number" name="num<%= i %>" min="1" max="100" required="true"></td>
                    </tr>
                <% } %>
                
                <tr>
                    <td><center><input type="submit" value="Evaluar Examen"></center></td>
                    <td><center><input type="reset" value="Borrar Datos"></center></td>
                </tr>
            </table>
        </form>

        <hr style="width: 50%; margin-top: 20px;">

        <%
            // Lógica de validación y cálculo
            // Primero, verificamos si el formulario ya fue enviado (el nombre no es nulo)
            String nombre = request.getParameter("nombre");
            
            if (nombre != null && !nombre.trim().isEmpty()) {
                String apPaterno = request.getParameter("apPaterno").trim();
                String apMaterno = request.getParameter("apMaterno").trim();

                // 1. Validar si los apellidos son iguales (ignorando mayúsculas y minúsculas)
                boolean apellidosIguales = apPaterno.equalsIgnoreCase(apMaterno);

                // 2. Procesar los números
                int[] numeros = new int[10];
                for(int i = 1; i <= 10; i++) {
                    numeros[i-1] = Integer.parseInt(request.getParameter("num" + i));
                }

                // Variables para mayor y menor
                int mayor = numeros[0];
                int menor = numeros[0];
                
                // Estructuras para buscar repetidos
                Set<Integer> vistos = new HashSet<Integer>();
                Set<Integer> repetidos = new HashSet<Integer>();

                for(int num : numeros) {
                    // Calcular mayor y menor
                    if (num > mayor) mayor = num;
                    if (num < menor) menor = num;
                    
                    // Detectar repetidos (si al añadir al Set "vistos" devuelve false, es porque ya existía)
                    if (!vistos.add(num)) {
                        repetidos.add(num);
                    }
                }
        %>
                <div style="background-color: #f9f9f9; border: 2px dashed #9E22C6; padding: 20px; width: 50%;">
                    <h3 style="color: #333;">Resultados del Alumno: <%= nombre %> <%= apPaterno %> <%= apMaterno %></h3>
                    
                    <p>
                        <b>Análisis de Apellidos:</b><br>
                        <% if(apellidosIguales) { %>
                            <span style="color: blue;">Tus dos apellidos son iguales (<%= apPaterno %>).</span>
                        <% } else { %>
                            <span>Tus apellidos son diferentes.</span>
                        <% } %>
                    </p>

                    <p><b>Análisis de Números:</b></p>
                    <ul style="text-align: left; display: inline-block;">
                        <li>El número <b>mayor</b> es: <%= mayor %></li>
                        <li>El número <b>menor</b> es: <%= menor %></li>
                        <li>Números <b>iguales/repetidos</b> encontrados: 
                            <% if (repetidos.isEmpty()) { %>
                                Ninguno. Todos los números fueron únicos.
                            <% } else { %>
                                <span style="color: red;"><%= repetidos.toString() %></span>
                            <% } %>
                        </li>
                    </ul>
                </div>
        <%
            } // Fin del if
        %>

        <br><br>
        <a href="index.jsp">Regresar al menú</a>
    </center>
</body>
</html>