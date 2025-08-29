*&---------------------------------------------------------------------*
*& Report Z_VULN_XSS
*&---------------------------------------------------------------------*
*&
*& Demonstrates a Cross-Site Scripting (XSS) vulnerability in a BSP/Web Dynpro context.
*& SonarQube should flag the direct output of unescaped user input.
*&
*&---------------------------------------------------------------------*
REPORT z_vuln_xss.

*& Data Declaration
DATA: lv_input TYPE string.

*& Example of a request object, typically from a web application context
DATA: lo_request TYPE REF TO cl_http_request,
      lo_response TYPE REF TO cl_http_response.

*& Simulate a web request with user input
CREATE OBJECT lo_request.
CREATE OBJECT lo_response.

*& User Input Simulation
*& In a real application, this would come from a web form.
lv_input = '<script>alert("XSS Vulnerability Detected!");</script>'.

*& Vulnerable Code Block
*& This code directly outputs the user input to the response, making it vulnerable to XSS.
*& In a web context, this would execute the script in the user's browser.
lo_response->set_text( 'Hello ' && lv_input && '!' ).

*& SonarQube should detect that lv_input is not being properly escaped.
WRITE: / 'The following HTML output is vulnerable to XSS:'(001).
WRITE: / lo_response->get_text( ).
WRITE: / 'To fix this, you would use a method to escape HTML, like CL_ABAP_SECURITY_UTILITIES=>escape_html_for_display( ).'(002).

*& Text Elements
*& TEXT-001: 'The following HTML output is vulnerable to XSS:'
*& TEXT-002: 'To fix this, you would use a method to escape HTML, like CL_ABAP_SECURITY_UTILITIES=>escape_html_for_display( ).'
