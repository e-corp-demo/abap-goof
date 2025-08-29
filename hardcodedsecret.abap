*&---------------------------------------------------------------------*
*& Report Z_VULN_HARDCODED_USER
*&---------------------------------------------------------------------*
*&
*& Demonstrates the vulnerability of using hardcoded user properties
*& for authorization checks. SonarQube should flag the comparison
*& of SY-UNAME to a hardcoded string.
*&
*&---------------------------------------------------------------------*
REPORT z_vuln_hardcoded_user.

*& Bad Practice: Hardcoded User Check
*& This code directly checks the system variable SY-UNAME against a hardcoded
*& value. This is a security flaw because a system administrator cannot
*& manage this authorization via standard roles and profiles.
*& SonarQube will identify this as a security hotspot.
IF sy-uname = 'MANAGER123'. " Noncompliant
  WRITE: / 'Welcome, Manager. You have special access.'(001).
ELSE.
  WRITE: / 'Access denied. Only for managers.'(002).
ENDIF.

*& A compliant solution would use a proper authorization object and check
*& the user's role and permissions.
*&
*& CONSTANTS: lc_auth_obj TYPE authx-object VALUE 'Z_AUTH_MGR'.
*&
*& AUTHORITY-CHECK OBJECT lc_auth_obj
*&   ID 'ACTVT' FIELD '03'. " Display activity
*&
*& IF sy-subrc = 0.
*&   WRITE: / 'Welcome, you are authorized to view this content.'(003).
*& ELSE.
*&   WRITE: / 'Access denied. You lack the required authorization.'(004).
*& ENDIF.

*& Text Elements
*& TEXT-001: 'Welcome, Manager. You have special access.'
*& TEXT-002: 'Access denied. Only for managers.'
*& TEXT-003: 'Welcome, you are authorized to view this content.'
*& TEXT-004: 'Access denied. You lack the required authorization.'
