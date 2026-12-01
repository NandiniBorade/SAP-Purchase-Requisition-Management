*&---------------------------------------------------------------------*
*& Include          ZPURCHASE_REQ_I01
*&---------------------------------------------------------------------*
MODULE user_command_0100 INPUT.

  CASE sy-ucomm.

    WHEN 'CREATE'.
      CALL SCREEN 0200.

    WHEN 'DISPLAY'.
      CALL SCREEN 0300.

    WHEN 'MODIFY'.
      CALL SCREEN 0400.

    WHEN 'DELETE'.
      CALL SCREEN 0500.

    WHEN 'REPORT'.
      CALL SCREEN 0600.

    WHEN 'EXIT'.
      LEAVE PROGRAM.

  ENDCASE.

ENDMODULE.

MODULE user_command_0200 INPUT.

  CASE sy-ucomm.

    WHEN 'SAVE'.
      PERFORM save_purchase.

    WHEN 'CLEAR'.
      PERFORM CLEAR_FIELDS.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

  ENDCASE.

ENDMODULE.

MODULE validate_vendor INPUT.

  CLEAR gv_vendor.

  IF gv_lifnr IS NOT INITIAL.

    SELECT SINGLE name1
      INTO gv_vendor
      FROM lfa1
      WHERE lifnr = gv_lifnr.

    IF sy-subrc <> 0.
      CLEAR gv_vendor.
      MESSAGE 'Invalid Vendor Number' TYPE 'E'.
    ENDIF.

  ENDIF.

ENDMODULE.
MODULE validate_material INPUT.

  DATA lv_matnr TYPE mara-matnr.

  IF gv_matnr IS INITIAL.
    CLEAR gv_maktx.
    EXIT.
  ENDIF.

  SELECT SINGLE matnr
    INTO lv_matnr
    FROM mara
    WHERE matnr = gv_matnr.

  IF sy-subrc <> 0.
    MESSAGE 'Invalid Material Number' TYPE 'E'.
  ENDIF.

  SELECT SINGLE maktx
    INTO gv_maktx
    FROM makt
    WHERE matnr = gv_matnr
      AND spras = sy-langu.

  IF sy-subrc <> 0.
    MESSAGE 'Material Description Not Found' TYPE 'E'.
  ENDIF.

 " MESSAGE gv_maktx TYPE 'I'.

ENDMODULE.
MODULE calculate_amount INPUT.

  CLEAR gv_amount.

  IF gv_quantity IS NOT INITIAL
     AND gv_rate IS NOT INITIAL.

    gv_amount = gv_quantity * gv_rate.

  ENDIF.

ENDMODULE.
MODULE user_command_0300 INPUT.

  CASE sy-ucomm.

    WHEN 'SEARCH'.
      PERFORM display_purchase.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

  ENDCASE.

ENDMODULE.
MODULE user_command_0400 INPUT.

  CASE sy-ucomm.

    WHEN 'SEARCH'.
      PERFORM search_purchase.

    WHEN 'UPDATE'.
      PERFORM update_purchase.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

  ENDCASE.

ENDMODULE.
MODULE user_command_0500 INPUT.

  CASE sy-ucomm.

    WHEN 'SEARCH'.
      PERFORM search_delete_purchase.

    WHEN 'DELETE'.
      PERFORM delete_purchase.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

  ENDCASE.

ENDMODULE.
MODULE user_command_0600 INPUT.

  CASE sy-ucomm.

    WHEN 'BACK'.
      LEAVE TO SCREEN 0100.

  WHEN 'EXIT'.
      LEAVE PROGRAM.

  ENDCASE.

ENDMODULE.
