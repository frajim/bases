CONNECT p8/p8;



INSERT INTO HABITACION (numero, planta, tipo, capacidad) VALUES (101, 1, 'INDIVIDUAL', 1);
INSERT INTO HABITACION (numero, planta, tipo, capacidad) VALUES (102, 1, 'COMPARTIDA', 2);
INSERT INTO HABITACION (numero, planta, tipo, capacidad) VALUES (201, 2, 'INDIVIDUAL', 1);
INSERT INTO HABITACION (numero, planta, tipo, capacidad) VALUES (202, 2, 'COMPARTIDA', 2);



INSERT INTO RESIDENTE (dni, nombre, apellido1, apellido2, fecha_nacimiento, fecha_ingreso, grado_dependencia, observaciones, numhab) VALUES ('22222222B', 'Carlos', 'Garcia', 'Lopez', TO_DATE('15/03/1940','DD/MM/YYYY'), TO_DATE('10/01/2025','DD/MM/YYYY'), 'GRADO II', 'Hipertension controlada', 101);
INSERT INTO RESIDENTE (dni, nombre, apellido1, apellido2, fecha_nacimiento, fecha_ingreso, grado_dependencia, observaciones, numhab) VALUES ('33333333C', 'Maria', 'Martinez', 'Ruiz', TO_DATE('22/08/1938','DD/MM/YYYY'), TO_DATE('05/03/2025','DD/MM/YYYY'), 'GRADO III', 'Movilidad reducida', 102);
INSERT INTO RESIDENTE (dni, nombre, apellido1, apellido2, fecha_nacimiento, fecha_ingreso, grado_dependencia, observaciones, numhab) VALUES ('44444444D', 'Jose', 'Fernandez', 'Diaz', TO_DATE('04/11/1945','DD/MM/YYYY'), TO_DATE('20/06/2026','DD/MM/YYYY'), 'GRADO I', 'Sin alergias conocidas', 102);



INSERT INTO FAMILIAR (dni, nombre, apellido1, apellido2, telefono, email) VALUES ('55555555E', 'Laura', 'Garcia', 'Perez', '600111222', 'laura.garcia@email.com');
INSERT INTO FAMILIAR (dni, nombre, apellido1, apellido2, telefono, email) VALUES ('66666666F', 'Miguel', 'Martinez', 'Gomez', '600333444', 'miguel.mtz@email.com');
INSERT INTO FAMILIAR (dni, nombre, apellido1, apellido2, telefono, email) VALUES ('77777777G', 'Elena', 'Fernandez', 'Sanz', '600555666', 'elena.fdez@email.com');



INSERT INTO EMPARENTAR (dnires, dnifam, parentesco) VALUES ('22222222B', '55555555E', 'HIJA');
INSERT INTO EMPARENTAR (dnires, dnifam, parentesco) VALUES ('33333333C', '66666666F', 'HIJO');
INSERT INTO EMPARENTAR (dnires, dnifam, parentesco) VALUES ('44444444D', '77777777G', 'SOBRINA');



INSERT INTO EMPLEADO (dni, nombre, apellido1, apellido2, telefono, direccion, salario, turno) VALUES ('11111111A', 'Ana', 'Lopez', 'Sanchez', '611111111', 'C/ Mayor 12', 2800.00, 'MANANA');
INSERT INTO EMPLEADO (dni, nombre, apellido1, apellido2, telefono, direccion, salario, turno) VALUES ('88888888H', 'Pedro', 'Navarro', 'Gil', '622222222', 'Av. Libertad 45', 2600.00, 'TARDE');
INSERT INTO EMPLEADO (dni, nombre, apellido1, apellido2, telefono, direccion, salario, turno) VALUES ('99999999J', 'Sofia', 'Torres', 'Vega', '633333333', 'C/ Sol 8', 1950.00, 'MANANA');
INSERT INTO EMPLEADO (dni, nombre, apellido1, apellido2, telefono, direccion, salario, turno) VALUES ('12121212K', 'David', 'Molina', 'Cruz', '644444444', 'C/ Luna 3', 1550.00, 'NOCHE');



INSERT INTO MEDICO (dni, num_colegiado, especialidad) VALUES ('11111111A', 'MED-1001', 'GERIATRIA');
INSERT INTO MEDICO (dni, num_colegiado, especialidad) VALUES ('88888888H', 'MED-1002', 'MEDICINA GENERAL');



INSERT INTO ENFERMERO (dni, num_colegiado, area) VALUES ('99999999J', 'ENF-2001', 'PLANTA 1');



INSERT INTO CUIDADOR (dni, certificado_dependencia) VALUES ('12121212K', 'S');



INSERT INTO MEDICAMENTO (codigo, nombre, principio_activo, formato, stock) VALUES ('MED01', 'Paracetamol 1g', 'Paracetamol', 'COMPRIMIDOS', 120);
INSERT INTO MEDICAMENTO (codigo, nombre, principio_activo, formato, stock) VALUES ('MED02', 'Enalapril 10mg', 'Enalapril', 'COMPRIMIDOS', 60);
INSERT INTO MEDICAMENTO (codigo, nombre, principio_activo, formato, stock) VALUES ('MED03', 'Ibuprofeno 600mg', 'Ibuprofeno', 'SOBRES', 45);



INSERT INTO PRESCRIBIR (dnimed, dnires, codmedica, fecha_inicio, fecha_fin, dosis, frecuencia) VALUES ('11111111A', '22222222B', 'MED02', TO_DATE('12/01/2025','DD/MM/YYYY'), NULL, '1 comprimido', 'Cada 24 horas');
INSERT INTO PRESCRIBIR (dnimed, dnires, codmedica, fecha_inicio, fecha_fin, dosis, frecuencia) VALUES ('11111111A', '22222222B', 'MED01', TO_DATE('01/12/2026','DD/MM/YYYY'), TO_DATE('10/12/2026','DD/MM/YYYY'), '1 comprimido', 'Cada 8 horas');
INSERT INTO PRESCRIBIR (dnimed, dnires, codmedica, fecha_inicio, fecha_fin, dosis, frecuencia) VALUES ('88888888H', '33333333C', 'MED01', TO_DATE('05/12/2026','DD/MM/YYYY'), NULL, '1 comprimido', 'Si hay dolor');



INSERT INTO ACTIVIDAD (codigo, nombre, descripcion, sala, dia_semana, hora) VALUES ('ACT01', 'Gimnasia suave', 'Movilidad articular', 'Sala Polivalente', 'LUNES', '10:30');
INSERT INTO ACTIVIDAD (codigo, nombre, descripcion, sala, dia_semana, hora) VALUES ('ACT02', 'Taller de memoria', 'Ejercicios cognitivos', 'Biblioteca', 'MIERCOLES', '17:00');
INSERT INTO ACTIVIDAD (codigo, nombre, descripcion, sala, dia_semana, hora) VALUES ('ACT03', 'Bingo', 'Ocio grupal', 'Comedor', 'VIERNES', '18:00');



INSERT INTO PARTICIPAR (dnires, codact, fecha, observaciones) VALUES ('22222222B', 'ACT01', TO_DATE('07/12/2026','DD/MM/YYYY'), 'Buena participacion');
INSERT INTO PARTICIPAR (dnires, codact, fecha, observaciones) VALUES ('22222222B', 'ACT02', TO_DATE('09/12/2026','DD/MM/YYYY'), 'Completa los ejercicios');
INSERT INTO PARTICIPAR (dnires, codact, fecha, observaciones) VALUES ('44444444D', 'ACT03', TO_DATE('11/12/2026','DD/MM/YYYY'), 'Muy animado');
INSERT INTO PARTICIPAR (dnires, codact, fecha, observaciones) VALUES ('33333333C', 'ACT01', TO_DATE('14/12/2026','DD/MM/YYYY'), 'Necesita apoyo en los ejercicios');
INSERT INTO PARTICIPAR (dnires, codact, fecha, observaciones) VALUES ('44444444D', 'ACT01', TO_DATE('14/12/2026','DD/MM/YYYY'), 'Participa con entusiasmo');



COMMIT;