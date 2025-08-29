*&---------------------------------------------------------------------*
*& Report Z_BAD_PRACTICE_03
*&---------------------------------------------------------------------*
*&
*& Demonstrates a bad code practice: ignoring the return code (sy-subrc).
*& SonarQube should flag the missing check after a database operation.
*&
*&---------------------------------------------------------------------*
REPORT z_bad_practice_03.

*& Data Declaration
DATA: ls_data TYPE sflight,
      lv_carrid TYPE sflight-carrid VALUE 'LH'.

*& Bad practice: Missing return code check
*& The program performs a database operation and proceeds without verifying its success.
*& This can lead to unexpected behavior if the read fails.
SELECT SINGLE * FROM sflight INTO CORRESPONDING FIELDS OF ls_data WHERE carrid = lv_carrid.

WRITE: / 'Flight data was read (or was it?):'(001).
WRITE: / ls_data-carrid, ls_data-connid.

*& A secure version would check the sy-subrc return code after the SELECT statement.
*&
*& SELECT SINGLE * FROM sflight INTO CORRESPONDING FIELDS OF ls_data WHERE carrid = lv_carrid.
*& IF sy-subrc = 0.
*&   " Success, process the data
*&   WRITE: / 'Flight data was read successfully:'(002).
*&   WRITE: / ls_data-carrid, ls_data-connid.
*& ELSE.
*&   " Handle the error
*&   WRITE: / 'Failed to read flight data.'(003).
*& ENDIF.

*& Text Elements
*& TEXT-001: 'Flight data was read (or was it?):'
*& TEXT-002: 'Flight data was read successfully:'
*& TEXT-003: 'Failed to read flight data.'
