*&---------------------------------------------------------------------*
*& Include          ZPURCHASE_REQ_TOP_1
*&---------------------------------------------------------------------*
TABLES: zpurchase_req,
        lfa1,
        mara,
        makt.

TYPES: BEGIN OF ty_purchase,
         request_id   TYPE zpurchase_req-request_id,
         item_no      TYPE zpurchase_req-item_no,
         request_date TYPE zpurchase_req-request_date,
         lifnr        TYPE zpurchase_req-lifnr,
         matnr        TYPE zpurchase_req-matnr,
         maktx        TYPE zpurchase_req-maktx,
         quantity     TYPE zpurchase_req-quantity,
         unit         TYPE zpurchase_req-unit,
         rate         TYPE zpurchase_req-rate,
         amount       TYPE zpurchase_req-amount,
         waers        TYPE zpurchase_req-waers,
         status       TYPE zpurchase_req-status,
       END OF ty_purchase.

DATA: gt_purchase TYPE STANDARD TABLE OF ty_purchase,
      gs_purchase TYPE zpurchase_req.

DATA: gv_request_id   TYPE zpurchase_req-request_id,
      gv_item_no      TYPE C LENGTH 5,
      gv_request_date TYPE zpurchase_req-request_date,
      gv_lifnr        TYPE lfa1-lifnr,
      gv_vendor       TYPE lfa1-name1,
      gv_matnr        TYPE mara-matnr,
      gv_maktx        TYPE makt-maktx,
      gv_quantity     TYPE zpurchase_req-quantity,
      gv_unit         TYPE zpurchase_req-unit,
      gv_rate         TYPE zpurchase_req-rate,
      gv_amount       TYPE zpurchase_req-amount,
      gv_waers        TYPE zpurchase_req-waers,
      gv_status       TYPE zpurchase_req-status.

DATA: go_container TYPE REF TO cl_gui_custom_container,
      go_alv       TYPE REF TO cl_gui_alv_grid.

DATA: gt_fieldcat TYPE lvc_t_fcat,
      gs_layout   TYPE lvc_s_layo.
