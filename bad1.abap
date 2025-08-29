*&---------------------------------------------------------------------*
*& Report Z_BAD_PRACTICE_01
*&---------------------------------------------------------------------*
*&
*& Demonstrates a bad code practice: using hardcoded values instead of constants.
*& SonarQube should flag the 'magic numbers' and hardcoded strings.
*&
*&---------------------------------------------------------------------*
REPORT z_bad_practice_01.

DATA: lv_amount TYPE p DECIMALS 2,
      lv_tax    TYPE p DECIMALS 2.

lv_amount = 100.

*& Bad practice: Hardcoded values
*& The value '0.19' is a 'magic number' and its purpose is not immediately clear.
*& The string 'EUR' is also a hardcoded value that should be a constant.
IF lv_amount GT 50.
  lv_tax = lv_amount * 0.19.
  WRITE: / 'The tax amount is', lv_tax, ' EUR'.
ELSE.
  WRITE: / 'No tax applied'.
ENDIF.

*& Corrected code would look like this:
*&
*& CONSTANTS: lc_vat_rate TYPE p DECIMALS 2 VALUE '0.19'.
*& CONSTANTS: lc_currency TYPE string VALUE 'EUR'.
*&
*& IF lv_amount GT 50.
*&   lv_tax = lv_amount * lc_vat_rate.
*&   WRITE: / 'The tax amount is', lv_tax, ' ', lc_currency.
*& ENDIF.
