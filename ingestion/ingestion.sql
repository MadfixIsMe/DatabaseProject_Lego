
\set ON_ERROR_STOP on
\connect lego
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.themes (
    id TEXT,
    name TEXT,
    parent_id TEXT
);
TRUNCATE bronze.themes;
\copy bronze.themes FROM 'data/themes.csv' WITH (FORMAT csv, HEADER true)

CREATE TABLE IF NOT EXISTS bronze.sets (
    set_num TEXT,
    name TEXT,
    year TEXT,
    theme_id TEXT,
    num_parts TEXT
);
TRUNCATE bronze.sets;
\copy bronze.sets FROM 'data/sets.csv' WITH (FORMAT csv, HEADER true)

CREATE TABLE IF NOT EXISTS bronze.inventories (
    id TEXT,
    version TEXT,
    set_num TEXT
);
TRUNCATE bronze.inventories;
\copy bronze.inventories FROM 'data/inventories.csv' WITH (FORMAT csv, HEADER true)

CREATE TABLE IF NOT EXISTS bronze.inventory_sets (
    inventory_id TEXT,
    set_num TEXT,
    quantity TEXT
);
TRUNCATE bronze.inventory_sets;
\copy bronze.inventory_sets FROM 'data/inventory_sets.csv' WITH (FORMAT csv, HEADER true)

CREATE TABLE IF NOT EXISTS bronze.inventory_parts (
    inventory_id TEXT,
    part_num TEXT,
    color_id TEXT,
    quantity TEXT,
    is_spare TEXT
);
TRUNCATE bronze.inventory_parts;
\copy bronze.inventory_parts FROM 'data/inventory_parts.csv' WITH (FORMAT csv, HEADER true)

CREATE TABLE IF NOT EXISTS bronze.parts (
    part_num TEXT,
    name TEXT,
    part_cat_id TEXT
);
TRUNCATE bronze.parts;
\copy bronze.parts FROM 'data/parts.csv' WITH (FORMAT csv, HEADER true)

CREATE TABLE IF NOT EXISTS bronze.part_categories (
    id TEXT,
    name TEXT
);
TRUNCATE bronze.part_categories;
\copy bronze.part_categories FROM 'data/part_categories.csv' WITH (FORMAT csv, HEADER true)

CREATE TABLE IF NOT EXISTS bronze.colors (
    id TEXT,
    name TEXT,
    rgb TEXT,
    is_trans TEXT
);
TRUNCATE bronze.colors;
\copy bronze.colors FROM 'data/colors.csv' WITH (FORMAT csv, HEADER true)