
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
   <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
<title>Insert title here</title>
    <link rel="stylesheet" href="css/bootstrap.css">
    <script src="js/jquery-1.10.2.min.js"></script>
    <script src="js/bootstrapValidator.js"></script>

</head>
<body>

<div class="d-flex">

    <!-- Formulario de mantenimiento del empleado -->
    <div class="card col-sm-3">
        <div class="card-body">
            <form name="registrarProducto" id="id_form" action="gestionproducto?menu=Producto" method="post">
                <div class="form-group">
                    <label for="descripcion">DESCRIPCI”N</label>
                    <input type="text" name="descripcion" id="descripcion" value="${miproducto.getDescripcion()}" class="form-control" placeholder="Ingrese DescripciÛn" >
                </div>
                
                
                <div class="form-group">
                    <label for="precio">PRECIO</label>
                    <input type="text" name="precio" id="precio" value="${miproducto.getPrecio()}" class="form-control" placeholder="Ingrese el Precio" >
                </div>

                <!-- Campo de gÈnero reemplazado por un campo de texto -->
              
                <div class="form-group">
                    <label for="categoria">CATEGORIA</label>
                    <input type="text" name="categoria" id="categoria" value="${miproducto.getCate()}" class="form-control" placeholder="Ingrese RETRO o ACTUAL" >
                </div>

                <!-- Campo de fecha reemplazado por un campo de texto -->
                <div class="form-group">
                    <label for="seccion">SECCION DE P¡GINA</label>
                    <input type="text" name="seccion" id="seccion" value="${miproducto.getSeccion()}" class="form-control" placeholder="Ingrese stock talla S" >
                </div>

                <div class="form-group">
                    <label for="stockminimo">STOCK</label>
                    <input type="text"  name="stocktallaM" id="stocktallaM" value="${miproducto.getStockTallaM()}" class="form-control" placeholder="Ingrese el stock de la talla M">
                </div>
               
                   <div class="form-group">
                    <label for="urlimagen">URL DE IMAGEN</label>
                    <input type="text"  name="urlimagen" id="urlimagen" value="${miproducto.getUrlImagen()}" class="form-control" placeholder="Ingrese el url de la imagen">
                </div>

                <br>
                <input type="submit" name="accion" value="Agregar" class="btn btn-success">
                <input type="submit" name="accion" value="Actualizar" class="btn btn-primary">
            </form>
        </div>
    </div>

    <!-- Tabla de empleados -->
    <div style="overflow-y:scroll; height: 550px;" class="col-sm-9" class="col-sm-9" >
        <table class="table table-hover table-sm">
            <thead>
                <tr>
                    <th scope="col">ITEM</th>
                    <th scope="col">DESCRIPCI”N</th>
                    <th scope="col">PRECIO</th>
                    <th scope="col">CATEGORIA</th>
                    <th scope="col">SECCION PAGINA</th>
                    <th scope="col">STOCK TALLA M</th>


                </tr>
            </thead>
            <tbody>
                <c:forEach var="datos" items="${datosproducto}">
                    <tr>
                        <td>${datos.getId_P()}</td>
                        <td>${datos.getDescripcion()}</td>
                        <td>${datos.getPrecio()}</td>
                        <td>${datos.getCate()}</td>
                        <td>${datos.getSeccion()}</td>
                        <td>${datos.getStockTallaM()}</td>
                        <td>
                            <a class="btn btn-warning" href="gestionproducto?menu=Producto&accion=Editar&id=${datos.getId_P()}">Editar</a>
                            <a class="btn btn-danger" href="gestionproducto?menu=Producto&accion=Eliminar&id=${datos.getId_P()}">Eliminar</a>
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
        message: 'Este valor no es v·lido',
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
                        regexp: /^([a-zA-Z·ÈÌÛ˙¡…Õ”⁄—Ò\s])+$/,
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
                        regexp: /^([a-zA-Z·ÈÌÛ˙¡…Õ”⁄—Ò\s])+$/,
                        message: 'El apellido solo acepta letras y espacios'
                    }
                }
            },
            tipo: {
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
                        regexp: /^([a-zA-Z·ÈÌÛ˙¡…Õ”⁄—Ò])+$/,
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
                       regexp: /^([a-zA-Z·ÈÌÛ˙¡…Õ”⁄—Ò])+$/,
                       message: 'Solo acepta letras '
                   },
            	}
            },
            
            	
            fechaDeIngreso:{
            			
            			validators:{
                 		   notEmpty: {
                                message: 'La fecha es obligatoria'
                            },
            			
                          date: {
                                format: 'YYYY/MM/DD',
                                message:"El formato debe ser de aÒo/mes/dia"
                            },
                        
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

    // ValidaciÛn manual del formulario
    $('#validateBtn').click(function() {
        $('#id_form').bootstrapValidator('validate');
    });
});
</script>



</body>
</html>