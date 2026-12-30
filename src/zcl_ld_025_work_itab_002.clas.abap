CLASS zcl_ld_025_work_itab_002 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_ld_025_work_itab_002 IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    TYPES: BEGIN OF t_connection,
             carrier_id             TYPE /dmo/carrier_id,
             connection_id          TYPE /dmo/connection_id,
             departure_airport      TYPE /dmo/airport_from_id,
             departure_airport_Name TYPE /dmo/airport_Name,
           END OF t_connection.


    TYPES t_connections TYPE STANDARD TABLE OF t_connection WITH NON-UNIQUE KEY carrier_id connection_id.


    DATA connections TYPE TABLE OF /dmo/connection.
    DATA airports TYPE TABLE OF /dmo/airport.
    DATA result_table TYPE t_connections.


* Scopo del metodo:
* Leggere un elenco di tratte (connessioni) dal database e usarle per riempire una tabella interna result_table.
* Questa contiene alcuni dati dalla tabella connections e aggiunge il nome dell'aeroporto di partenza.


    SELECT FROM /dmo/airport FIELDS * INTO TABLE @airports.
    SELECT FROM /dmo/connection FIELDS * INTO TABLE @connections.




    out->write( 'Connection Table' ).
    out->write( '________________' ).
    out->write( connections ).
    out->write( ` ` ).



* L'espressione VALUE itera sulla tabella connections. In ogni iterazione, la variabile line
* accede alla riga corrente. All'interno delle parentesi, costruiamo la riga successiva di result_table
* copiando i valori di line-carrier_id, line-connection_id e line-airport_from_id, e poi
* cercando il nome dell'aeroporto nella tabella interna airports tramite un'espressione di tabella


    result_table = VALUE #( FOR ls IN connections ( carrier_Id             = ls-carrier_id
                                                    connection_id          = ls-connection_id
                                                    departure_airport      = ls-airport_from_id
                                                    departure_airport_name = airports[ airport_id = ls-airport_from_id ]-name ) ).


    out->write( 'Results' ).
    out->write( '_______' ).
    out->write( result_table ).

  ENDMETHOD.
ENDCLASS.
