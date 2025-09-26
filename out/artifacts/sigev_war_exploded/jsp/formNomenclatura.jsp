<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Formulario de Nomenclatura</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilosNuevo.css">
</head>
<body class="fondo-general">

<div class="contenedor-principal">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="titulo-seccion">
            <c:choose>
                <c:when test="${not empty nomenclatura}">Editar Nomenclatura</c:when>
                <c:otherwise>Nueva Nomenclatura</c:otherwise>
            </c:choose>
        </h1>
    </div>

    <div class="tarjeta sombra-grande p-4">
        <form action="${pageContext.request.contextPath}/NomenclaturaServlet" method="post">
            <input type="hidden" name="idNomenclatura" value="${nomenclatura.idNomenclatura}">
            <input type="hidden" name="idGeneracion"
                   value="${nomenclatura.idGeneracion != null ? nomenclatura.idGeneracion : param.idGeneracion}">

            <div class="mb-3">
                <label class="form-label">Número</label>
                <input type="number" class="form-control campo-estilizado" name="valorNumerico"
                       value="${nomenclatura.valorNumerico}" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Texto</label>
                <input type="text" class="form-control campo-estilizado" name="descripcion"
                       value="${nomenclatura.descripcion}" required>
            </div>

            <button type="submit" class="btn btn-guardar">Guardar</button>
            <a class="btn btn-cancelar"
               href="${pageContext.request.contextPath}/NomenclaturaServlet?idGeneracion=${nomenclatura.idGeneracion != null ? nomenclatura.idGeneracion : param.idGeneracion}">
                Cancelar
            </a>
        </form>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
</body>
</html>
