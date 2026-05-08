<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<nav>
    <span class="brand">RecruitPro</span>
    <a href="${pageContext.request.contextPath}/mainEmpresa"
       class="${paginaActiva == 'mainEmpresa' ? 'active' : ''}">Inicio</a>
    <a href="${pageContext.request.contextPath}/convocatoria"
       class="${paginaActiva == 'Mis convocatoria' ? 'active' : ''}">Convocatorias</a>
    <a href="${pageContext.request.contextPath}/postulante"
       class="${paginaActiva == 'postulante' ? 'active' : ''}">Postulantes</a>
    <a href="${pageContext.request.contextPath}/entrevista"
       class="${paginaActiva == 'entrevista' ? 'active' : ''}">Entrevistas</a>
    <a href="${pageContext.request.contextPath}/categoria"
       class="${paginaActiva == 'categoria' ? 'active' : ''}">Categorias</a>
    <a href="${pageContext.request.contextPath}/login" class="nav-salir">Salir</a>
</nav>
