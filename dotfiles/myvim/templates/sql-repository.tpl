-- ---------------------------------------------------------
-- File        : {{*file_name*}}
-- Author      : {{*author*}}
-- Email       : {{*email*}}
-- Date        : {{*date*}}
-- Description : SQL REPOSITORY Template
-- ---------------------------------------------------------

-- database directives

CREATE FUNCTION add_vals(a INT, b INT) RETURNS INT
BEGIN
    RETURN a + b;
END;

CREATE TABLE {{*struct_name*}} (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

// {{*cursor*}}
{{*end*}}