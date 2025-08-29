*&---------------------------------------------------------------------*
*& Report Z_VULN_AUTH_CHECK
*&---------------------------------------------------------------------*
*&
*& Demonstrates a missing SY-SUBRC check after AUTHORITY-CHECK.
*& SonarQube should flag the non-compliant use of AUTHORITY-CHECK.
*&
*&---------------------------------------------------------------------*
REPORT z_vuln_auth_check.

*& This example uses a standard SAP authorization object for demonstration.
*& In a real scenario, this would be a custom object.
CONSTANTS: lc_auth_obj TYPE authx-object VALUE 'S_SPO_ACT'.

*& Bad Practice: Not checking SY-SUBRC
*& The program performs an authority check but proceeds to execute sensitive
*& code regardless of the result. This is a security flaw.
*& SonarQube will flag this as a non-compliant pattern.
AUTHORITY-CHECK OBJECT lc_auth_obj
  ID 'ACTVT' FIELD '01'. " Activity '01' is Create

WRITE: / 'Sensitive action executed, regardless of authorization.'(001).
WRITE: / 'The SY-SUBRC value after the check was:', sy-subrc.

*& A compliant solution would check the return code and handle the result.
*&
*& AUTHORITY-CHECK OBJECT lc_auth_obj
*&   ID 'ACTVT' FIELD '01'.
*&
*& IF sy-subrc <> 0.
*&   MESSAGE 'You are not authorized to perform this action.' TYPE 'E'.
*&   LEAVE PROGRAM.
*& ELSE.
*&   WRITE: / 'Sensitive action executed, with proper authorization.'(002).
*& ENDIF.

*& Text Elements
*& TEXT-001: 'Sensitive action executed, regardless of authorization.'
*& TEXT-002: 'Sensitive action executed, with proper authorization.'
