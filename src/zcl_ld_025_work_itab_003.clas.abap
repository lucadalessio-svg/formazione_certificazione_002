CLASS zcl_ld_025_work_itab_003 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_ld_025_work_itab_003 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    TYPES: BEGIN OF ty_results_s,
             occupied TYPE /dmo/plane_seats_occupied,
             maximum  TYPE /dmo/plane_seats_max,
           END OF ty_results_s.


    TYPES: BEGIN OF ty_results_with_Avg_s,
             occupied TYPE /dmo/plane_seats_occupied,
             maximum  TYPE /dmo/plane_seats_max,
             average  TYPE p LENGTH 16 DECIMALS 2,
           END OF ty_results_with_avg_S.


    DATA flights TYPE TABLE OF /dmo/flight.
    SELECT FROM /dmo/flight FIELDS * INTO TABLE @flights.


* Result is a scalar data type
    DATA(sum) = REDUCE i( INIT tot = 0 FOR ls IN flights NEXT tot += ls-seats_occupied ).
    out->write( 'Result is a scalar data type' ).
    out->write( '_____________ ______________' ).
    out->write( sum ).
    out->write( ` ` ).


* Result is a structured data type
    DATA(ls_results) = REDUCE ty_results_s( INIT ls_totals TYPE ty_results_s
                                             FOR ls_flg IN flights NEXT ls_totals-occupied += ls_Flg-seats_occupied
                                                                        ls_totals-maximum  += ls_Flg-seats_max ).
    out->write( 'Result is a structure' ).
    out->write( '_____________________' ).


    out->write( ls_results ).
    out->write( ` ` ).


* Result is a structured data type
* Reduction uses a local helper variable
* Result of the reduction is always the *first* variable declared after init
    out->write( 'Result is a structure. The average is calculated using a local helper variable' ).
    out->write( '______________________________________________________________________________' ).


    DATA(ls_result_with_Average) = REDUCE ty_results_with_avg_s( INIT ls_tot_avg TYPE ty_results_with_avg_s
                                                                      l_count = 1
                                                                  FOR ls_flg IN flights
                                                                 NEXT ls_tot_Avg-occupied += ls_flg-seats_occupied
                                                                      ls_tot_avg-maximum  += ls_flg-seats_max
                                                                      ls_tot_avg-average  = ls_tot_avg-occupied / l_count
                                                                      l_count += 1 ).
    out->write( ls_result_with_average ).


  ENDMETHOD.
ENDCLASS.
