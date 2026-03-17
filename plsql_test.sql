-- QUESTION 1
CREATE TABLE EMPLOYEES (
    employee_id NUMBER,
    first_name VARCHAR2(50),
    last_name VARCHAR2(50),
    department VARCHAR2(50),
    salary NUMBER
);

DESC EMPLOYEES;

SELECT * FROM EMPLOYEES;

-- QUESTION 2
INSERT INTO EMPLOYEES VALUES (1, 'Alice', 'Johnson', 'IT', 12000);
INSERT INTO EMPLOYEES VALUES (2, 'Brian', 'Smith', 'HR', 9000);
INSERT INTO EMPLOYEES VALUES (3, 'Cathy', 'Brown', 'Finance', 15000);
INSERT INTO EMPLOYEES VALUES (4, 'Daniel', 'Lee', 'IT', 8000);
INSERT INTO EMPLOYEES VALUES (5, 'Eva', 'Taylor', 'Marketing', 11000);

COMMIT;

-- QUESTION 3
SET SERVEROUTPUT ON;

DECLARE
    v_salary EMPLOYEES.salary%TYPE;
BEGIN
    SELECT salary INTO v_salary
    FROM EMPLOYEES
    WHERE employee_id = 4;

    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);

    IF v_salary >= 10000 THEN
        DBMS_OUTPUT.PUT_LINE('Salary Level: HIGH SALARY');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Salary Level: LOW SALARY');
    END IF;

END;
/

-- QUESTION 4
CREATE OR REPLACE PROCEDURE check_employee_salary (
    p_employee_id IN NUMBER
)
IS
    v_name EMPLOYEES.first_name%TYPE;
    v_salary EMPLOYEES.salary%TYPE;
BEGIN
    SELECT first_name, salary
    INTO v_name, v_salary
    FROM EMPLOYEES
    WHERE employee_id = p_employee_id;

    DBMS_OUTPUT.PUT_LINE('Employee Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);

    IF v_salary >= 10000 THEN
        DBMS_OUTPUT.PUT_LINE('Salary Category: HIGH SALARY');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Salary Category: LOW SALARY');
    END IF;

END;
/

BEGIN
    check_employee_salary(2);
END;
/