CLASS zcl_ld_019_table_join_001 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_ld_019_table_join_001 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.


    SELECT FROM /dmo/Agency AS a
                   INNER JOIN /dmo/customer AS c
                ON a~city         = c~city

            FIELDS agency_id,
                   name AS Agency_name,
                   a~city AS agency_city,
                   c~city AS customer_city,
                   customer_id,
                   last_name AS customer_name

             WHERE ( c~customer_id < '000010' OR c~customer_id IS NULL )
               AND ( a~agency_id   < '070010' OR a~agency_id   IS NULL )

              INTO TABLE @DATA(lt_result_InnerJoin).


    SELECT FROM /dmo/Agency AS a
           LEFT OUTER JOIN /dmo/customer AS c
                ON a~city         = c~city

            FIELDS agency_id,
                   name AS Agency_name,
                   a~city AS agency_city,
                   c~city AS customer_city,
                   customer_id,
                   last_name AS customer_name

             WHERE ( c~customer_id < '000010' OR c~customer_id IS NULL )
               AND ( a~agency_id   < '070010' OR a~agency_id   IS NULL )

              INTO TABLE @DATA(lt_result_LeftJoin).


    SELECT FROM /dmo/Agency AS a
          RIGHT OUTER JOIN /dmo/customer AS c
                ON a~city         = c~city

            FIELDS agency_id,
                   name AS Agency_name,
                   a~city AS agency_city,
                   c~city AS customer_city,
                   customer_id,
                   last_name AS customer_name

             WHERE ( c~customer_id < '000010' OR c~customer_id IS NULL )
               AND ( a~agency_id   < '070010' OR a~agency_id   IS NULL )

              INTO TABLE @DATA(lt_result_rightJoin).


    out->write( EXPORTING data = lt_result_innerjoin
                          name = 'RESULT Type Join: Inner' ).

    out->write( | | ).


    out->write( EXPORTING data = lt_result_leftjoin
                          name = 'RESULT Type Join: Left Outer' ).

    out->write( | | ).


    out->write( EXPORTING data = lt_result_rightjoin
                          name = 'RESULT Type Join: Right Outer' ).

  ENDMETHOD.
ENDCLASS.
