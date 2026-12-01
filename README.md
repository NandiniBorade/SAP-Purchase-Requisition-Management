**#Purchase Requisition Management System**

**Project Overview**

The Purchase Requisition Management System is an SAP ABAP-based application developed using Module Pool Programming and ALV Reporting.

The application helps users create, display, modify, delete, and manage purchase requisition records. It also validates vendor and material details using standard SAP tables.

**Technologies Used**

- SAP ABAP
- SAP S/4HANA
- Module Pool Programming
- ABAP Dictionary (SE11)
- ALV Report
- Open SQL
- SAP GUI

Database Tables

Custom Table

- ZPURCHASE_REQ – Stores purchase requisition details.

**Standard SAP Tables**

- LFA1 – Vendor Master Data
- MARA – Material Master Data
- MAKT – Material Description

**Project Functionalities**

1. Create Purchase Requisition
2. Display Purchase Requisition
3. Modify Purchase Requisition
4. Delete Purchase Requisition
5. Vendor Number Validation
6. Material Number Validation
7. Automatic Material Description Fetching
8. Automatic Amount Calculation
9. Purchase Requisition ALV Report
10. Database Record Management

**Module Pool Screens**

Screen Number| Description
0100| Main Menu
0200| Create Purchase Requisition
0300| Display Purchase Requisition
0400| Modify Purchase Requisition
0500| Delete Purchase Requisition
0600| ALV Report

**Program Structure**

- ZMP_PURCHASE_REQ_1 – Main Module Pool Program
- ZPURCHASE_REQ_TOP_1 – Global Data Declarations
- ZPURCHASE_REQ_O01 – Process Before Output (PBO)
- ZPURCHASE_REQ_I01 – Process After Input (PAI)
- ZPURCHASE_REQ_F01 – Subroutines and Business Logic

**Execution Steps**

1. Execute transaction code ZPURCHASE_REQ.
2. Select the required operation from the Main Menu.
3. Enter the purchase requisition details.
4. Validate vendor and material information.
5. Save or manage the purchase requisition.
6. View all records through the ALV Report.

**Screenshots**

Refer to the "03_Screen_Screenshots" and "04_Testing_Evidence" folders for application screens and testing evidence.

**Learning Outcomes**

- Practical experience in SAP ABAP Module Pool Programming.
- Working with standard SAP tables and custom database tables.
- Implementing CRUD operations using Open SQL.
- Developing validation and calculation logic.
- Creating ALV Reports.
- Understanding PBO and PAI processing.

**Author**

Nandini Borade

SAP ABAP Developer

GitHub: https://github.com/NandiniBorade
