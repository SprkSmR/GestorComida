-- =============================================
-- KITCHEN MANAGER
-- Initial schema: Catalog
-- =============================================

-- Stores / places where ingredients are purchased
CREATE TABLE Lugar (
    id_lugar INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,

    CONSTRAINT lugar_nombre_not_empty
        CHECK (BTRIM(nombre) <> '')
);


-- Ingredients
CREATE TABLE Ingrediente (
    id_ingrediente INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    unidad_base VARCHAR(3) NOT NULL,
    imagen TEXT,

    CONSTRAINT ingrediente_nombre_not_empty
        CHECK (BTRIM(nombre) <> ''),

    CONSTRAINT ingrediente_unidad_base_valid
        CHECK (unidad_base IN ('g', 'ml', 'pza'))
);


-- Recipes
CREATE TABLE Receta (
    id_receta INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    link TEXT,
    descripcion TEXT,

    CONSTRAINT receta_nombre_not_empty
        CHECK (BTRIM(nombre) <> '')
);


-- Ingredients used by each recipe
CREATE TABLE RecetaIngrediente (
    id_receta INTEGER NOT NULL,
    id_ingrediente INTEGER NOT NULL,
    cantidad_base NUMERIC(12, 3) NOT NULL,

    PRIMARY KEY (id_receta, id_ingrediente),

    CONSTRAINT recetaingrediente_cantidad_positive
        CHECK (cantidad_base > 0),

    CONSTRAINT recetaingrediente_receta_fk
        FOREIGN KEY (id_receta)
        REFERENCES Receta (id_receta)
        ON DELETE CASCADE,

    CONSTRAINT recetaingrediente_ingrediente_fk
        FOREIGN KEY (id_ingrediente)
        REFERENCES Ingrediente (id_ingrediente)
        ON DELETE RESTRICT
);


-- Indexes for common lookups
CREATE INDEX idx_recetaingrediente_ingrediente
    ON RecetaIngrediente (id_ingrediente);