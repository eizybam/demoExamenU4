<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Resultado de la Cotizacion</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
</head>
<body>
<div class="container mt-5">
  <h1 class="mb-4">Resumen del Credito</h1>

  <table class="table table-bordered">
    <tr>
      <th>Monto solicitado</th>
      <td><fmt:formatNumber value="${monto}" type="currency"/></td>
    </tr>
    <tr>
      <th>Tipo de cliente</th>
      <td>${tipo}</td>
    </tr>
    <tr>
      <th>Plazo</th>
      <td>${plazo} meses</td>
    </tr>
    <tr>
      <th>Intereses generados</th>
      <td><fmt:formatNumber value="${interes}" type="currency"/></td>
    </tr>
    <tr>
      <th>Monto total a pagar</th>
      <td><fmt:formatNumber value="${total}" type="currency"/></td>
    </tr>
  </table>

  <div class="card text-center border-success mb-4">
    <div class="card-body">
      <h5 class="card-title">Pago Mensual</h5>
      <h1 class="text-success"><fmt:formatNumber value="${mensual}" type="currency"/></h1>
    </div>
  </div>

  <a href="cotizador.jsp" class="btn btn-primary">Nueva cotizacion</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>
