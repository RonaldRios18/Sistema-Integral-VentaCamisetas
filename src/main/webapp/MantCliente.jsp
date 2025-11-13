
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Mantenimiento Cliente</title>
    <link rel="stylesheet" href="css/bootstrap.css">
    <script src="js/jquery-1.10.2.min.js"></script>
    <script src="js/bootstrapValidator.js"></script>
</head>
<body>
<div class="d-flex">

    <!-- Formulario de mantenimiento del empleado -->
    <div class="card col-sm-3">
        <div class="card-body">
            <form name="registrarCliente" id="id_form" action="gestioncliente?menu=Cliente" method="post">
                <div class="form-group">
                    <label for="dni">DNI</label>
                    <input type="text" name="dni" id="dni" value="${micliente.getDniCli()}" class="form-control" placeholder="Ingrese DNI">
                </div>

                <div class="form-group">
                    <label for="apellido">APELLIDOS</label>
                    <input type="text" name="apellido" id="apellido" value="${micliente.getApellidoCli()}" class="form-control" placeholder="Ingrese apellidos">
                </div>

                <div class="form-group">
                    <label for="nombre">NOMBRES</label>
                    <input type="text" name="nombre" id="nombre" value="${micliente.getNomClie()}" class="form-control" placeholder="Ingrese Nombres">
                </div>

                <!-- Campo de género reemplazado por un campo de texto -->
                <div class="form-group">
                    <label for="correo">CORREO</label>
                    <input type="text" name="correo" id="correo" value="${micliente.getCorreoClie()}" class="form-control" placeholder="Ingrese Correo" >
                </div>

                <div class="form-group">
                    <label for="numcel">NUMERO CELULAR</label>
                    <input type="text" name="numcel" id="numcel" value="${micliente.getNumClie()}" class="form-control" placeholder="Ingrese N° Celular">
                </div>

                <!-- Campo de fecha reemplazado por un campo de texto -->
                <div class="form-group">
                    <label for="sexo">SEXO</label>
                    <input type="text" name="sexo" id="sexo" value="${micliente.getSexo()}" class="form-control" placeholder="Ingrese su Género">
                </div>


                <br>
                <input type="submit" name="accion" value="Agregar" class="btn btn-success">
                <input type="submit" name="accion" value="Actualizar" class="btn btn-primary">
            </form>
        </div>
    </div>

    <!-- Tabla de empleados -->
    <div style="overflow-y:scroll; height: 550px;"  class="col-sm-9">
        <table  class="table table-hover table-sm">
            <thead>
                <tr>
                     <th scope="col">ITEM</th>
      <th scope="col">DNI</th>
      <th scope="col">APELLIDOS</th>
      <th scope="col">NOMBRES</th>
      <th scope="col">CORREO</th>
      <th scope="col">TELEFONO</th>
      <th scope="col">SEXO</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="datos" items="${datoscliente}">
                    <tr>
      <td>${datos.getCodCli()}</td>
      <td>${datos.getDniCli()}</td>
      <td>${datos.getApellidoCli()}</td>
      <td>${datos.getNomClie()}</td>
      <td>${datos.getCorreoClie()}</td>
      <td>${datos.getNumClie()}</td>
      <td>${datos.getSexo()}</td>
                        <td>
                            <a class="btn btn-warning" href="gestioncliente?menu=Cliente&accion=Editar&id=${datos.getCodCli()}">Editar</a>
                            <a class="btn btn-danger" href="gestioncliente?menu=Cliente&accion=Eliminar&id=${datos.getCodCli()}">Eliminar</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script type="text/javascript">
$(document).ready(function() {
    $('#id_form').bootstrapValidator({
        message: 'Este valor no es válido',
        feedbackIcons: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        fields: {
           
        	dni:{
                validators: {
                	notEmpty :{
                        message : 'El campo DNI es obligatorio'
                   },
                   regexp: {
                        regexp: /^[0-9]{8}$/,
                        message: 'DNI tiene 8 dígitos'
                    }
                }
            },
        	
        	nombre: {
                validators: {
                    notEmpty: {
                        message: 'El campo nombre es obligatorio'
                    },
                    stringLength: {
                        min: 3,
                        max: 30,
                        message: 'El campo nombre debe tener entre 3 y 30 caracteres'
                    },
                    regexp: {
                        regexp: /^([a-zA-ZáéíóúÁÉÍÓÚÑñ\s])+$/,
                        message: 'El nombre solo acepta letras y espacios'
                    }
                }
            },
            apellido: {
                validators: {
                    notEmpty: {
                        message: 'El campo apellidos es obligatorio'
                    },
                    stringLength: {
                        min: 3,
                        max: 30,
                        message: 'El campo apellidos debe tener entre 3 y 30 caracteres'
                    },
                    regexp: {
                        regexp: /^([a-zA-ZáéíóúÁÉÍÓÚÑñ\s])+$/,
                        message: 'El apellido solo acepta letras y espacios'
                    }
                }
            },
            correo: {
                validators: {
                    notEmpty: {
                        message: 'El campo cargo es obligatorio'
                    },
            emailAddress: {
                message: 'formato incorrecto'
            }
                }
            },
            numcel: {
                validators: {
                    notEmpty: {
                        message: 'El campo es obligatorio'
                    },
                	regexp: {
     				   regexp: /^[0-9]{9}$/,
     	            message: 'Debe ser entero. Debe contener 9 números '
     	        },
                }
            },
            sexo:{
            	validators:{
            		notEmpty:{
            			message: 'El campo es obligatorio'
            		}
            	}
            }
        }
    });

    // Validación manual del formulario
    $('#validateBtn').click(function() {
        $('#id_form').bootstrapValidator('validate');
    });
});
</script>

</body>
</html>
