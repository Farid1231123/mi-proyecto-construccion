<%--
  Created by IntelliJ IDEA.
  User: GIGABYTE
  Date: 7/05/2026
  Time: 10:58
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<header class="nav-container">
    <h1>RECRUITPRO</h1>

    <nav>
        <a href="${pageContext.request.contextPath}/">Inicio</a>
        <a href="${pageContext.request.contextPath}/convocatoria-persona">Convocatoria</a>
        <a href="${pageContext.request.contextPath}/postulacionpersona">Mis Postulaciones</a>
        <a href="${pageContext.request.contextPath}/entrevista-persona">Entrevistas</a>
        <a href="${pageContext.request.contextPath}/perfil">Mi Perfil</a>
        <a href="${pageContext.request.contextPath}/login" class="nav-salir">Salir</a>
    </nav>
</header>
<h1>Mi perfil</h1>
<div class="container">
    <div class="card">
        <div class="divtexto">
            <h1>Datos Personales</h1>
            <h2>Nombre: Juan Perez </h2>
            <h2>Correo: JuanPerez@gmail.com</h2>
            <h2>Telefono: 988999841</h2>
        </div>
    </div>

    <div class="card">
        <div class="divtexto">
            <h1>Información Adicional</h1>
            <h2>Direccion: Huancayo</h2>
            <h2>Carrera: Ing.Sistemas</h2>
            <h2>Universidad: Continental</h2>
            <h2>Experiencia: Practicante</h2>
            <h2>Habilidades: Java , Html</h2>

        </div>

    </div>
</div>

</body>
</html>