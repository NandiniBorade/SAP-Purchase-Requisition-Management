*&---------------------------------------------------------------------*
*& Include          ZPURCHASE_REQ_O01
*&---------------------------------------------------------------------*

MODULE status_0100 OUTPUT.

  SET PF-STATUS 'ZPURCHASE_STATUS_1'.
  SET TITLEBAR 'ZPURCHASE_TITLE_1'.

ENDMODULE.

MODULE status_0200 OUTPUT.

  SET PF-STATUS 'ZPURCHASE_STATUS_1'.
  SET TITLEBAR 'ZPURCHASE_TITLE_1'.

   IF gv_request_date IS INITIAL.
    gv_request_date = sy-datum.
  ENDIF.

ENDMODULE.

MODULE status_0300 OUTPUT.

  SET PF-STATUS 'ZPURCHASE_STATUS_1'.
  SET TITLEBAR 'ZPURCHASE_TITLE_1'.

ENDMODULE.

MODULE status_0400 OUTPUT.

  SET PF-STATUS 'ZPURCHASE_STATUS_1'.
  SET TITLEBAR 'ZPURCHASE_TITLE_1'.

ENDMODULE.

MODULE status_0500 OUTPUT.

  SET PF-STATUS 'ZPURCHASE_STATUS_1'.
  SET TITLEBAR 'ZPURCHASE_TITLE_1'.

ENDMODULE.

MODULE status_0600 OUTPUT.

  SET PF-STATUS 'ZPURCHASE_STATUS_1'.
  SET TITLEBAR 'ZPURCHASE_TITLE_1'.

  IF go_alv IS INITIAL.
    PERFORM display_alv.
  ENDIF.

ENDMODULE.
