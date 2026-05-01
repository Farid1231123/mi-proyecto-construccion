<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<nav>
    <span class="brand">RecruitPro</span>
    <a href="${pageContext.request.contextPath}/main"
       class="${paginaActiva == 'main' ? 'active' : ''}">Inicio</a>
    <a href="${pageContext.request.contextPath}/convocatoria/list"
       class="${paginaActiva == 'convocatoria' ? 'active' : ''}">Convocatorias</a>
    <a href="${pageContext.request.contextPath}/postulante/list"
       class="${paginaActiva == 'postulante' ? 'active' : ''}">Postulantes</a>
    <a href="${pageContext.request.contextPath}/examen/list"
       class="${paginaActiva == 'examen' ? 'active' : ''}">Exámenes</a>
    <a href="${pageContext.request.contextPath}/entrevista/list"
       class="${paginaActiva == 'entrevista' ? 'active' : ''}">Entrevistas</a>
    <a href="${pageContext.request.contextPath}/categoria/list"
       class="${paginaActiva == 'categoria' ? 'active' : ''}">Categorías</a>
    <a href="${pageContext.request.contextPath}/login" class="nav-salir">Salir</a>
</nav>
