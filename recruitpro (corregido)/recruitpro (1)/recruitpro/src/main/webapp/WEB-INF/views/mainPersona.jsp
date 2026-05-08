<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Panel Principal</title>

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

<!-- CABEZERA -->
<div class="cabezera">
  <h1>Panel Principal</h1>
  <p>
    Sistema de gestión de reclutamiento y selección de personal
  </p>
</div>

<!-- METRICAS -->
<div class="cuadro-metricas">

  <div class="card1">
    <div class="iniciarnum">2</div>
    <div class="labelinicio">Convocatorias activas</div>
  </div>

  <div class="card1">
    <div class="iniciarnum">3</div>
    <div class="labelinicio">Postulantes registrados</div>
  </div>

  <div class="card1">
    <div class="iniciarnum">3</div>
    <div class="labelinicio">En proceso de selección</div>
  </div>

  <div class="card1">
    <div class="iniciarnum">3</div>
    <div class="labelinicio">Entrevistas esta semana</div>
  </div>

</div>

<!-- FLUJO -->
<div class="flujo-proceso">

  <h2>Flujo del Proceso de Selección</h2>

  <div class="pasos">

    <div class="paso">
      <div class="numero-paso">1</div>
      <h3>Convocatoria</h3>
      <p>Buscar empleos disponibles</p>
    </div>

    <div class="paso">
      <div class="numero-paso">2</div>
      <h3>Registro CV</h3>
      <p>Postular con tus datos</p>
    </div>

    <div class="paso">
      <div class="numero-paso">3</div>
      <h3>Entrevista</h3>
      <p>Participar en entrevistas</p>
    </div>

    <div class="paso">
      <div class="numero-paso">4</div>
      <h3>Resultado</h3>
      <p>Ver estado del proceso</p>
    </div>

  </div>

</div>

<!-- ACCESOS RAPIDOS -->
<div class="accesorapido">

  <h2>Accesos Rápidos</h2>

  <table>

    <tr>
      <th>Módulo</th>
      <th>Descripción</th>
      <th>Acción</th>
    </tr>

    <tr>
      <td>Convocatorias</td>
      <td>Ver empleos disponibles</td>
      <td>
        <a href="${pageContext.request.contextPath}/convocatoria-persona"
           class="btn btn-primary btn-sm">
          Ir
        </a>
      </td>
    </tr>

    <tr>
      <td>Mis Postulaciones</td>
      <td>Revisar postulaciones realizadas</td>
      <td>
        <a href="${pageContext.request.contextPath}/postulacionpersona"
           class="btn btn-primary btn-sm">
          Ir
        </a>
      </td>
    </tr>

    <tr>
      <td>Entrevistas</td>
      <td>Ver entrevistas programadas</td>
      <td>
        <a href="${pageContext.request.contextPath}/entrevista-persona"
           class="btn btn-primary btn-sm">
          Ir
        </a>
      </td>
    </tr>

    <tr>
      <td>Perfil</td>
      <td>Administrar información personal</td>
      <td>
        <a href="${pageContext.request.contextPath}/perfil"
           class="btn btn-primary btn-sm">
          Ir
        </a>
      </td>
    </tr>

  </table>

</div>

</body>
</html>