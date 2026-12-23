CLASS zcl_ld_022_clc_and_str_in_sql DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_ld_022_clc_and_str_in_sql IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.


    SELECT FROM /dmo/flight
          FIELDS seats_max,
                 seats_occupied,
                 seats_max - seats_occupied           AS seats_avaliable_int,

                 ( CAST( seats_occupied AS FLTP ) * CAST( 100 AS FLTP ) ) / CAST(  seats_max AS FLTP )
                 AS Aritm_percentage_fltp

            WHERE carrier_id = 'LH' AND connection_id = '0400'
             INTO TABLE @DATA(lt_result_01).

    out->write( EXPORTING data = lt_result_01 name = 'Aritmethic Expressions' ).

    out->write( ' ' ).
    out->write( ' ---------------------------------------------------- ' ).


    SELECT FROM /dmo/flight
    FIELDS seats_max,
           seats_occupied,

           ( CAST( seats_occupied AS FLTP ) * CAST( 100 AS FLTP ) ) / CAST(  seats_max AS FLTP )
           AS Aritm_percentage_fltp,

           div( seats_occupied * 100 , seats_max )         AS Div_percentage_int,
           division(  seats_occupied * 100, seats_max, 2 ) AS Division_percentage_dec

     WHERE carrier_id    = 'LH'
       AND connection_id = '0400'
      INTO TABLE @DATA(lt_result_02).

    out->write(
      EXPORTING
        data   = lt_result_02  name  = 'Numeric Functions'
    ).


    out->write( ' ' ).
    out->write( ' ---------------------------------------------------- ' ).


    SELECT FROM /dmo/customer
         FIELDS customer_id,

                street && ',' && ' ' && postal_code && ' ' && city   AS address_expr,

                concat( street,
                        concat_with_space( ',',
                                             concat_with_space( postal_code,
                                                                upper(  city ),
                                                                1 ), 1 ) ) AS address_func

          WHERE country_code = 'ES'
           INTO TABLE @DATA(lt_result_concatenate).

    out->write( data = lt_Result_concatenate name = 'String Processing: Concatenate' ).

    out->write( ' ' ).
    out->write( ' ---------------------------------------------------- ' ).

    SELECT FROM /dmo/carrier
         FIELDS carrier_id,
                name,
                upper( name )   AS name_upper,
                lower( name )   AS name_lower,
                initcap( name ) AS name_initcap

         WHERE carrier_id = 'SR'
          INTO TABLE @DATA(lt_result_transform).

    out->write( data = lt_result_transform  name = 'String Processing: Translate' ).

    out->write( ' ' ).
    out->write( ' ---------------------------------------------------- ' ).

    SELECT FROM /dmo/flight
         FIELDS flight_date,
                CAST( flight_date AS CHAR( 8 ) )  AS flight_date_raw,

                left( flight_Date, 4   )          AS year,

                right(  flight_date, 2 )          AS day,

                substring(  flight_date, 5, 2 )   AS month

          WHERE carrier_id = 'LH'
            AND connection_id = '0400'
           INTO TABLE @DATA(lt_result_substring).

    out->write( data   = lt_result_substring name   = 'String Processing: Substrings' ).

  ENDMETHOD.

ENDCLASS.
