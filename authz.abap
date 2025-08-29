*&---------------------------------------------------------------------*
*& Report Z_VULN_AUTH
*&---------------------------------------------------------------------*
*&
*& Demonstrates a Missing Authorization Check vulnerability.
*& SonarQube should flag the critical database operation without a preceding AUTHORITY-CHECK.
*&
*&---------------------------------------------------------------------*
REPORT z_vuln_auth.

*& Data Declaration
DATA: lv_user_to_delete TYPE string VALUE 'USER_TO_DELETE'.

*& Vulnerable Code Block
*& This code performs a critical database operation without an authorization check.
*& Any user running this program would be able to delete data, regardless of their permissions.
*& SonarQube will identify the missing AUTHORITY-CHECK before the DELETE statement.
DELETE FROM zuser_master WHERE user_id = lv_user_to_delete.

IF sy-subrc = 0.
  WRITE: / 'User', lv_user_to_delete, 'was deleted from ZUSER_MASTER.'(001).
ELSE.
  WRITE: / 'User', lv_user_to_delete, 'could not be deleted.'(002).
ENDIF.

*& A secure version would include an authority check like this:
*&
*& AUTHORITY-CHECK OBJECT 'S_USER_GRP'
*&   ID 'CLASS' FIELD 'SAP_ALL'
*&   ID 'ACTVT' FIELD '06'.
*& IF sy-subrc <> 0.
*&   MESSAGE 'You are not authorized to perform this action.' TYPE 'E'.
*&   EXIT.
*& ENDIF.

*& Text Elements
*& TEXT-001: 'was deleted from ZUSER_MASTER.'
*& TEXT-002: 'could not be deleted.'
