CONNECT system/bdadmin;

CREATE USER p8 IDENTIFIED BY p8;
GRANT CONNECT, RESOURCE, CREATE VIEW TO p8;

CONNECT p8/p8;

CREATE TABLE HABITACION (
    numero NUMBER(4),
    planta NUMBER(2) CONSTRAINT hab_pla_nn NOT NULL,
    tipo VARCHAR2(20) CONSTRAINT hab_tip_nn NOT NULL,
    capacidad NUMBER(2) CONSTRAINT hab_cap_nn NOT NULL,
    CONSTRAINT hab_num_pk PRIMARY KEY (numero),
    CONSTRAINT hab_tip_ch CHECK (tipo IN ('INDIVIDUAL', 'COMPARTIDA')),
    CONSTRAINT hab_cap_ch CHECK (capacidad > 0)
);

CREATE TABLE RESIDENTE (
    dni VARCHAR2(9),
    nombre VARCHAR2(50) CONSTRAINT res_nom_nn NOT NULL,
    apellido1 VARCHAR2(50) CONSTRAINT res_apellido1_nn NOT NULL,
    apellido2 VARCHAR2(50),
    fecha_nacimiento DATE,
    fecha_ingreso DATE CONSTRAINT res_fechai_nn NOT NULL,
    grado_dependencia VARCHAR2(20),
    observaciones VARCHAR2(250),
    numhab NUMBER(4) CONSTRAINT res_num_nn NOT NULL,
    CONSTRAINT res_dni_pk PRIMARY KEY (dni),
    CONSTRAINT res_num_hab_fk FOREIGN KEY (numhab) REFERENCES HABITACION(numero)
);

CREATE TABLE FAMILIAR (
    dni VARCHAR2(9),
    nombre VARCHAR2(50) CONSTRAINT fam_nom_nn NOT NULL,
    apellido1 VARCHAR2(50) CONSTRAINT fam_apellido1_nn NOT NULL,
    apellido2 VARCHAR2(50),
    telefono VARCHAR2(15) CONSTRAINT fam_tel_nn NOT NULL,
    email VARCHAR2(100),
    CONSTRAINT fam_dni_pk PRIMARY KEY (dni)
);

CREATE TABLE EMPARENTAR (
    dnires VARCHAR2(9),
    dnifam VARCHAR2(9),
    parentesco VARCHAR2(30) CONSTRAINT empa_par_nn NOT NULL,
    CONSTRAINT empa_dnir_dnif_pk PRIMARY KEY (dnires, dnifam),
    CONSTRAINT empa_dnir_res_fk FOREIGN KEY (dnires) REFERENCES RESIDENTE(dni),
    CONSTRAINT empa_dnif_fam_fk FOREIGN KEY (dnifam) REFERENCES FAMILIAR(dni)
);

CREATE TABLE EMPLEADO (
    dni VARCHAR2(9),
    nombre VARCHAR2(50) CONSTRAINT emp_nom_nn NOT NULL,
    apellido1 VARCHAR2(50) CONSTRAINT emp_apellido1_nn NOT NULL,
    apellido2 VARCHAR2(50),
    telefono VARCHAR2(15) CONSTRAINT emp_tel_nn NOT NULL,
    direccion VARCHAR2(150),
    salario NUMBER(8,2) CONSTRAINT emp_sal_nn NOT NULL,
    turno VARCHAR2(10) CONSTRAINT emp_tur_nn NOT NULL,
    CONSTRAINT emp_dni_pk PRIMARY KEY (dni),
    CONSTRAINT emp_sal_ch CHECK (salario > 0),
    CONSTRAINT emp_tur_ch CHECK (turno IN ('MANANA', 'TARDE', 'NOCHE'))
);

CREATE TABLE MEDICO (
    dni VARCHAR2(9),
    num_colegiado VARCHAR2(20) CONSTRAINT medico_num_nn NOT NULL,
    especialidad VARCHAR2(50),
    CONSTRAINT medico_dni_pk PRIMARY KEY (dni),
    CONSTRAINT medico_num_uq UNIQUE (num_colegiado),
    CONSTRAINT medico_dni_emp_fk FOREIGN KEY (dni) REFERENCES EMPLEADO(dni)
);

CREATE TABLE ENFERMERO (
    dni VARCHAR2(9),
    num_colegiado VARCHAR2(20) CONSTRAINT enf_num_nn NOT NULL,
    area VARCHAR2(50),
    CONSTRAINT enf_dni_pk PRIMARY KEY (dni),
    CONSTRAINT enf_num_uq UNIQUE (num_colegiado),
    CONSTRAINT enf_dni_emp_fk FOREIGN KEY (dni) REFERENCES EMPLEADO(dni)
);

CREATE TABLE CUIDADOR (
    dni VARCHAR2(9),
    certificado_dependencia CHAR(1),
    CONSTRAINT cui_dni_pk PRIMARY KEY (dni),
    CONSTRAINT cui_cer_ch CHECK (certificado_dependencia IN ('S', 'N')),
    CONSTRAINT cui_dni_emp_fk FOREIGN KEY (dni) REFERENCES EMPLEADO(dni)
);

CREATE TABLE MEDICAMENTO (
    codigo VARCHAR2(10),
    nombre VARCHAR2(100) CONSTRAINT medica_nom_nn NOT NULL,
    principio_activo VARCHAR2(100),
    formato VARCHAR2(50),
    stock NUMBER(6) CONSTRAINT medica_sto_nn NOT NULL,
    CONSTRAINT medica_cod_pk PRIMARY KEY (codigo),
    CONSTRAINT medica_sto_ch CHECK (stock >= 0)
);

CREATE TABLE PRESCRIBIR (
    dnimed VARCHAR2(9),
    dnires VARCHAR2(9),
    codmedica VARCHAR2(10),
    fecha_inicio DATE,
    fecha_fin DATE,
    dosis VARCHAR2(50) CONSTRAINT pre_dos_nn NOT NULL,
    frecuencia VARCHAR2(50) CONSTRAINT pre_fre_nn NOT NULL,
    CONSTRAINT pre_dnim_dnir_codm_feci_pk PRIMARY KEY (dnimed, dnires, codmedica, fecha_inicio),
    CONSTRAINT pre_dnim_medico_fk FOREIGN KEY (dnimed) REFERENCES MEDICO(dni),
    CONSTRAINT pre_dnir_res_fk FOREIGN KEY (dnires) REFERENCES RESIDENTE(dni),
    CONSTRAINT pre_cod_medica_fk FOREIGN KEY (codmedica) REFERENCES MEDICAMENTO(codigo),
    CONSTRAINT pre_fechaf_ch CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
);

CREATE TABLE ACTIVIDAD (
    codigo VARCHAR2(10),
    nombre VARCHAR2(100) CONSTRAINT act_nom_nn NOT NULL,
    descripcion VARCHAR2(250),
    sala VARCHAR2(50),
    dia_semana VARCHAR2(15),
    hora VARCHAR2(5),
    CONSTRAINT act_cod_pk PRIMARY KEY (codigo)
);

CREATE TABLE PARTICIPAR (
    dnires VARCHAR2(9),
    codact VARCHAR2(10),
    fecha DATE,
    observaciones VARCHAR2(250),
    CONSTRAINT par_dni_cod_fec_pk PRIMARY KEY (dnires, codact, fecha),
    CONSTRAINT par_dni_res_fk FOREIGN KEY (dnires) REFERENCES RESIDENTE(dni),
    CONSTRAINT par_cod_act_fk FOREIGN KEY (codact) REFERENCES ACTIVIDAD(codigo)
);