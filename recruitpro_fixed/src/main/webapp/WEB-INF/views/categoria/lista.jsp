<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Categor&iacute;as &ndash; RecruitPro</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<c:set var="paginaActiva" value="categoria" scope="request"/>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="page">
    <div class="page-header">
        <h1>Categor&iacute;as de Puestos</h1>
        <p>Administra las categor&iacute;as disponibles en el sistema</p>
    </div>

    <!-- Lista -->
    <h2>Categor&iacute;as Registradas</h2>
    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Nombre</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${categorias}" var="cat" varStatus="st">
            <tr>
                <td>${st.count}</td>
                <td>${cat.nombre}</td>
                <td class="actions">
                    <a href="${pageContext.request.contextPath}/categoria/editar?id=${cat.id}"
                       class="btn btn-outline btn-sm">Editar</a>
                    <a href="${pageContext.request.contextPath}/categoria/eliminar?id=${cat.id}"
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('¿Eliminar categoría ${cat.nombre}?')">Eliminar</a>
                </td>
            </tr>
            </c:forEach>
        </tbody>
    </table>

    <!-- Formulario crear / editar -->
    <h2>
        <c:choose>
            <c:when test="${editando}">Editar Categor&iacute;a</c:when>
            <c:otherwise>Nueva Categor&iacute;a</c:otherwise>
        </c:choose>
    </h2>
    <div class="card">
        <c:choose>
            <c:when test="${editando}">
                <form action="${pageContext.request.contextPath}/categoria/actualizar" method="post">
                    <input type="hidden" name="id" value="${categoriaForm.id}">
            </c:when>
            <c:otherwise>
                <form action="${pageContext.request.contextPath}/categoria/crear" method="post">
            </c:otherwise>
        </c:choose>
            <div class="form-group">
                <label>Nombre de Categor&iacute;a</label>
                <input type="text" name="nombre" value="${categoriaForm.nombre}"
                       placeholder="Ej: Tecnolog&iacute;a, Dise&ntilde;o, RRHH..." required>
            </div>
            <div class="actions">
                <button type="submit" class="btn btn-primary">
                    <c:choose>
                        <c:when test="${editando}">Guardar Cambios</c:when>
                        <c:otherwise>Agregar Categor&iacute;a</c:otherwise>
                    </c:choose>
                </button>
                <c:if test="${editando}">
                    <a href="${pageContext.request.contextPath}/categoria/list"
                       class="btn btn-outline">Cancelar</a>
                </c:if>
            </div>
        </form>
    </div>

    <jsp:include page="/WEB-INF/views/footer.jsp"/>
</div>

</body>
</html>
