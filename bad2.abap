*&---------------------------------------------------------------------*
*& Report Z_BAD_PRACTICE_02
*&---------------------------------------------------------------------*
*&
*& Demonstrates a bad code practice: using nested IF statements instead of CASE or logical operators.
*& SonarQube should flag the high cyclomatic complexity.
*&
*&---------------------------------------------------------------------*
REPORT z_bad_practice_02.

DATA: lv_status TYPE char1.

*& Start of Selection Screen
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH TITLE TEXT-001.
  PARAMETERS: p_status TYPE char1.
SELECTION-SCREEN END OF BLOCK b1.

START-OF-SELECTION.
  lv_status = p_status.

*& Bad practice: Highly nested IF statements
*& This code is difficult to read, maintain, and test due to its complex structure.
*& It can be easily refactored using a CASE statement.
  IF lv_status = 'A'.
    WRITE: / 'Status is Active'.
  ELSE.
    IF lv_status = 'I'.
      WRITE: / 'Status is Inactive'.
    ELSE.
      IF lv_status = 'P'.
        WRITE: / 'Status is Pending'.
      ELSE.
        WRITE: / 'Invalid Status'.
      ENDIF.
    ENDIF.
  ENDIF.

*& Corrected code using a CASE statement:
*&
*& CASE lv_status.
*&   WHEN 'A'.
*&     WRITE: / 'Status is Active'.
*&   WHEN 'I'.
*&     WRITE: / 'Status is Inactive'.
*&   WHEN 'P'.
*&     WRITE: / 'Status is Pending'.
*&   WHEN OTHERS.
*&     WRITE: / 'Invalid Status'.
*& ENDCASE.

*& Text Elements
*& TEXT-001: 'Status Check'
