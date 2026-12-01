*&---------------------------------------------------------------------*
*& Include          ZPURCHASE_REQ_F01
*&---------------------------------------------------------------------*
FORM clear_fields.

  CLEAR: gv_request_id,
         gv_item_no,
         gv_request_date,
         gv_lifnr,
         gv_vendor,
         gv_matnr,
         gv_maktx,
         gv_quantity,
         gv_unit,
         gv_rate,
         gv_amount,
         gv_waers,
         gv_status.

ENDFORM.
FORM save_purchase.

  IF gv_request_id IS INITIAL.
    MESSAGE 'Enter Request ID' TYPE 'E'.
  ENDIF.

  IF gv_lifnr IS INITIAL.
    MESSAGE 'Enter Vendor Number' TYPE 'E'.
  ENDIF.

  IF gv_matnr IS INITIAL.
    MESSAGE 'Enter Material Number' TYPE 'E'.
  ENDIF.

  IF gv_quantity IS INITIAL OR gv_rate IS INITIAL.
    MESSAGE 'Enter Quantity and Rate' TYPE 'E'.
  ENDIF.

  IF gv_waers IS INITIAL.
    gv_waers = 'INR'.
  ENDIF.

  IF gv_status IS INITIAL.
    gv_status = 'PENDING'.
  ENDIF.

  IF gv_item_no IS INITIAL.
    MESSAGE 'Enter Item Number' TYPE 'E'.
  ENDIF.

  IF gv_request_date IS INITIAL.
    gv_request_date = sy-datum.
  ENDIF.

  CLEAR gs_purchase.

  gs_purchase-request_id   = gv_request_id.
  gs_purchase-item_no      = gv_item_no.
  gs_purchase-request_date = gv_request_date.
  gs_purchase-lifnr        = gv_lifnr.
  gs_purchase-matnr        = gv_matnr.
  gs_purchase-maktx        = gv_maktx.
  gs_purchase-quantity     = gv_quantity.
  gs_purchase-unit         = gv_unit.
  gs_purchase-rate         = gv_rate.
  gs_purchase-amount       = gv_amount.
  gs_purchase-waers        = gv_waers.
  gs_purchase-status       = gv_status.

 INSERT zpurchase_req FROM gs_purchase.

  IF sy-subrc = 0.
    MESSAGE 'Purchase Request Saved Successfully' TYPE 'S'.
  ELSE.
    MESSAGE 'Error While Saving Purchase Request' TYPE 'E'.
  ENDIF.

ENDFORM.
FORM display_purchase.

  IF gv_request_id IS INITIAL.
    MESSAGE 'Enter Request ID' TYPE 'E'.
  ENDIF.

  IF gv_item_no IS INITIAL.
    MESSAGE 'Enter Item Number' TYPE 'E'.
  ENDIF.

  CLEAR gs_purchase.

  SELECT SINGLE *
    INTO gs_purchase
    FROM zpurchase_req
    WHERE request_id = gv_request_id
      AND item_no = gv_item_no.

  IF sy-subrc = 0.

    gv_request_date = gs_purchase-request_date.
    gv_lifnr        = gs_purchase-lifnr.
    gv_matnr        = gs_purchase-matnr.
    gv_maktx        = gs_purchase-maktx.
    gv_quantity     = gs_purchase-quantity.
    gv_unit         = gs_purchase-unit.
    gv_rate         = gs_purchase-rate.
    gv_amount       = gs_purchase-amount.
    gv_waers        = gs_purchase-waers.
    gv_status       = gs_purchase-status.

    SELECT SINGLE name1
      INTO gv_vendor
      FROM lfa1
      WHERE lifnr = gv_lifnr.

    MESSAGE 'Record Found Successfully' TYPE 'S'.

  ELSE.

    MESSAGE 'Purchase Request Not Found' TYPE 'E'.

  ENDIF.

ENDFORM.
FORM search_purchase.

  IF gv_request_id IS INITIAL.
    MESSAGE 'Enter Request ID' TYPE 'E'.
  ENDIF.

  IF gv_item_no IS INITIAL.
    MESSAGE 'Enter Item Number' TYPE 'E'.
  ENDIF.

  CLEAR gs_purchase.

  SELECT SINGLE *
    INTO gs_purchase
    FROM zpurchase_req
    WHERE request_id = gv_request_id
      AND item_no = gv_item_no.

  IF sy-subrc = 0.

    gv_request_date = gs_purchase-request_date.
    gv_lifnr        = gs_purchase-lifnr.
    gv_matnr        = gs_purchase-matnr.
    gv_maktx        = gs_purchase-maktx.
    gv_quantity     = gs_purchase-quantity.
    gv_unit         = gs_purchase-unit.
    gv_rate         = gs_purchase-rate.
    gv_amount       = gs_purchase-amount.
    gv_waers        = gs_purchase-waers.
    gv_status       = gs_purchase-status.

    SELECT SINGLE name1
      INTO gv_vendor
      FROM lfa1
      WHERE lifnr = gv_lifnr.

    MESSAGE 'Record Found Successfully' TYPE 'S'.

  ELSE.

    MESSAGE 'Purchase Request Not Found' TYPE 'E'.

  ENDIF.

ENDFORM.
FORM update_purchase.

  IF gv_request_id IS INITIAL.
    MESSAGE 'Enter Request ID' TYPE 'E'.
  ENDIF.

  IF gv_item_no IS INITIAL.
    MESSAGE 'Enter Item Number' TYPE 'E'.
  ENDIF.

  gv_amount = gv_quantity * gv_rate.

  UPDATE zpurchase_req
    SET quantity = gv_quantity
        rate     = gv_rate
        amount   = gv_amount
        status   = gv_status
    WHERE request_id = gv_request_id
      AND item_no    = gv_item_no.

  IF sy-subrc = 0.
    COMMIT WORK.
    MESSAGE 'Purchase Request Updated Successfully' TYPE 'S'.
  ELSE.
    MESSAGE 'Error While Updating Purchase Request' TYPE 'E'.
  ENDIF.

ENDFORM.
FORM search_delete_purchase.

  IF gv_request_id IS INITIAL.
    MESSAGE 'Enter Request ID' TYPE 'E'.
  ENDIF.

  IF gv_item_no IS INITIAL.
    MESSAGE 'Enter Item Number' TYPE 'E'.
  ENDIF.

  CLEAR gs_purchase.

  SELECT SINGLE *
    INTO gs_purchase
    FROM zpurchase_req
    WHERE request_id = gv_request_id
      AND item_no = gv_item_no.

  IF sy-subrc = 0.

    gv_request_date = gs_purchase-request_date.
    gv_lifnr        = gs_purchase-lifnr.
    gv_matnr        = gs_purchase-matnr.
    gv_maktx        = gs_purchase-maktx.
    gv_quantity     = gs_purchase-quantity.
    gv_unit         = gs_purchase-unit.
    gv_rate         = gs_purchase-rate.
    gv_amount       = gs_purchase-amount.
    gv_waers        = gs_purchase-waers.
    gv_status       = gs_purchase-status.

    SELECT SINGLE name1
      INTO gv_vendor
      FROM lfa1
      WHERE lifnr = gv_lifnr.

    MESSAGE 'Record Found Successfully' TYPE 'S'.

  ELSE.
    MESSAGE 'Purchase Request Not Found' TYPE 'E'.
  ENDIF.

ENDFORM.
FORM delete_purchase.

  IF gv_request_id IS INITIAL.
    MESSAGE 'Enter Request ID' TYPE 'E'.
  ENDIF.

  IF gv_item_no IS INITIAL.
    MESSAGE 'Enter Item Number' TYPE 'E'.
  ENDIF.

  DELETE FROM zpurchase_req
    WHERE request_id = gv_request_id
      AND item_no    = gv_item_no.

  IF sy-dbcnt > 0.
    COMMIT WORK.
    MESSAGE 'Purchase Request Deleted Successfully' TYPE 'S'.

    PERFORM clear_fields.

  ELSE.
    MESSAGE 'Purchase Request Not Found' TYPE 'E'.
  ENDIF.

ENDFORM.
FORM build_fieldcat.

  CLEAR gt_fieldcat.

  CLEAR gs_layout.
  gs_layout-zebra = 'X'.
  gs_layout-cwidth_opt = 'X'.

  PERFORM add_field USING 'REQUEST_ID'   'Request ID'.
  PERFORM add_field USING 'ITEM_NO'      'Item Number'.
  PERFORM add_field USING 'REQUEST_DATE' 'Request Date'.
  PERFORM add_field USING 'LIFNR'        'Vendor Number'.
  PERFORM add_field USING 'MATNR'        'Material Number'.
  PERFORM add_field USING 'MAKTX'        'Material Description'.
  PERFORM add_field USING 'QUANTITY'     'Quantity'.
  PERFORM add_field USING 'UNIT'         'Unit'.
  PERFORM add_field USING 'RATE'         'Rate'.
  PERFORM add_field USING 'AMOUNT'       'Amount'.
  PERFORM add_field USING 'WAERS'        'Currency'.
  PERFORM add_field USING 'STATUS'       'Status'.

ENDFORM.
FORM add_field USING p_fieldname TYPE lvc_fname
                     p_coltext   TYPE lvc_txt.

  DATA ls_fieldcat TYPE lvc_s_fcat.

  CLEAR ls_fieldcat.

  ls_fieldcat-fieldname = p_fieldname.
  ls_fieldcat-coltext   = p_coltext.
  ls_fieldcat-scrtext_l = p_coltext.
  ls_fieldcat-scrtext_m = p_coltext.
  ls_fieldcat-scrtext_s = p_coltext.

  APPEND ls_fieldcat TO gt_fieldcat.

ENDFORM.
FORM display_alv.

  SELECT *
    INTO CORRESPONDING FIELDS OF TABLE gt_purchase
    FROM zpurchase_req.

  IF gt_purchase IS INITIAL.
    MESSAGE 'No Purchase Records Found' TYPE 'I'.
    EXIT.
  ENDIF.

  PERFORM build_fieldcat.

  IF go_container IS INITIAL.

    CREATE OBJECT go_container
      EXPORTING
        container_name = 'CC_ALV'.

    CREATE OBJECT go_alv
      EXPORTING
        i_parent = go_container.

  ENDIF.

  CALL METHOD go_alv->set_table_for_first_display
    EXPORTING
      is_layout       = gs_layout
    CHANGING
      it_outtab       = gt_purchase
      it_fieldcatalog = gt_fieldcat.

ENDFORM.
