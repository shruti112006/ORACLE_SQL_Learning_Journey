
Cursor FOR LOOP in PL/SQL
 - A Cursor FOR LOOP is a simplified way of using an explicit cursor in PL/SQL. It automatically opens the cursor, fetches records one by one, and closes the cursor after processing all records.

In simple words, Cursor FOR LOOP is used to process multiple records without manually writing OPEN, FETCH, EXIT, and CLOSE statements.

1. Need of Cursor FOR LOOP
- In a normal explicit cursor, we need to perform four operations manually:
  1. DECLARE the cursor.
  2. OPEN the cursor.
  3. FETCH records one by one.
  4. CLOSE the cursor.

* Syntax 

  DECLARE

   CURSOR cursor_name IS

     SELECT column_name FROM table_name;
  
  BEGIN
      
     FOR record_variable IN cursor_name
      
     LOOP
          
    statements;
      
    END LOOP;
  
 END;
 
 Explanation:
 
 - DECLARE: Declares the cursor.
 
 - CURSOR: Defines the SELECT query.
 
 - FOR: Starts the cursor FOR LOOP.
 
 - record_variable: Automatically declared record variable that holds the current row.
 
 - IN cursor_name: Specifies the cursor to process.
 
 - LOOP: Starts the execution block.
 
 - END LOOP: Ends the loop.


You can also write a Cursor FOR LOOP without separately declaring a cursor.

This is called an implicit cursor FOR LOOP (more precisely, a cursor FOR LOOP using an inline SELECT query).
