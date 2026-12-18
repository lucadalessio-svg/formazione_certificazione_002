CLASS zcl_ld_017_type_convertion_001 DEFINITION
 PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_ld_017_type_convertion_001 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA: L_string TYPE string,
          l_int    TYPE i,
          l_date   TYPE d,
          l_pack   TYPE p LENGTH 3 DECIMALS 2.

    CLEAR: l_string, l_int, l_Date, l_pack.

    l_string = `12345`.
    l_int = l_string.


    out->write( 'Conversion successful' ).
    out->write( |Var String: { l_string }| )..
    out->write( |Var Int: { l_int }| ).


    l_string = `20230101`.
    l_date = l_string.


    out->write( |String value: { l_string }| ).
    out->write( |Date Value: { l_date DATE = USER }| ).

    out->write( | | ).
    out->write( |******** Trucante and Rounding ********| ).

    DATA: L_long_char  TYPE c LENGTH 10,
          L_short_char TYPE c LENGTH 5,
          l_result     TYPE p LENGTH 3 DECIMALS 2.


    l_long_char = 'ABCDEFGHIJ'.
    l_short_char = l_long_char.


    out->write( l_long_char ).
    out->write( l_short_char ).


    l_result = 1 / 8.
    out->write( |1 / 8 is rounded to { l_result NUMBER = USER }| ).

    out->write( | | ).
    out->write( |******** Exception in assignment values ********| ).

    CLEAR: l_string, l_int.

    L_String = 'PIPPO'.

    out->write( |String =  { L_String }| ).

    TRY.
        l_int = l_String.
      CATCH cx_sy_conversion_no_number INTO DATA(lo_Cx).
        out->write( lo_Cx->get_text(  ) ).
    ENDTRY.


    CLEAR: l_string, l_pack.

    L_String = '1000'.

    out->write( |String =  { L_String }| ).


    TRY.
        l_pack = l_String.
      CATCH cx_sy_conversion_overflow INTO DATA(lo_Cx2).
        out->write( lo_Cx2->get_text(  ) ).
    ENDTRY.

    out->write( | | ).
    out->write( |******** Truncate ********| ).

    CLEAR: l_long_char, l_Short_Char.

    l_long_char = 'ABCDEFGHIJ'.
    l_short_char = l_long_char.


    out->write( l_long_char ).
    out->write( l_short_char ).

    out->write( | | ).
    out->write( |******** Unexpected result ********| ).

    DATA: L_num TYPE n LENGTH 4.

    CLEAR: l_Date, l_int, l_string.

    l_Date = cl_abap_context_info=>get_system_date(  ).

    l_int = l_Date.

    out->write( |Date =  { L_date }| ).
    out->write( |Integer =  { l_int }| ).

    l_String = 'R2D2'.

    out->write( |String =  { L_String }| ).


    l_num = l_String.

    out->write( |Number =  { L_num }| ).

    TRY.
        CLEAR: L_Date.
        l_Date = 'ABCDEFGH'.
        out->write( |date 2 =  { L_Date }| ).
      CATCH cx_sy_conversion_no_date INTO DATA(Lo_Cx3).


        out->write( lo_Cx3->get_text(  ) ).
    ENDTRY.

    out->write( | | ).
    out->write( |******** Forced Convertion ********| ).


*    data(L_result_no_conv) = conv d( '20230101' ).
    DATA(L_result_no_conv) = '20230101'.

    out->write( | Not Yet Converted: { L_result_no_conv }| ).
    TRY.
        DATA(l_result_conv) = CONV d( '20230101' ).
        out->write( | Converted: { L_result_conv DATE = USER }| ).
      CATCH cx_sy_conversion_error INTO DATA(lo_cx4).
        out->write( lo_Cx4->get_text(  ) ).
    ENDTRY.

    out->write( | | ).
    out->write( |******** Prevention Truncate And Rouding ********| ).

    CLEAR: l_pack.
    l_pack = 1 / 8.
    out->write( | Pack Rounded: { l_pack NUMBER = USER }| ).


    TRY.
        l_pack = EXACT #( 1 / 8 ).
      CATCH cx_sy_conversion_error INTO DATA(lo_Cx5).

        out->write( |1/8 has to be rounded. EXACT triggered an exception| ).
    ENDTRY.

    out->write( | ---------- | ).

    CLEAR: l_String, l_short_char.

    l_String      = 'ABCDEFGHAI'.
    l_short_char   = l_string.
    out->write( l_short_char ).

    TRY.
        l_short_char = EXACT #( l_string ).
      CATCH cx_sy_conversion_error INTO DATA(lo_Cx6).
        out->write( lo_Cx6->get_text(  ) ).
        out->write( 'String has to be truncated. EXACT triggered an exception' ).
    ENDTRY.

    out->write( | ---------- | ).

    CLEAR: l_date.

    L_date = 'ABCDEFGH'.
    out->write( l_Date ).

    TRY.
        l_date = EXACT #( 'ABCDEFGH' ).
      CATCH cx_sy_conversion_error INTO DATA(Lo_Cx7).
        out->write( lo_Cx7->get_text(  ) ).
        out->write( |ABCDEFGH is not a valid date. EXACT triggered an exception| ).
    ENDTRY.

    out->write( | ---------- | ).

    CLEAR: l_Date.
    l_date = '20221232'.
    out->write( l_date ).


    TRY.
        l_date = EXACT #( '20221232' ).
      CATCH cx_sy_conversion_error INTO DATA(Lo_Cx8).
        out->write( lo_Cx8->get_text(  ) ).
        out->write( |2022-12-32 is not a valid date. EXACT triggered an exception| ).
    ENDTRY.

    out->write( | | ).
    out->write( |******** Operation or Manipulation of Dates ********| ).

    DATA: l_timestamp1 TYPE utclong,
          l_timestamp2 TYPE utclong,
          l_difference TYPE decfloat34,
          l_date_user  TYPE d,
          l_time_user  TYPE t.

    l_timestamp1 = utclong_current( ).
    out->write( |Current UTC time { l_timestamp1 }| ).

    l_timestamp2 = utclong_add( val = l_timestamp1 days = 7 ).
    out->write( |Added 7 days to current UTC time { l_timestamp2 }| ).

    l_difference = utclong_diff( high = l_timestamp2 low = l_timestamp1 ).
    out->write( |Difference between timestamps in seconds: { l_difference }| ).

    out->write( |Difference between timestamps in days: { l_difference / 3600 / 24 }| ).

    out->write( | ---------- | ).

    CONVERT UTCLONG utclong_current( ) "oppure ""CONVERT UTCLONG l_timestamp1
       INTO DATE l_date_user
            TIME l_time_user
            TIME ZONE cl_abap_context_info=>get_user_time_zone( ).

    out->write( |UTC timestamp split into date (type D) and time (type T )| ).
    out->write( |according to the user's time zone (cl_abap_context_info=>get_user_time_zone( ) ).| ).
    out->write( |{ l_date_user DATE = USER }, { l_time_user TIME = USER }| ).


  ENDMETHOD.

ENDCLASS.
