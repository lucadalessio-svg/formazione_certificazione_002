CLASS zcl_ld_018_strng_func_expr_001 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_ld_018_strng_func_expr_001 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

* Local Variables
    DATA: L_start_Text TYPE string VALUE 'Parliamo di ABAP e funzioni stringa',
          l_result_01  TYPE i,
          l_result_02  TYPE i,
          l_result_03  TYPE i,
          l_result_04  TYPE i,
          l_result_05  TYPE i,
          l_result_06  TYPE i,
          l_result_07  TYPE i,
          l_result_08  TYPE i,
          l_result_09  TYPE i,
          l_result_10  TYPE i,
          l_result_11  TYPE i,
          l_result_12  TYPE i,
          l_result_13  TYPE i,
          l_result_14  TYPE i,
          l_result_15  TYPE i,
          l_result_16  TYPE i.


* B.o.M.

    out->write( | '{ l_start_text }' lunghezza: { strlen( l_Start_text ) } | ).

    l_result_01 = find( val = l_start_text sub = 'A' ).
    out->write( |risultato 1 { l_result_01 } |  ).

    l_result_02 = find( val  = l_start_text
                        sub  = 'A'
                        case = abap_false ).
    out->write( |risultato 2 { l_result_02 } |  ).

    l_result_03 = find( val  = l_start_text
                        sub  = 'A'
                        case = abap_false
                        occ  =  -1 ).
    out->write( |risultato 3 { l_result_03 } |  ).

    l_result_04 = find( val = l_start_text
                        sub = 'A' case = abap_false
                        occ =  -2 ).
    out->write( |risultato 4 { l_result_04 } |  ).

    l_result_05 = find( val  = l_start_text
                        sub  = 'A'
                        case = abap_false
                        occ  = 2 ).
    out->write( |risultato 5 { l_result_05 } |  ).

    l_result_06 = find( val  = l_start_text
                        sub  = 'A'
                        case = abap_false
                        occ  = 2 off = 10 ).
    out->write( |risultato 6 { l_result_06 } |  ).

    l_result_07 = find( val  = l_start_text
                        sub  = 'A'
                        case = abap_false
                        occ = 2
                        off = 10
                        len = 4 ).
    out->write( |risultato 7 { l_result_07 } |  ).


    out->write( | | ).

    out->write( |------------------------------------------------------| ).

*** Call different description functions
********************************************************************************

    DATA: l_start_text_2 TYPE string VALUE `  ABAP  `,
          l_sub_text     TYPE string VALUE `AB`,
          l_offset       TYPE i      VALUE 3.

    out->write( |Stringa di partenza 2: '{ l_start_Text_2 }' |  ).
    out->write( |Stringa Sub 2: '{ l_sub_text }' |  ).
    out->write( |Offset usato: { l_offset }| ).

    out->write( | | ).

    l_result_08 = strlen( l_start_text_2 ).
    out->write( |risultato 8 - strlen: { l_result_08 } |  ).

    l_result_09 = numofchar(  l_start_text_2 ).
    out->write( |risultato 9 - numofchar: { l_result_09 } |  ).

    L_result_10 = count( val = l_Start_text_2
                         sub = l_sub_text
                         off = l_offset ).
    out->write( |risultato 10 - count: { l_result_10 } |  ).

    l_result_11 = find( val = l_Start_text_2
                        sub = l_sub_text
                        off = l_offset ).
    out->write( |risultato 11 - find: { l_result_11 } |  ).

    l_result_12 = count_any_of( val = l_Start_text_2
                                sub = l_Sub_Text
                                off = l_offset ).
    out->write( |risultato 12 - count_any_of: { l_result_12 } |  ).

    l_result_13 = find_any_of( val = l_Start_text_2
                               sub = l_Sub_Text
                               off = l_offset ).
    out->write( |risultato 13 - find_any_of: { l_result_13 } |  ).

    l_result_14 = count_any_not_of( val = l_Start_text_2
                                    sub = l_Sub_Text
                                    off = l_offset ).
    out->write( |risultato 14 - count_any_not_of: { l_result_14 } |  ).

    l_result_15 = find_any_not_of( val = l_Start_text_2
                                   sub = l_Sub_Text
                                   off = l_offset ).
    out->write( |risultato 15 - find_any_not_of: { l_result_15 } |  ).


        out->write( | | ).

    out->write( |------------------------------------------------------| ).


DATA l_String_test_3 TYPE string      VALUE ` SAP BTP,   ABAP_Environment  `.

* Change Case of characters
**********************************************************************
    out->write( |TO_UPPER         = {   to_upper(  l_String_test_3 ) } | ).
    out->write( |TO_LOWER         = {   to_lower(  l_String_test_3 ) } | ).
    out->write( |TO_MIXED         = {   to_mixed(  l_String_test_3 ) } | ).
    out->write( |FROM_MIXED       = { from_mixed(  l_String_test_3 ) } | ).


* Change order of characters
**********************************************************************
    out->write( |REVERSE             = {  reverse( l_String_test_3 ) } | ).
    out->write( |SHIFT_LEFT  (places)= {  shift_left(  val = l_String_test_3 places   = 3  ) } | ).
    out->write( |SHIFT_RIGHT (places)= {  shift_right( val = l_String_test_3 places   = 3  ) } | ).
    out->write( |SHIFT_LEFT  (circ)  = {  shift_left(  val = l_String_test_3 circular = 3  ) } | ).
    out->write( |SHIFT_RIGHT (circ)  = {  shift_right( val = l_String_test_3 circular = 3  ) } | ).


* Extract a Substring
**********************************************************************
    out->write( |SUBSTRING       = {  substring(        val = l_String_test_3 off = 4 len = 10 ) } | ).
    out->write( |SUBSTRING_FROM  = {  substring_from(   val = l_String_test_3 sub = 'ABAP'     ) } | ).
    out->write( |SUBSTRING_AFTER = {  substring_after(  val = l_String_test_3 sub = 'ABAP'     ) } | ).
    out->write( |SUBSTRING_TO    = {  substring_to(     val = l_String_test_3 sub = 'ABAP'     ) } | ).
    out->write( |SUBSTRING_BEFORE= {  substring_before( val = l_String_test_3 sub = 'ABAP'     ) } | ).


* Condense, REPEAT and Segment
**********************************************************************
    out->write( |CONDENSE         = {   condense( val = l_String_test_3 ) } | ).
    out->write( |REPEAT           = {   repeat(   val = l_String_test_3 occ = 2 ) } | ).

    out->write( |SEGMENT1         = {   segment(  val = l_String_test_3 sep = ',' index = 1 ) } |  ).
    out->write( |SEGMENT2         = {   segment(  val = l_String_test_3 sep = ',' index = 2 ) } |  ).


  ENDMETHOD.
ENDCLASS.
