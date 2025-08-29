*&---------------------------------------------------------------------*
*& Report Z_VULN_SQLI
*&---------------------------------------------------------------------*
*&
*& Demonstrates a SQL Injection vulnerability.
*& SonarQube should flag the use of unvalidated user input in an EXEC SQL statement.
*&
*&---------------------------------------------------------------------*
REPORT z_vuln_sqli.

*& Data Declaration
DATA: lv_user TYPE string.

*& Start of Selection Screen (for user input)
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH TITLE TEXT-001.
  PARAMETERS: p_user TYPE string OBLIGATORY. " User input for demonstration
SELECTION-SCREEN END OF BLOCK b1.

START-OF-SELECTION.
  lv_user = p_user.

*& Vulnerable Code Block
*& This code is intentionally vulnerable to SQL injection.
*& It directly uses the user input in a database query without proper validation or sanitization.
*& SonarQube's analysis should identify this as a security risk.
  TRY.
      WRITE: / 'Attempting to fetch data for user:', lv_user.
      EXEC SQL.
        SELECT *
        FROM SFLIGHT
        WHERE CARRID = :lv_user
      ENDEXEC.
      
      IF sy-subrc = 0.
        WRITE: / 'Data fetched successfully. (Insecure SQL execution)'(002).
      ELSE.
        WRITE: / 'Failed to fetch data. (Insecure SQL execution)'(003).
      ENDIF.
    CATCH cx_sql_exception.
      WRITE: / 'SQL Exception occurred. (Insecure SQL execution)'(004).
  ENDTRY.

*& Text Elements
*& TEXT-001: 'SQL Injection Demo'
*& TEXT-002: 'Data fetched successfully.'
*& TEXT-003: 'Failed to fetch data.'
*& TEXT-004: 'SQL Exception occurred.'
