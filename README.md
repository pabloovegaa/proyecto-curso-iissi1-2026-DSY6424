# Sistema de reserva de pistas

## Miembros del grupo L7-DF-6

1. Vega Ruiz, Pablo
1. González Pérez, Pablo
1. Diatta, Trevor Charles Ambroise
1. Tena Bastías, Adrián

## 1. Introducción al problema

Los centros deportivos municipales y privados cuentan con una amplia variedad de instalaciones deportivas (principalmente pistas de pádel y tenis) destinadas al uso y disfrute de sus socios y clientes. En la actualidad, la gestión del acceso, el control de mantenimiento y la asignación de estas pistas se realizan de forma manual o mediante sistemas poco coordinados (llamadas telefónicas y anotaciones en papel), lo que dificulta la organización y el aprovechamiento óptimo de las instalaciones.

Entre los principales problemas detectados en la situación actual destacan:

Desorganización y conflictos de horario:Ausencia de un sistema centralizado que evite la asignación doble de una misma pista a dos clientes en la misma franja horaria.

Falta de visibilidad e ineficiencia: Imposibilidad de los usuarios para consultar en tiempo real qué pistas y franjas horarias se encuentran libres u ocupadas.

Carga administrativa y falta de control de instalaciones: Dificultad del personal del club para gestionar tarifas, registrar bloqueos de pistas por mantenimiento o controlar la asignación de servicios adicionales como las taquillas.


 Solución Propuesta:
Desarrollar una aplicación web de gestión de reservas que permita a los clientes consultar y asegurar sus pistas en la fecha y franja horaria deseada de forma autónoma. Asimismo, el sistema proporcionará al administrador un panel de control intuitivo con una parrilla diaria de ocupación (Foto) para supervisar la disponibilidad, gestionar estados de mantenimiento y ajustar las tarifas del club.



## 2. Glosario de términos


## 3. Visión general del sistema
### 3.1. Requisitos generales

RG.01. Control de acceso por roles.

Como usuario del sistema (Socio o Administrador) **quiero** autenticarme **para** acceder solo a las funciones propias de mi rol para proteger la información y garantizar un uso adecuado del sistema.


RG.02 Sistema de pistas. 

Como administrador **quiero** gestionar las pistas del club y consultar su ocupación; como socio **quiero** consultar las pistas disponibles. 

RG.03 Sistema de reservas. 

Como socio **quiero** gestionar mis reservas de pistas. 

RG.04 Sistema de mantenimientos. 

Como administrador **quiero** gestionar los mantenimientos de las pistas. 

RG.05 Sistema de taquillas. 

Como administrador **quiero** gestionar las taquillas del club y su asignación a los socios.

### 3.2. Usuarios del sistema

Administrador: Usuario que gestiona las instalaciones y supervisa las reservas del club.


Socio: Usuario que reserva pistas y consulta sus reservas y su taquilla.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

_**RF1.0 Gestión de socios y acceso**_

<ins>**RF1.1 Inicio de sesión**<ins>

Como usuario (administrador o socio), **quiero** iniciar sesión con mi email y contraseña, **para** acceder a las funciones de mi rol. 

_Prueba de aceptación:_

Introducir credenciales válidas y pulsar Iniciar sesión. El sistema accede a la pantalla de inicio correspondiente al rol. Introducir una contraseña incorrecta y pulsar Iniciar sesión. El sistema muestra un mensaje de credenciales no válidas. 

Dejar un campo vacío y pulsar Iniciar sesión. El sistema indica que el campo es obligatorio.

<ins>**RF1.2 Listado de socios**<ins>

Como administrador, **quiero** ver un listado de los socios con su número de socio, DNI, nombre y apellidos, email, teléfono y fecha de alta, **para** conocer quiénes forman parte del club. 

_Prueba de aceptación:_

Acceder a la pantalla Socios. Se muestra una tabla con todos los socios y los botones Nuevo socio, Editar y Eliminar.

Acceder con una sesión de socio. El sistema deniega el acceso a la pantalla.

<ins>**RF1.3 Creación de socios**<ins>

Como administrador, **quiero** dar de alta un socio indicando su DNI, nombre y apellidos, email y teléfono, **para** que pueda acceder al sistema y reservar pistas. 

_Prueba de aceptación:_

Pulsar Nuevo socio, rellenar todos los campos y pulsar Guardar. El socio aparece en el listado con número de socio y fecha de alta automáticos.

Introducir un DNI ya registrado y pulsar Guardar. El sistema rechaza el alta e informa de que el DNI ya existe.

Pulsar Cancelar. Se vuelve al listado sin crear el socio.

<ins>**RF1.4 Edición de socios**<ins>

Como administrador, **quiero** modificar los datos de un socio, **para** mantener su información actualizada.

_Prueba de aceptación:_

Cambiar el teléfono y pulsar Guardar cambios. El listado muestra el nuevo teléfono. Vaciar el campo email y pulsar Guardar cambios. El sistema muestra un error y no guarda.

<ins>**RF1.5 Eliminación de socios**<ins>

Como administrador, **quiero** eliminar un socio, **para** dar de baja a quienes dejan de pertenecer al club. 

_Prueba de aceptación:_ 

Pulsar Eliminar y Confirmar sobre un socio sin reservas activas. El socio desaparece del listado. 

Pulsar Eliminar sobre un socio con reservas activas. El sistema impide la eliminación e informa del motivo. 

Pulsar Eliminar y después Cancelar. El socio permanece en el listado.

_**RF2.0 Gestión de pistas**_

<ins>**RF2.1 Listado de pistas**<ins> 

Como Administrador, **quiero** ver un listado de las pistas con su número, superficie, si es cubierta, si tiene luz, precio por hora y estado, **para** conocer las instalaciones del club.

_Prueba de aceptación:_

Acceder a la pantalla Pistas. Se muestra una tabla con todas las pistas y los botones Nueva pista, Editar, Eliminar y Habilitar/Deshabilitar.

Acceder con una sesión de socio. El sistema deniega el acceso a la pantalla.

<ins>**RF2.2 Creación de pistas**<ins>

Como Administrador, **quiero** dar de alta una pista indicando su número, superficie, si es cubierta, si tiene luz y su precio por hora, **para** ampliar las instalaciones disponibles.

_Prueba de aceptación:_

Pulsar Nueva pista, rellenar todos los datos y pulsar Guardar. La pista aparece en el listado con estado habilitada. 

Introducir un número de pista ya existente y pulsar Guardar. El sistema rechaza el alta e informa de que el número existe.

Introducir un precio negativo o vacío y pulsar Guardar. El sistema muestra un error de validación y no guarda.

Pulsar Cancelar. Se vuelve al listado sin crear la pista.

<ins>**RF2.3 Edición de pistas**<ins> 

Como Administrador, **quiero** modificar las características de una pista (superficie, cubierta, luz, precio por hora), **para** mantener sus datos actualizados. 

_Prueba de aceptación:_

Pulsar Editar, cambiar el precio por hora y pulsar Guardar cambios. El listado muestra el nuevo precio.

Vaciar la superficie y pulsar Guardar cambios. El sistema muestra un error de validación y no guarda.

Cambiar el precio de una pista con reservas ya confirmadas. Las reservas existentes conservan el precio con el que se hicieron.

<ins>**RF2.4 Eliminación de pistas**<ins>

Como Administrador, **quiero** eliminar una pista, **para** retirar del sistema las que ya no existen.

_Prueba de aceptación:_

Pulsar Eliminar sobre una pista sin reservas futuras ni mantenimiento activo y pulsar Confirmar. La pista desaparece del listado. 

Pulsar Eliminar y después Cancelar. La pista permanece en el listado.

Pulsar Eliminar sobre una pista con reservas futuras activas o un parte de mantenimiento activo. El sistema impide la eliminación e informa del motivo.

_**RF3.0 Gestión de reservas**_

<ins>**RF3.1 Listado de reservas**<ins> 

Como socio, **quiero** ver un listado de mis reservas con su código, pista, fecha, hora de inicio y fin, precio total y estado, **para** saber qué tengo reservado y qué he usado. 

_Prueba de aceptación:_ 

Acceder a Mis reservas como socio con reservas. Se muestran solo sus reservas, en las pestañas Activas y Pasadas.

Acceder como socio sin reservas. Se muestra un mensaje de lista vacía.

Acceder como administrador. Se muestran las reservas de todos los socios.

<ins>**RF3.2 Creación de reservas**<ins>

Como socio, **quiero** reservar una pista en una fecha y franja concretas, y añadir artículos extra si los necesito, **para** poder jugar con todo lo necesario.

_Prueba de aceptación:_

Reservar una pista y franja libres y pulsar Confirmar reserva. La reserva aparece en Mis reservas.

Reservar una franja ya ocupada en esa pista (RN.01). El sistema bloquea la operación por conflicto de ocupación.

Confirmar una tercera reserva con 2 activas (RN.02). El sistema la deniega por límite máximo.

Reservar una pista con mantenimiento activo (RN.04). El sistema no lo permite.

Reservar para dentro de 30 días (RN.06). El sistema lo deniega por superar el horizonte de reserva. 

<ins>**RF3.3 Modificación de reservas**<ins>

Como socio, **quiero** cambiar la fecha, la franja o los artículos de una reserva activa, **para** adaptarla a mis necesidades sin cancelarla.

_Prueba de aceptación:_ 

Cambiar a una franja libre y pulsar Guardar cambios. La reserva muestra la nueva franja. 

Cambiar a una franja ocupada en esa pista (RN.01). El sistema rechaza el cambio por conflicto de ocupación. 

Cambiar la cantidad de un artículo y pulsar Guardar cambios. El precio total se actualiza. Pulsar Volver. La reserva no se modifica.

<ins>**RF3.4 Cancelación de reservas**<ins>

Como socio, **quiero** cancelar una reserva activa, **para** liberar la pista cuando no voy a usarla.

_Prueba de aceptación:_

Cancelar una reserva de las 20:00 h a las 07:00 h del mismo día, 13 h antes (RN.03). Se cancela sin penalización.

Cancelar la misma reserva a las 12:00 h, 8 h antes (RN.03). El sistema deniega la devolución por incumplimiento de antelación.

Pulsar Volver en la ventana de confirmación. La reserva permanece activa.

_**RF4.0 Gestión de mantenimientos**_

<ins>**RF4.1 Listado de mantenimientos**<ins>

Como administrador, **quiero** ver un listado de los mantenimientos con su pista, fecha de inicio, fecha de fin, descripción, ticket de incidencia y estado, **para** saber cuáles están en curso y cuáles se han realizado. 

_Prueba de aceptación:_ 

Acceder a la pantalla Mantenimientos. Se muestran los activos y el histórico de los finalizados, con los botones Nuevo mantenimiento, Editar y Finalizar. 

Acceder con una sesión de socio. El sistema deniega el acceso a la pantalla.

<ins>**RF4.2 Registro de mantenimientos**<ins> 

Como administrador, **quiero** registrar un mantenimiento indicando la pista, la fecha de inicio, la fecha de fin (opcional), la descripción y el ticket de incidencia, **para** que la pista no se pueda reservar mientras dura. 

_Prueba de aceptación:_ 

Rellenar los datos y pulsar Guardar (RN.04). El mantenimiento aparece como activo y la pista queda bloqueada esos días.

Registrar un mantenimiento sobre una reserva activa (RN.04). El sistema lo rechaza e informa del conflicto.

Indicar una fecha de fin anterior a la de inicio. El sistema muestra un error de validación.

<ins>**RF4.3 Edición de mantenimientos**<ins>

Como administrador, **quiero** modificar un mantenimiento activo, **para** ajustar sus fechas, su descripción o su ticket de incidencia.

_Prueba de aceptación:_

Ampliar la fecha de fin y pulsar Guardar cambios. El bloqueo de la pista se actualiza.

Ampliar el periodo hasta una fecha con una reserva activa (RN.04). El sistema rechaza el cambio e informa del conflicto.

Pulsar Cancelar. El mantenimiento no se modifica.

<ins>**RF4.4 Finalización de mantenimientos**<ins>

Como administrador, **quiero** finalizar un mantenimiento, **para** que la pista vuelva a estar disponible.

_Prueba de aceptación:_

Pulsar Finalizar y Confirmar. El mantenimiento pasa a finalizado, se conserva en el histórico y la pista vuelve a estar disponible.

Pulsar Finalizar y después Cancelar. El mantenimiento sigue activo.


#### 4.1.1. Requisitos de información
R.I.01. Información de Usuarios 
Como Socio / Administrador **quiero** consultar los datos personales del usuario (DNI, nombre, email, teléfono y fecha de alta) **para** gestionar la identificación dentro del club.

R.I.02. Información de Pistas 
Como Socio / Administrador **quiero** consultar las características de cada pista (número, superficie, si es cubierta, con luz y precio por hora) **para** elegir la instalación adecuada. 

R.I.03. Historial de Reservas del Socio 
Como Socio **quiero** consultar el listado de mis reservas activas y pasadas **para** llevar un control de mis partidas e importes pagados.  

R.I.04. Ocupación Diaria de Pistas 
Como Administrador **quiero** consultar la parrilla diaria de ocupación de todas las pistas **para** conocer qué pistas están libres, reservadas o bloqueadas.

#### 4.1.2. Reglas de negocio
R.N.01. Exclusividad de Reserva por Pista 
Una pista sólo puede tener una única reserva activa en la misma fecha y franja horaria. 

Prueba 1: Intentar registrar una reserva para la Pista 1 el 20/10/2026 a las 10:00 h habiendo ya una reserva confirmada en ese tramo. El sistema debe bloquear la operación e informar de un conflicto de ocupación. 

Prueba 2: Solicitar reserva para la Pista 1 en un tramo posterior (11:30 h) del mismo día. Comprobar que el sistema confirma la reserva correctamente.

R.N.02. Límite de Reservas Activas por Socio 
Un socio no puede tener más de 2 reservas activas simultáneas en el sistema para evitar el acaparamiento de pistas. 

Prueba 1:Seleccionar un socio que posea 2 reservas activas para días futuros e intentar asignarle una 3ª reserva. El sistema debe denegar la acción indicando que ha alcanzado el límite máximo. 

Prueba 2: Proceder a cancelar una de las dos reservas del socio e intentar de nuevo registrar la reserva. Comprobar que la operación resulta exitosa.

R.N.03. Antelación Mínima para Cancelación
Una reserva solo puede ser cancelada sin coste económico si se solicita con un mínimo de 12 horas de antelación respecto al inicio del horario reservado.

Prueba 1:Cancelar una reserva programada para las 20:00 h solicitándolo a las 07:00 h del mismo día (13 h de antelación). Comprobar que se procesa sin penalización.

Prueba 2:Intentar cancelar la misma reserva a las 12:00 h (8 h de antelación). Comprobar que el sistema deniega la devolución por incumplimiento de antelación.

R.N.04. Incompatibilidad por Mantenimiento 
Una pista marcada con un registro de mantenimiento activo en un horario determinado no puede ser reservada por ningún socio.  

Prueba 1:Solicitar disponibilidad de la Pista 3 durante una fecha y hora en la que tiene registrado un parte de mantenimiento. La Pista 3 no debe aparecer en el listado de pistas disponibles. 


Prueba 2: Registrar un mantenimiento para la Pista 3 el 20/10/2026 de 10:00 h a 12:00 h. Consultar la disponibilidad de esa pista a las 13:00 h del mismo día. La Pista 3 debe aparecer en el listado de pistas disponibles.


R.N.05. Antelación de máxima Reserva
Un socio solo puede reservar con un máximo de 14 días de antelación. Así se evita bloquear el calendario con reservas muy lejanas.

Prueba 1: Intentar reservar una pista para dentro de 30 días. El sistema debe denegarla indicando que supera el horizonte de reserva.

Prueba 2: Reservar para dentro de 7 días. La reserva debe confirmarse.


### 4.2. Mapa de historias de usuario (opcional)

### 4.3. Requisitos no funcionales (opcional)

**R.N.F. 01. Título requisito no funcional**
Como [tipo de usuario]
quiero [servicio]
para [razón]

R.N.F.01. Rendimiento: Como Socio **quiero** que el listado de pistas disponibles se muestre en menos de 3 segundos **para** poder reservar con rapidez. 

R.N.F.02. Usabilidad: Como Socio **quiero** poder completar una reserva en un máximo de 4 pasos **para** reservar de forma rápida y  sin formación previa.  

R.N.F.03. Disponibilidad: Como Administrador **quiero** que el sistema esté disponible el 99 % del tiempo cada mes **para** que los socios puedan reservar a cualquier hora.  

R.N.F.04. Seguridad: Como Socio **quiero** que el acceso requiera autenticación **para** que solo los usuarios registrados puedan operar con él.

R.N.F.05. Protección de datos: Como Socio **quiero** que mis datos personales (DNI, email, teléfono) solo sean visibles para mí y **para** el administrador y se traten conforme al RGPD para proteger mi privacidad.

R.N.F.06. Fiabilidad: Como Socio **quiero** que el sistema soporte varios usuarios reservando a la vez sin generar reservas duplicadas **para** que la integridad de las reservas se mantenga.  

R.N.F.07. Portabilidad: Como Socio **quiero** acceder desde los navegadores actuales (Chrome, Firefox, Edge, Safari) y desde móvil **para** reservar desde cualquier dispositivo.

R.N.F.08. Persistencia/Copias de seguridad: Como Administrador **quiero** que se realice una copia de seguridad diaria de los datos **para** no perder el histórico de reservas y mantenimientos

-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

<img width="991" height="974" alt="image" src="https://github.com/user-attachments/assets/4f43516e-c60b-40cf-a71a-4a3e3c2e1d56" />




### 5.2. Escenarios de prueba

**Escenario 1**:
<img width="344" height="393" alt="image" src="https://github.com/user-attachments/assets/868b9f94-033d-4420-bc3b-d54db2ed3e35" />

**Escenario 2**:
<img width="509" height="131" alt="image" src="https://github.com/user-attachments/assets/4716e1d7-6406-4cc2-b970-80d4b99a24d2" />




## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.

### 6. Matriz de trazabilidad

| Requisitos / Elementos del Modelo | Usuario | Socio | Administrador | Pista | Reserva | Articulo | Mantenimiento | ReservaPista | ReservaArticulo | realiza | incluye | contiene | requiere | {completa, disjunta} | {RN.01} | {RN.02} | {RN.03} | {RN.04} | {RN.Deuda >500€} |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **R.I.01 (Info Usuarios)** | X | X | X | | | | | | | | | | | X | | | | | |
| **R.I.02 (Info Pistas)** | | | | X | | | | | | | | | | | | | | | |
| **R.I.03 (Historial Socio)** | | X | | | X | X | | X | X | X | X | X | | | | | | | |
| **R.I.04 (Parrilla Diaria)** | | | X | X | X | | X | X | | | X | | X | | | | | | |
| **R.N.01 (Exclusividad Pista)** | | | | X | X | | | X | | | X | | | | X | | | | |
| **R.N.02 (Límite 2 Reservas)** | | X | | | X | | | | | X | | | | | | X | | | |
| **R.N.03 (Antelación 12h)** | | | | | X | | | | | | | | | | | | X | | |
| **R.N.04 (Bloqueo Manten.)** | | | | X | X | | X | X | | | X | | X | | | | | X | |
| **R.N.Deuda (Límite Deuda >500€)** | | X | | | X | | | | | X | | | | | | | | | X |


-- fin entregable 2 --

## 7. Modelo relacional en 3FN

usuarios(id, dni, nombre, email, telefono)
  PK(id)
  AK(dni)
  AK(email)

socios(id, usuarioId, numeroSocio, fechaAlta)
  PK(id)
  AK(usuarioId)
  AK(numeroSocio)
  FK(usuarioId)/usuarios

administradores(id, usuarioId, codigoEmpleado)
  PK(id)
  AK(usuarioId)
  AK(codigoEmpleado)
  FK(usuarioId)/usuarios

reservas(id, socioId, codigoReserva, fecha, horaInicio, horaFin, estado, fechaPago)
  PK(id)
  AK(codigoReserva)
  FK(socioId)/socios

pistas(id, numero, precioHora, superficie, esCubierta)
  PK(id)
  AK(numero)

articulos(id, nombre, precio)
  PK(id)

reservasPista(id, reservaId, pistaId, precio)
  PK(id)
  AK(reservaId, pistaId)
  FK(reservaId)/reservas
  FK(pistaId)/pistas

ReservasArticulo(id, reservaId, articuloId, cantidad, precio)
  PK(id)
  AK(reservaId, articuloId)
  FK(reservaId)/reservas
  FK(articuloId)/articulos

mantenimientos(id, pistaId, codigoParte, fechaInicio, fechaFin, descripcion, estado)
  PK(id)
  AK(codigoParte)
  FK(pistaId)/pistas

### 7.1.  Justificación de la estrategia de transformación de jerarquías

Para trasladar al modelo relacional la generalización entre la superclase abstracta `Usuario` y sus subclases `Socio` y `Administrador` (definida con restricción `{completa, disjunta}`), se han evaluado las tres estrategias estándar de transformación:

1. **Una única tabla para toda la jerarquía (descartada):** Consistiría en agrupar todos los atributos en una sola tabla `usuarios`. Se descarta porque obligaría a admitir valores nulos (`NULL`) en los campos propios de los socios (`numeroSocio`, `fechaAlta`) cuando se registre un administrador, además de impedir que las claves ajenas de `reservas` apunten exclusivamente a los socios sin disparadores adicionales.
2. **Una tabla solo por cada subclase concreta (descartada):** Consistiría en crear únicamente `socios` y `administradores` replicando los atributos comunes (`dni`, `nombre`, `email`, `telefono`). Aunque es viable al tratarse de una jerarquía `{completa}`, se descarta porque introduce redundancia estructural y dificulta controlar mediante clave alternativa (`UNIQUE`) que no existan un socio y un administrador con el mismo `dni` o `email`.
3. **Una tabla por cada clase de la jerarquía (opción elegida):** Se crea una tabla padre `usuarios` con la clave primaria (`id`) y los atributos comunes, y dos tablas hijas (`socios` y `administradores`) cuya clave primaria (`usuarioId`) actúa a su vez como clave ajena (`FK`) referenciando a `usuarios(id)`. Aunque esta alternativa requiere realizar operaciones `JOIN` entre `usuarios` y `socios` para consultar los datos completos de un cliente, se elige porque evita valores nulos innecesarios, mantiene la unicidad global de `dni` y `email` en `usuarios`, permite que `reservas` referencie directamente a `socios(usuarioId)` y deja la tabla `administradores` preparada para futuras ampliaciones del perfil de gestión.

**Control de las restricciones `{disjunta}` y `{completa}` en MariaDB:**
* **Disjunta (`{disjunta}`):** Dado que SQL no permite restringir de forma declarativa la exclusión mutua entre dos tablas hijas, se implementa mediante los disparadores `tSocioDisjunto` y `tAdministradorDisjunto`, que impiden que un mismo `usuarioId` exista simultáneamente en `socios` y `administradores`.
* **Completa (`{completa}`):** Se controla encapsulando el alta de usuarios en procedimientos almacenados transaccionales (`pRegistrarSocio`), de modo que toda inserción en `usuarios` vaya acompañada en la misma transacción de su correspondiente alta en una subclase, evitando registros huérfanos sin rol asignado.



### 8. Matriz de trazabilidad MC/SQL (opcional):

- Restricciones sobre el MC / Elementos del modelo tecnológico (SQL) (Triggers, checks, etc.)
- Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3

### 8. Matriz de trazabilidad MC/SQL (opcional):

* Restricciones sobre el MC / Elementos del modelo tecnológico (SQL) (Triggers, checks, etc.)
* Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3
### 8. Matriz de trazabilidad MC/SQL (opcional):

* Restricciones sobre el MC / Elementos del modelo tecnológico (SQL) (Triggers, checks, etc.)
* Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3

| Elementos SQL / Restricciones MC | `{completa, disjunta}` | `RN.01` (Exclusividad pista) | `RN.02` (Máx. 2 reservas) | `RN.03` (Antelación 12h) | `RN.04` (Bloqueo manten.) | `RN.Deuda` (Máx. 500€) | Mult. `0..5` artículos | `AK`, dominios y oblig. (`1`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`usuarios`** | X | | | | | | | X |
| **`socios`** | X | | X | | | X | | X |
| **`administradores`** | X | | | | | | | |
| **`pistas`** | | X | | | X | | | X |
| **`articulos`** | | | | | | | X | X |
| **`reservas`** | | X | X | X | X | X | X | X |
| **`reservasPista`** | | X | | | X | X | | X |
| **`ReservasArticulo`** | | | | | | X | X | X |
| **`mantenimientos`** | | | | | X | | | X |
| **`tNuevaReserva`** | | | X | | | X | | |
| **`tPistaDisponible`** | | X | | | X | | | |
| **`tMaxArticulos`** | | | | | | | X | |
| **`tCancelacion`** | | | | X | | | | |
| **`tSocioDisjunto`** | X | | | | | | | |
| **`tAdministradorDisjunto`** | X | | | | | | | |
| **`CONST: PK / FK` (`CREATE TABLE`)** | X | | | | | | | X |
| **`CONST: UNIQUE` (`CREATE TABLE`)** | | | | | | | | X |
| **`CONST: CHECK / ENUM / NOT NULL` (`CREATE TABLE`)** | | | | | | | | X |



Se consideran todo tipo de constraints declarativas (aquellas definidas durante el CREATE TABLE).
-- fin entregable 3 --

## Referencias


