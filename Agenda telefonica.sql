

CREATE TABLE TipoTelefono (
    IdTipoTelefono SERIAL PRIMARY KEY,
    Descripcion VARCHAR(50) NOT NULL
);

CREATE TABLE TipoDirecciones (
    IdTipoDireccion SERIAL PRIMARY KEY,
    Descripcion VARCHAR(50) NOT NULL
);

-- =========================
-- Entidades principales
-- =========================

CREATE TABLE NumerosTelefono (
    IdTelefono SERIAL PRIMARY KEY,
    CodArea VARCHAR(5) NOT NULL,
    Telefono VARCHAR(10) NOT NULL,
    IdTipoTelefono INTEGER NOT NULL REFERENCES TipoTelefono(IdTipoTelefono)
);

CREATE TABLE Contactos (
    IdContacto SERIAL PRIMARY KEY,
    PrimerNombre VARCHAR(50),
    SegundoNombre VARCHAR(50),
    PrimerApellido VARCHAR(50),
    SegundoApellido VARCHAR(50),
    ApellidoCasada VARCHAR(50),
    FechaNacimiento DATE,
    LugarTrabajo VARCHAR(100)
);

-- NUEVA: Direcciones (físicas o electrónicas)
CREATE TABLE Direcciones (
    IdDireccion SERIAL PRIMARY KEY,
    Direccion VARCHAR(150) NOT NULL,          -- ej: "Av. Siempre Viva 123" o "correo@dominio.com"
    IdTipoDireccion INTEGER NOT NULL          -- referencia al tipo (Física / Email / etc.)
        REFERENCES TipoDirecciones(IdTipoDireccion)
);

-- =========================
-- Tablas de relación (puentes)
-- =========================

-- Contacto <-> Teléfonos (N:M)
CREATE TABLE refContactoTelefonos (
    IdRelacion SERIAL PRIMARY KEY,
    IdContacto INTEGER NOT NULL REFERENCES Contactos(IdContacto) ON DELETE CASCADE,
    IdTelefono INTEGER NOT NULL REFERENCES NumerosTelefono(IdTelefono) ON DELETE CASCADE,
    CONSTRAINT uq_contacto_telefono UNIQUE (IdContacto, IdTelefono)  -- evita duplicados
);

-- NUEVA: Contacto <-> Direcciones (N:M)
CREATE TABLE refContactoDirecciones (
    IdRelacion SERIAL PRIMARY KEY,
    IdContacto INTEGER NOT NULL REFERENCES Contactos(IdContacto) ON DELETE CASCADE,
    IdDireccion INTEGER NOT NULL REFERENCES Direcciones(IdDireccion) ON DELETE CASCADE,
    CONSTRAINT uq_contacto_direccion UNIQUE (IdContacto, IdDireccion) -- evita duplicados
);
