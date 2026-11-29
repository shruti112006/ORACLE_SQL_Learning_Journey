
Cursor in PL/SQL

- A Cursor in PL/SQL is a pointer to a SQL query's result set. It allows us to process the records returned by a SQL query, one row at a time.
- In PL/SQL, a SELECT INTO statement can retrieve only one row at a time. If a query returns multiple rows, Oracle raises the TOO_MANY_ROWS exception.
- To process multiple rows individually, we use cursors.

* Types of Cursor:

1. Implicit Cursor : Automatically created and managed by Oracle whenever certain SQL statements are executed.

 - We don't need to declare, open, fetch, or close an implicit cursor manually.

Examples:
- INSERT
- UPDATE
- DELETE
- SELECT INTO
  
* Implicit cursor attributes

- SQL%FOUND	TRUE if at least one row was affected or returned

- SQL%NOTFOUND	TRUE if no row was affected or returned

- SQL%ROWCOUNT	Returns the number of rows affected

- SQL%ISOPEN	Checks whether the cursor is open; always FALSE for an implicit cursor after its statement completes
- 

2. Explicit Cursor : Declared and controlled by the programmer when a query may return multiple rows that need to be processed individually.

  * Four steps of an Explicit Cursor
 - DECLARE : Define the cursor and its SELECT query.

 - OPEN : Execute the query and make its result set available.

 - FETCH : Retrieve one row at a time into variables.
 
 - CLOSE : Release the cursor resources.

 * Explicit Cursor Attributes

 - %FOUND	Returns TRUE if the last FETCH retrieved a row
 
 - %NOTFOUND	Returns TRUE if the last FETCH did not retrieve a row

 - %ROWCOUNT	Returns the number of rows fetched so far

 - %ISOPEN	Checks whether the cursor is currently open
