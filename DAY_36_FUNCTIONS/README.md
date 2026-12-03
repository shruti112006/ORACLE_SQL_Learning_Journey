
Functions in PL/SQL
A Function in PL/SQL is a named PL/SQL block that performs a specific task and must return a value.

Functions are mainly used to perform calculations, process data, and return results.

* Syntax

CREATE OR REPLACE FUNCTION function_name(parameter1 datatype, parameter2 datatype)

RETURN return_datatype

IS
    -- Declaration section

BEGIN
    -- Executable statements

  RETURN value;

END;

* Explanation : 

- CREATE ->	Creates a function

- OR REPLACE	-> Replaces an existing function

- RETURN	-> Specifies the return datatype

- IS / AS	-> Starts the declaration section

- BEGIN	-> Starts executable statements

- RETURN ->	Returns the result


1. A function must return a value.

2. Every function has a return datatype.

3. A function can accept parameters.

4. Functions can be stored in the Oracle database.

5. CREATE OR REPLACE FUNCTION creates or modifies a function.

6. A function can be called from a PL/SQL block or, subject to restrictions, a SQL statement.

7. A function can return only one function result, although OUT parameters can also return values.
