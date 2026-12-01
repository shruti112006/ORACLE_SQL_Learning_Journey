
-- DATE : 22-02-2026
-- TOPICS : CURSOR FOR LOOP, PROCEDURES

-- Q.1 Create a procedure to display course details whose fees is greater than Data science course.
    SET SERVEROUTPUT ON
	
    CREATE OR REPLACE PROCEDURE COURSE_DETAILS
    AS
        TYPE COUR_DETAILS IS RECORD(
            COURSE_NAME VARCHAR2(15),
            DURATION NUMBER,
            FEES NUMBER );
			
        V_COURSE COUR_DETAILS;
        
        CURSOR C_COURSE
        IS
        SELECT COURSE_NAME, DURATION_MONTHS,FEES
        FROM COURSE
        WHERE FEES > (SELECT FEES FROM COURSE
                       WHERE UPPER(COURSE_NAME) = 'DATA SCIENCE' );
    BEGIN
        OPEN C_COURSE;
        LOOP
            FETCH C_COURSE INTO V_COURSE.COURSE_NAME, V_COURSE.DURATION,V_COURSE.FEES ;
            EXIT WHEN C_COURSE%NOTFOUND;
            DBMS_OUTPUT.PUT_LINE(V_COURSE.COURSE_NAME ||' '||V_COURSE.DURATION||' '||V_COURSE.FEES);
        END LOOP;
        CLOSE C_COURSE;
    END COURSE_DETAILS;
    
    EXECUTE COURSE_DETAILS;
	

-- Q.2 Create a procedure to display of customers whose status is 'Active' and having credit limit is between 7000 and 10000
    SET SERVEROUTPUT ON
	
    CREATE OR REPLACE PROCEDURE DETAILS
    AS
        CURSOR CUST_DETAILS
        IS
        SELECT FIRST_NAME, LAST_NAME, EMAIL, REMARKS, CREDIT_LIMIT, IS_ACTIVE
        FROM CUSTOMERS
        WHERE IS_ACTIVE = 'Y'
        AND CREDIT_LIMIT BETWEEN 7000 AND 10000;
    BEGIN
        FOR REC_CUST IN CUST_DETAILS
        LOOP
            DBMS_OUTPUT.PUT_LINE(REC_CUST.FIRST_NAME ||' '||REC_CUST.LAST_NAME||'  '||REC_CUST.EMAIL
                                 ||'   '||REC_CUST.REMARKS||'   '||REC_CUST.CREDIT_LIMIT||'  '||REC_CUST.IS_ACTIVE);
        END LOOP;
        
    END DETAILS;
    
    EXECUTE DETAILS;
    

-- Q.3 Create a procedure to display details of members who issued 'self development' book.

	SET SERVEROUTPUT ON

	CREATE OR REPLACE PROCEDURE MEMBER_DATA
	AS
		CURSOR C_MEM_DATA
		IS
		SELECT M.NAME AS MEM_NAME, M.EMAIL AS EMAIL,M.ADDRESS AS ADDRESS
		FROM MEMBERS M JOIN BOOK_ISSUE I
		ON(M.MEMBER_ID = I.MEMBER_ID)
		JOIN BOOK B
		ON (I.BOOK_ID = B.BOOK_ID)
		WHERE B.CATEGORY = 'SELF DEVELOPMENT';
	BEGIN
		FOR REC_MEM IN C_MEM_DATA
		LOOP
			DBMS_OUTPUT.PUT_LINE( REC_MEM.MEM_NAME ||' '||
								  REC_MEM.EMAIL ||' '||
								  REC_MEM.ADDRESS
								 );
		END LOOP;
	END MEMBER_DATA;

	EXECUTE MEMBER_DATA;

-- Q.4 Create a procedure to display details of all first year students (F.Y)

    SET SERVEROUTPUT ON
    CREATE OR REPLACE PROCEDURE STUD_DETAILS (STUD_CLASS VARCHAR2)
    AS
        TYPE DETAILS IS RECORD(
            S_NAME VARCHAR2(10),
            S_ADD VARCHAR2(10),
            DOB DATE,
            GENDER CHAR);
        STUD_VAR DETAILS;
        CURSOR C_STUD
        IS
        SELECT S_NAME ,S_ADD, DOB, GENDER
        FROM STUDENTS
        WHERE S_CLASS = STUD_CLASS;
    BEGIN
        OPEN C_STUD;
        LOOP    
			FETCH C_STUD INTO  STUD_VAR.S_NAME ,STUD_VAR.S_ADD, STUD_VAR.DOB, STUD_VAR.GENDER;
            DBMS_OUTPUT.PUT_LINE(STUD_VAR.S_NAME ||' '||STUD_VAR.S_ADD||' '|| STUD_VAR.DOB||' '|| STUD_VAR.GENDER);
            EXIT WHEN C_STUD%NOTFOUND ;
        END LOOP;
        CLOSE C_STUD;
    END STUD_DETAILS;
    
    EXECUTE STUD_DETAILS('F.Y');
    
-- Q.5 Create a procedure to display manager details who lived in city that the user mentioned
   
    SET SERVEROUTPUT ON
    CREATE OR REPLACE PROCEDURE MANAGER_DETAILS(CITY_IN VARCHAR2)
    AS
        CURSOR C_MANGR
        IS
        SELECT E.EMPLOYEE_ID AS MID, E.FIRST_NAME AS FNAME, E.LAST_NAME AS LNAME,E.JOB_ID AS JOBID
        FROM EMPLOYEES E JOIN EMPLOYEES M
        ON (E.EMPLOYEE_ID = M.MANAGER_ID)
        JOIN DEPARTMENTS D
        ON (E.DEPARTMENT_ID = D.DEPARTMENT_ID)
        WHERE D.LOCATION_ID = (SELECT LOCATION_ID FROM LOCATIONS
                                WHERE CITY = INITCAP(CITY_IN));
    BEGIN
        FOR REC_MGR IN C_MANGR
        LOOP
            DBMS_OUTPUT.PUT_LINE(REC_MGR.MID||' '||REC_MGR.FNAME||' '||REC_MGR.LNAME||' '||REC_MGR.JOBID);
        END LOOP;
    END MANAGER_DETAILS;
    
    
    EXECUTE MANAGER_DETAILS('SEATTLE');
    
 
-- Q.6 Create a procedure to display average marks of mentioned subject

    SET SERVEROUTPUT ON
	
    CREATE OR REPLACE PROCEDURE AVG_MARKS (SUB VARCHAR2)
    AS
        CURSOR C_MARKS_AVG
        IS
        SELECT SUBJECT , AVG(MARKS) AS AVG_M
        FROM MARKS
        WHERE SUBJECT = UPPER(SUB)
        GROUP BY SUBJECT;
    BEGIN
        FOR REC_MARK IN C_MARKS_AVG
        LOOP
            DBMS_OUTPUT.PUT_LINE(REC_MARK.SUBJECT||'-->'||REC_MARK.AVG_M);
        END LOOP;
    END AVG_MARKS;
    
    
    EXECUTE AVG_MARKS('Chemistry');
 
-- Q.7 Create a procedure to increase the amount of user specified product by 20%

	SET SERVEROUTPUT ON
	CREATE OR REPLACE PROCEDURE PRODUCT_AMT_INCRE (PROD_NAME VARCHAR2)
	AS
		
	BEGIN
		UPDATE SALES
		SET AMOUNT = AMOUNT + AMOUNT * 0.2
		WHERE UPPER(PRODUCT_NAME) = PROD_NAME;
		
		IF SQL%ROWCOUNT = 0 
			THEN
			 DBMS_OUTPUT.PUT_LINE('NO RECORD FOUND TO UPDATE');
		ELSE
			COMMIT;
			DBMS_OUTPUT.PUT_LINE('RECORD UPDATED SUCCESSFULLY');
		END IF;
		
	END PRODUCT_AMT_INCRE;

	EXECUTE PRODUCT_AMT_INCRE ('SOUND');
	  

-- Q.8. Create a procedure to merge the data of Sales into target table
	
	CREATE TABLE SALES_TARGET (
			SALE_ID NUMBER,
			PRO_NAME VARCHAR2(10),
			SALE_DATE DATE,
			PRICE NUMBER,
			UPDATED_DATE DATE
			);

	SELECT * FROM SALES_TARGET;
	

    CREATE OR REPLACE PROCEDURE MERGE_SALE_DATA
    AS
    BEGIN
        MERGE INTO SALES_TARGET  T
        USING SALES  S
        ON ( T.SALE_ID = S.SALE_ID )
        
        WHEN MATCHED THEN
            UPDATE SET
               T.PRO_NAME = S.PRODUCT_NAME,
               T.SALE_DATE = S.SALE_DATE,
               T.PRICE = S.AMOUNT,
               T.UPDATED_DATE = SYSDATE
               
        WHEN NOT MATCHED  THEN
            INSERT (SALE_ID, PRO_NAME ,SALE_DATE, PRICE)
            VALUES (S.SALE_ID, S.PRODUCT_NAME, S.SALE_DATE,S.AMOUNT);
        
        COMMIT;   
            DBMS_OUTPUT.PUT_LINE('MERGE OPERATION COMPLETED SUCCESSFULLY');
    END MERGE_SALE_DATA;
    
    EXECUTE MERGE_SALE_DATA;
     
-- Q.9. Create a procedure use CASE OR DECODE

    CREATE OR REPLACE PROCEDURE BOOK_DATA
    AS
        StockStatus VARCHAR2(20);  
        CURSOR C_BOOK
        IS
        SELECT TITLE, CATEGORY , TOTAL_COPIES, AVAILABLE_COPIES
        FROM BOOK;   
    BEGIN
        FOR REC IN C_BOOK
        LOOP
        StockStatus := CASE
                          WHEN REC.available_copies = REC.total_copies THEN 'NEW'
                          WHEN REC.available_copies > (REC.total_copies / 2) THEN 'WELL STOCKED'
                          WHEN REC.available_copies > 0 THEN 'LOW STOCK'
                          ELSE 'Out of Stock'
                      END;
            DBMS_OUTPUT.PUT_LINE(REC.TITLE||' '||REC.CATEGORY||' '||REC.TOTAL_COPIES||' '||
                                REC.AVAILABLE_COPIES||' '||StockStatus);
        END LOOP;
    END BOOK_DATA;
    
    EXECUTE BOOK_DATA;
      
-- Q.10. Create a procedure 

    CREATE OR REPLACE PROCEDURE EMP_LOCATION_Report 
    AS
        CURSOR EMP_LOC
        IS
        SELECT e.EMPLOYEE_ID AS EID,   e.FIRST_NAME || ' ' || e.LAST_NAME AS FULLNAME,
            d.DEPARTMENT_NAME AS DEPT_NAME,  l.CITY AS CITY, l.COUNTRY_ID AS CID,
            CASE
                WHEN l.COUNTRY_ID = 'US' THEN 'Domestic'
                ELSE 'International'
            END AS LOCATION_CATEGORY 
        FROM EMPLOYEES e JOIN DEPARTMENTS d 
        ON (e.DEPARTMENT_ID = d.DEPARTMENT_ID)
        INNER JOIN LOCATIONS l 
        ON (d.LOCATION_ID = l.LOCATION_ID)
        ORDER BY e.LAST_NAME;
    BEGIN
        FOR REC_EMP IN EMP_LOC
        LOOP
            DBMS_OUTPUT.PUT_LINE(REC_EMP.EID||' '|| REC_EMP.FULLNAME||' '||REC_EMP.DEPT_NAME||' '||
                                REC_EMP.CITY||' '||REC_EMP.CID||' '||REC_EMP.LOCATION_CATEGORY );
        END LOOP;
    END EMP_LOCATION_Report;
    
    EXECUTE EMP_LOCATION_Report;
    
    

















