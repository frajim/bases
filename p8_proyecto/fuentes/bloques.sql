CONNECT p8/p8;



CREATE OR REPLACE FUNCTION NUM_RESIDENTES_HAB (p_numhab HABITACION.numero%TYPE)
RETURN NUMBER
IS
    total NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO total
    FROM RESIDENTE
    WHERE numhab = p_numhab;
    RETURN total;
END;
/



CREATE OR REPLACE FUNCTION STOCK_MEDICAMENTO (p_codmedica MEDICAMENTO.codigo%TYPE)
RETURN NUMBER
IS
    stockactual MEDICAMENTO.stock%TYPE;
BEGIN
    SELECT stock INTO stockactual
    FROM MEDICAMENTO
    WHERE UPPER(codigo) = UPPER(p_codmedica);
    RETURN stockactual;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN -1;
END;
/



CREATE OR REPLACE FUNCTION TOTAL_PLAZAS_LIBRES
RETURN NUMBER
IS
    capacidad_total NUMBER := 0;
    ocupadas NUMBER := 0;
BEGIN
    SELECT SUM(capacidad) INTO capacidad_total FROM HABITACION;
    SELECT COUNT(*) INTO ocupadas FROM RESIDENTE;
    RETURN capacidad_total - ocupadas;
END;
/



CREATE OR REPLACE PROCEDURE ACTUALIZAR_STOCK_MED (
    p_codmedica MEDICAMENTO.codigo%TYPE,
    p_cantidad NUMBER
)
IS
    stocknuevo MEDICAMENTO.stock%TYPE;
    stock_negativo EXCEPTION;
    PRAGMA EXCEPTION_INIT(stock_negativo, -02290);
BEGIN
    UPDATE MEDICAMENTO
    SET stock = stock + p_cantidad
    WHERE UPPER(codigo) = UPPER(p_codmedica);
    IF SQL%NOTFOUND THEN
        RAISE_APPLICATION_ERROR(-20000, 'No existe el medicamento ' || p_codmedica);
    END IF;
    SELECT stock INTO stocknuevo
    FROM MEDICAMENTO
    WHERE UPPER(codigo) = UPPER(p_codmedica);
    DBMS_OUTPUT.PUT_LINE('Stock antes: ' || TO_CHAR(stocknuevo - p_cantidad));
    DBMS_OUTPUT.PUT_LINE('Stock ahora: ' || stocknuevo);
    COMMIT;
EXCEPTION
    WHEN stock_negativo THEN
        DBMS_OUTPUT.PUT_LINE('No se actualiza, el stock quedaria negativo');
END;
/



CREATE OR REPLACE PROCEDURE LISTADO_FAMILIARES_RES (p_dnires RESIDENTE.dni%TYPE)
IS
    CURSOR c_familiares IS
        SELECT f.nombre, f.apellido1, e.parentesco, f.telefono
        FROM FAMILIAR f, EMPARENTAR e
        WHERE f.dni = e.dnifam AND UPPER(e.dnires) = UPPER(p_dnires);
    total NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Familiares de ' || p_dnires);
    FOR registro IN c_familiares LOOP
        DBMS_OUTPUT.PUT_LINE(registro.nombre || ' ' || registro.apellido1 || ' (' || registro.parentesco || ') Tel ' || registro.telefono);
        total := total + 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total: ' || total);
END;
/



CREATE OR REPLACE PROCEDURE ALTA_PRESCRIPCION (
    p_dnimed PRESCRIBIR.dnimed%TYPE,
    p_dnires PRESCRIBIR.dnires%TYPE,
    p_codmedica PRESCRIBIR.codmedica%TYPE,
    p_fecha_inicio PRESCRIBIR.fecha_inicio%TYPE,
    p_fecha_fin PRESCRIBIR.fecha_fin%TYPE,
    p_dosis PRESCRIBIR.dosis%TYPE,
    p_frecuencia PRESCRIBIR.frecuencia%TYPE
)
IS
    stockactual NUMBER;
    fk_no_existe EXCEPTION;
    PRAGMA EXCEPTION_INIT(fk_no_existe, -02291);
BEGIN
    stockactual := STOCK_MEDICAMENTO(p_codmedica);
    IF stockactual = -1 THEN
        RAISE_APPLICATION_ERROR(-20002, 'No existe el medicamento ' || p_codmedica);
    ELSIF stockactual = 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Sin stock de ' || p_codmedica);
    ELSE
        INSERT INTO PRESCRIBIR (dnimed, dnires, codmedica, fecha_inicio, fecha_fin, dosis, frecuencia)
        VALUES (p_dnimed, p_dnires, p_codmedica, p_fecha_inicio, p_fecha_fin, p_dosis, p_frecuencia);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Prescripcion guardada');
    END IF;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Ya existe esa prescripcion en esa fecha');
    WHEN fk_no_existe THEN
        DBMS_OUTPUT.PUT_LINE('El medico o el residente no existen');
END;
/



CREATE OR REPLACE PROCEDURE INFORME_ACTIVIDAD (p_codact ACTIVIDAD.codigo%TYPE)
IS
    CURSOR c_part IS
        SELECT r.nombre, r.apellido1, p.fecha, p.observaciones
        FROM RESIDENTE r, PARTICIPAR p
        WHERE r.dni = p.dnires AND UPPER(p.codact) = UPPER(p_codact)
        ORDER BY p.fecha;
    total NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Participantes en ' || p_codact);
    FOR registro IN c_part LOOP
        DBMS_OUTPUT.PUT_LINE(TO_CHAR(registro.fecha, 'DD/MM/YYYY') || ' - ' || registro.nombre || ' ' || registro.apellido1 || ': ' || registro.observaciones);
        total := total + 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total: ' || total);
END;
/



CREATE OR REPLACE TRIGGER CONTROL_CAPACIDAD_HAB
BEFORE INSERT ON RESIDENTE
FOR EACH ROW
DECLARE
    ocupados NUMBER;
    maximo HABITACION.capacidad%TYPE;
BEGIN
    SELECT COUNT(*) INTO ocupados
    FROM RESIDENTE
    WHERE numhab = :NEW.numhab;
    SELECT capacidad INTO maximo
    FROM HABITACION
    WHERE numero = :NEW.numhab;
    IF ocupados >= maximo THEN
        RAISE_APPLICATION_ERROR(-20001, 'La habitacion ' || :NEW.numhab || ' esta llena');
    END IF;
END;
/