CLASS zcl_sales_register_report DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_sadl_exit_calc_element_read.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_SALES_REGISTER_REPORT IMPLEMENTATION.


  METHOD if_sadl_exit_calc_element_read~calculate.
    DATA : lt_sr_header TYPE TABLE OF zc_sales_reg_item,
           ls_sr_header TYPE zc_sales_reg_item.

    lt_sr_header = CORRESPONDING #( it_original_data ).
*    DELETE lt_sr_header WHERE billingtype = 'S1'.
*    DELETE lt_sr_header WHERE billingtype = 'S2'.

*    SELECT * FROM zc_sales_reg_item
*  FOR ALL ENTRIES IN  @lt_sr_header
*  WHERE billingdocument = @lt_sr_header-billingdocument
*  INTO  TABLE @DATA(it_get).

    ct_calculated_data = CORRESPONDING #( lt_sr_header ).
  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
    APPEND to_upper( 'BillingDocument' ) TO et_requested_orig_elements.
    APPEND to_upper( 'BillingDocumentItem' ) TO et_requested_orig_elements.
  ENDMETHOD.
ENDCLASS.
