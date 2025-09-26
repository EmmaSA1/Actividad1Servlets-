<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Listado de Generaciones</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilosNuevo.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/buttons/2.4.1/css/buttons.dataTables.min.css">
</head>
<body class="fondo-general">

<div class="contenedor-principal">
    <div class="tarjeta sombra-grande p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h1 class="titulo-seccion">Generaciones</h1>
        </div>

        <table id="tablaGeneraciones" class="tabla-estilizada table table-hover">
            <thead>
            <tr>
                <th>#</th>
                <th>Generación</th>
                <th>Mes</th>
                <th>Año</th>
                <th>Nomenclaturas</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="g" items="${listaGeneraciones}">
                <tr>
                    <td>${g.idGeneracion}</td>
                    <td>${g.nombre}</td>
                    <td>${g.periodoMes}</td>
                    <td>${g.periodoAnio}</td>
                    <td>
                        <a class="btn btn-ver btn-sm"
                           href="${pageContext.request.contextPath}/NomenclaturaServlet?idGeneracion=${g.idGeneracion}">
                            Ver
                        </a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
<script>
    $(document).ready(function() {
        $('#tablaGeneraciones').DataTable({ "order": [[0, "asc"]] });
    });
</script>
<script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>
