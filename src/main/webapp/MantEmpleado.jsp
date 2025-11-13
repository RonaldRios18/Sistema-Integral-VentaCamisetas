
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Mantenimiento Empleado</title>
    <link rel="stylesheet" href="css/bootstrap.css">
    <script src="js/jquery-1.10.2.min.js"></script>
    <script src="js/bootstrapValidator.js"></script>
</head>
<body>
<div class="d-flex">

    <!-- Formulario de mantenimiento del empleado -->
    <div class="card col-sm-3">
        <div class="card-body">
            <form name="registrarEmpleado" id="id_form" action="gestionempleado?menu=Empleado" method="post">
                <div class="form-group">
                    <label for="nombre">Nombres</label>
                    <input type="text" name="nombre" id="nombre" value="${miempleado.getNombre()}" class="form-control" placeholder="Ingrese Nombres" >
                </div>

                <div class="form-group">
                    <label for="apellido">Apellidos</label>
                    <input type="text" name="apellido" id="apellido" value="${miempleado.getApellido()}" class="form-control" placeholder="Ingrese Apellidos" >
                </div>

                <div class="form-group">
                    <label for="cargo">Cargo</label>
                    <input type="text" name="cargo" id="cargo" value="${miempleado.getCargo()}" class="form-control" placeholder="Ingrese el Cargo" >
                </div>

                <!-- Campo de género reemplazado por un campo de texto -->
                <div class="form-group">
                    <label for="genero">Género</label>
                    <input type="text" name="genero" id="genero" value="${miempleado.getGenero()}" class="form-control" placeholder="Ingrese Género">
                </div>

                <div class="form-group">
                    <label for="departamento">Departamento</label>
                    <input type="text" name="departamento" id="departamento" value="${miempleado.getDepartamento()}" class="form-control" placeholder="Ingrese departamento">
                </div>

                <!-- Campo de fecha reemplazado por un campo de texto -->
                <div class="form-group">
                    <label for="fechaDeIngreso">Fecha de Ingreso</label>
                    <input type="text" name="fechaDeIngreso" id="fechaDeIngreso" value="${miempleado.getFechaDeIngreso()}" class="form-control" placeholder="Ingrese Fecha de Ingreso" >
                </div>

                <div class="form-group">
                    <label for="salario">Salario</label>
                    <input type="text" step="0.01" name="salario" id="salario" value="${miempleado.getSalario()}" class="form-control" placeholder="Ingrese el Salario">
                </div>

                <br>
                <input type="submit" name="accion" value="Agregar" class="btn btn-success">
                <input type="submit" name="accion" value="Actualizar" class="btn btn-primary">
            </form>
        </div>
    </div>

    <!-- Tabla de empleados -->
    <div style="overflow-y:scroll; height: 550px;" class="col-sm-9">
        <table class="table table-hover table-sm">
            <thead style="/*position:fixed; background-color: white;*/">
                <tr>
                    <th  scope="col">ITEM</th>
                    <th  scope="col">NOMBRES</th>
                    <th  scope="col">APELLIDOS</th>
                    <th  scope="col">CARGO</th>
                    <th  scope="col">GENERO</th>
                    <th  scope="col">DEPARTAMENTO</th>
                    <th  scope="col">FECHA DE INGRESO</th>
                    <th  scope="col">SALARIO</th>
                    <th  scope="col">ACCIONES</th>
                </tr>
            </thead>
            <tbody style="/*display: block; margin-top: 38px; width: 100%;*/">
                <c:forEach var="datos" items="${datosempleado}">
                    <tr>
                        <td>${datos.getCodEmplea()}</td>
                        <td>${datos.getNombre()}</td>
                        <td>${datos.getApellido()}</td>
                        <td>${datos.getCargo()}</td>
                        <td>${datos.getGenero()}</td>
                        <td>${datos.getDepartamento()}</td>
                        <td>${datos.getFechaDeIngreso()}</td>
                        <td>S/ ${datos.getSalario()}</td>
                        <td>
                            <a style="width: 65px; margin-bottom: 3px;" class="btn btn-warning" href="gestionempleado?menu=Empleado&accion=Editar&id=${datos.getCodEmplea()}">Editar</a>
                            <a style="width: 65px;display: block;" class="btn btn-danger" href="gestionempleado?menu=Empleado&accion=Eliminar&id=${datos.getCodEmplea()}">Eliminar</a>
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
            cargo: {
                validators: {
                    notEmpty: {
                        message: 'El campo cargo es obligatorio'
                    }
                }
            },
            departamento:{
            	validators:{
            		notEmpty:{
            			 message: 'El campo cargo es obligatorio'
            		},
            	    regexp: {
                        regexp: /^([a-zA-ZáéíóúÁÉÍÓÚÑñ])+$/,
                        message: 'Solo acepta letras'
                    },
            	}
            },
            genero:{
            	validators:{
            		notEmpty:{
           			 message: 'El campo cargo es obligatorio'
           		},
           	    regexp: {
                       regexp: /^([a-zA-ZáéíóúÁÉÍÓÚÑñ])+$/,
                       message: 'Solo acepta letras '
                   },
                gender: {
                       regexp: /^(M|F)$/,
                       message: 'Solo se aceptan M o F'
                   }
            	}
            },
            
            	
        
            salario: {
                validators: {
                    notEmpty: {
                        message: 'El campo salario es obligatorio'
                    },
                    regexp: {
                    	regexp:/^[0-9]*\.?[0-9]{2}$/,
                        message: 'El Salario debe tener 2 decimales'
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
