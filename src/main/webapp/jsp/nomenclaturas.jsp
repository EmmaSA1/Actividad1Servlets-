<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Calificaciones y Nomenclatura</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilosNuevo.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
</head>
<body class="fondo-general">

<div class="contenedor-principal">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="titulo-seccion">Listado de Nomenclaturas</h1>
    </div>

    <div class="tarjeta sombra-grande p-4">
        <!-- Info generación -->
        <div class="mb-3">
            <h3 class="subtitulo">Generación: ${generacion.nombre}</h3>
            <p class="texto-info">Mes: ${generacion.periodoMes} | Año: ${generacion.periodoAnio}</p>
        </div>

        <div class="d-flex justify-content-between mb-3">
            <a class="btn btn-agregar"
               href="${pageContext.request.contextPath}/NomenclaturaServlet?idGeneracion=${idGeneracion}&nuevo=true">
                + Nueva Nomenclatura
            </a>
        </div>

        <table id="tablaNomenclaturas" class="tabla-estilizada table table-hover">
            <thead>
            <tr>
                <th>Número</th>
                <th>Texto</th>
                <th>Acciones</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="n" items="${listaNomenclaturas}">
                <tr>
                    <td>${n.valorNumerico}</td>
                    <td>${n.descripcion}</td>
                    <td>
                        <a class="btn btn-editar btn-sm"
                           href="${pageContext.request.contextPath}/NomenclaturaServlet?idNomenclatura=${n.idNomenclatura}">
                            Editar
                        </a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <div class="mt-3">
            <a class="btn btn-volver"
               href="${pageContext.request.contextPath}/GeneracionServlet">
                Volver
            </a>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>

<script>
    $(document).ready(function() {
        $('#tablaNomenclaturas').DataTable({
            "order": [[0, "asc"]]
        });
    });
</script>

</body>
</html>
