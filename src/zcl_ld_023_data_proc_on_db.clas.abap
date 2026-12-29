CLASS zcl_ld_023_data_proc_on_db DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_ld_023_data_proc_on_db IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.



    SELECT FROM /dmo/travel
         FIELDS begin_date,
                end_date,
                is_valid( begin_date  )              AS valid,

                add_days( begin_date, 7 )            AS add_7_days,
                add_months(  begin_date, 3 )         AS add_3_months,
                days_between( begin_date, end_date ) AS duration,

                weekday(  begin_date  )              AS weekday,
                extract_month(  begin_date )         AS month,
                dayname(  begin_date )               AS day_name

          WHERE customer_id = '000001'
           AND days_between( begin_date, end_date ) > 10

           INTO TABLE @DATA(lt_result_001).

    out->write( EXPORTING data = lt_result_001 name = 'Date Processing'  ).

    out->write( ' ' ).
    out->write( ' ---------------------------------------------------- ' ).



    SELECT FROM /dmo/travel
         FIELDS lastchangedat,
                CAST( lastchangedat AS DEC( 15,0 ) ) AS latstchangedat_short,

                "è Necessario castare perchè la funzione accetta solo Time stamp corti
                " e lastchangedat è un timestamp long.

                tstmp_to_dats( tstmp = CAST( lastchangedat AS DEC( 15,0 ) ),
                               tzone = CAST( 'EST' AS CHAR( 6 ) )  ) AS date_est,
                tstmp_to_tims( tstmp = CAST( lastchangedat AS DEC( 15,0 ) ),
                               tzone = CAST( 'EST' AS CHAR( 6 ) ) ) AS time_est

          WHERE customer_id = '000001'
           INTO TABLE @DATA(lt_result_date_time).

    out->write( EXPORTING data = lt_result_date_time name = 'Conversion Time Stamp to dates/Times' ).

    out->write( ' ' ).
    out->write( ' ---------------------------------------------------- ' ).

*********************************************************************

    DATA(today) = cl_abap_context_info=>get_system_date(  ).

    SELECT FROM /dmo/travel
         FIELDS total_price,
                currency_code,

                currency_conversion( amount             = total_price,
                                     source_currency    = currency_code,
                                     target_currency    = 'EUR',
                                     exchange_rate_date = @today ) AS total_price_EUR

          WHERE customer_id = '000001' AND currency_code <> 'EUR'
           INTO TABLE @DATA(lt_result_currency).

    out->write( EXPORTING data = lt_result_currency name = 'Conversione Currency' ).

    out->write( ' ' ).
    out->write( ' ---------------------------------------------------- ' ).

**********************************************************************

    SELECT FROM /dmo/connection
         FIELDS distance,
                distance_unit,
                "è necessario castare distance perchè questa funzione accetta rigidamente
                " solo tipi specifici - per la quantity vuole per forza un QUAN
                " quindi si deve castare distance che è un INT4

                unit_conversion( quantity = CAST( distance AS QUAN ),
                                 source_unit = distance_unit,

                "è necessario castare 'MI' perchè questa funzione accetta rigidamente
                " solo tipi specifici - per la target/source Unit vuole per forza un UNIT
                " quindi si deve castare 'MI che è un litteral (char).

                                 target_unit = CAST( 'MI' AS UNIT ) )  AS distance_MI

          WHERE airport_from_id = 'FRA'
           INTO TABLE @DATA(lt_result_unit).

    out->write( EXPORTING data = lt_result_unit  name  = 'Conversione Unità' ).

    out->write( ' ' ).
    out->write( ' ---------------------------------------------------- ' ).

  ENDMETHOD.
ENDCLASS.
