# Project_PCBFab.PCBDwf (Altium Draftsman drawing)

KiCad has no Draftsman. This file keeps the drawing's text content; the views are approximated by jobs in the project jobset (listed below).

- Source document recorded in the drawing: `Project.PcbDoc`
- Board recorded in the views: `POE_dev_board_1G.PcbDoc` (the drawing was created from a template made for that board; template values such as the specification table describe that board, not this one)

## Document parameters (non-empty)

| Name | Value |
|---|---|
| Author | Shivam Sharma |
| ApprovedBy | N/A |
| Title | PCB MANUFACTURING SPECIFICATIONS |
| Organization | My Company |
| Address1 | Address Line 1 |
| Address2 | Address Line 2 |
| Address3 | Address Line 3 |
| Address4 | Address Line 4 |
| CompanyName | * |
| Engineer | * |
| ImagePath | * |
| Rule | * |
| PageTitle | Gerber Artwork |

## Sheet 1: Stackup

Sheet size A3.

Views:

- LayerStackLegendView: "Layer Stack Legend"

### SPECIFICATIONS

| LENGTH | 62.20mm |
|---|---|
| WIDTH | 42.70mm |
| LAYERS | 2 |
| MATERIAL | FR-4 |
| MATERIAL MIN TG | 130-140 |
| TRACK WIDTH/CLEARANCE | 8 mils / 8 mils |
| THICKNESS | 1.6mm |
| COPPER THICKNESS | 35um (1oz) |
| SOLDERMASK | YES, TOP AND BOTTOM |
| SOLDERMASK COLOR | RED |
| SILKSCREEN | YES, TOP AND BOTTOM |
| SILKSCREEN COLOR | WHITE |
| SURFACE FINISH | HASL LEAD FREE |
| GOLD FINGERS | NO |
| CHAMFERING | NO |
| IMPEDANCE CONTROL | NO |
| HALF-CUT/CASTELLATED HOLES | NO |
| BURIED/BLIND VIAS | NO |
| VIAS FILLED WITH RESIN | NO |
| CARBON MASK | NO |
| COUNTERSINKS/COUNTERBORES | NO |
| Z-AXIS MILLING | NO |
| PEELABLE SOLDERMASK | NO |

### SPECIFICATIONS

| NOTE # | NOTE |
|---|---|
| 1 | ALL SPECIFICATIONS REFERENCED ARE OF THE REVISION SPECIFIED IN THE TITLE BLOCK |
| 2 | SUPPLIER SHALL NOT MODIFY THE DESIGN OR APPROVED STACK-UP WITHOUT WRITTEN PERMISSION |
| 3 | ALL MATERIALS SHALL BE RoHS COMPLIANT AND FINAL PRODUCT SHALL BE ACCEPTABLE TO USE IN RoHS ASSEMBLY. RoHS LOGO SHALL BE MARKED IN SILKSCREEN INK BY THE SUPPLIER WHERE INDICATED BY THE TEXT "PLACE MARKINGS HERE" |
| 4 | COPPER FOIL: REFER TO LAYER STACK LEGEND FOR Cu THICKNESS DETAILS. ALL Cu THICKNESSES ARE FINISHED AND INCLUDE BASE FOIL PLUS Cu PLATING ON PLATED LAYERS |
| 5 | ELECTRICAL TEST: ALL PRINTED CIRCUITS SHALL BE 100% ELECTRICALLY TESTED FOR OPENS/SHORTS USING PROVIDED NETLIST. REJECTED PRINTED BOARDS MUST BE CLEARLY MARKED WITH NON-CONDUCTIVE, PERMANENT INK. |
| 6 | MARKINGS: VENDOR MARKING AND DATE/LOT CODES SHALL BE LOCATED ON THE BOARD IN THE RESERVED AREA AS SPECIFIED IN THE GERBER LAYER "PCBM_NOTES" BY THE TEXT "PLACE MARKINGS HERE". |
| 7 | MARKINGS: THE SIDE ONTO WHICH PLACE THE MARKINGS IS AT THE SUPPLIER DISCRESSION UNLESS OTHERWISE NOTED ONTO THE LAYER "PCBM_NOTES" |
| 8 | SUPPLIER SHALL CHECK PCBM_NOTES LAYER BEFORE ASKING FOR CLARIFICATIONS |
| 9 | MANUFACTURE TENTED/PLUGGED VIAS AS SPECIFIED IN THE GERBER FILES |

Notes on the sheet:

> NON-COPPER LAYER THICKNESS FOR REFERENCE ONLY
> LAYERS OF TYPE "INTERNAL PLANE" ARE NEGATIVE
> "=ProjectTitle"
> =Title
> =Title
> "=ProjectTitle"

## Sheet 2: Drill

Sheet size A3.

Views:

- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 58 (0x1020002), side Top)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 57 (0x1020001), side Top)
- DrillTableBoardView: "Drill Table"
- DrillViewView: "Drill Drawing View (Scale =ViewScale)" (side Top, scale 2)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 32 (0x100ffff), side Top)

Notes on the sheet:

> ALWAYS CAREFULLY READ
> THE NOTES ON THIS LAYER!

## Sheet 3: Copper Layers

Sheet size A3.

Views:

- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 57 (0x1020001), side Top)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 32 (0x100ffff), side Top)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 35 (0x1030008), side Top)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 36 (0x1030009), side Top)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 38 (0x103000b), side Top)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 37 (0x103000a), side Top)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 34 (0x1030007), side Top)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 33 (0x1030006), side Top)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 2 (0x1000002), side Top)
- BoardFabricationViewData: "=ViewLayerName (Scale =ViewScale)" (Altium layer 3 (0x1000003), side Top)

Notes on the sheet:

> Layers

## Title block (template)

Fields: `=CurrentDate`, `=CurrentTime`, `Title:`, `Size:`, `Date:`, `B`, `Prj:`, `=ProjectTitle`, `Sheet =SheetNumber of  =SheetTotal`, `Author:`, `Approved:`, `Variant:`, `=VariantName`, `Edited:`, `=ModifiedDate`, `=ApprovedBy`, `=Author`, `CONFIDENTIAL`, `=DocumentName`, `File:`, `=Title`, `Page Title:`

## Layer stack (from the Altium PcbDoc, as the Layer Stack Legend shows it)

| Layer | Type | Material | Thickness | Dk |
|---|---|---|---|---|
| Top Paste | Surface |  |  |  |
| Top Overlay | Surface |  |  |  |
| Top Solder | Dielectric | SM-001 | 0.5906mil | 4.000 |
| Top Layer | Copper |  | 1.378mil |  |
| Dielectric 1 | Dielectric | PP-006 | 4.5827mil | 4.160 |
| L2 - GND | Copper |  | 0.5984mil |  |
| Dielectric 2 | Dielectric | PP-006 | 11.811mil | 4.200 |
| L3 - SIG | Copper |  | 0.5984mil |  |
| Dielectric 3 | Dielectric | PP-006 | 3.0079mil | 3.910 |
| Dielectric 4 | Dielectric | PP-006 | 3.0079mil | 3.910 |
| L4 - GND | Copper |  | 0.5984mil |  |
| Dielectric 5 | Dielectric | FR4_TG135_TG150_Dk4.3_Df0.02 | 11.811mil | 4.200 |
| L5 - PWR | Copper |  | 0.5984mil |  |
| Dielectric 6 | Dielectric | PP-006 | 3.0079mil | 3.910 |
| Dielectric 7 | Dielectric | PP-006 | 3.0079mil | 3.910 |
| L6 - SIG | Copper |  | 0.5984mil |  |
| Dielectric 8 | Dielectric | PP-006 | 11.811mil | 4.200 |
| L7 - GND | Copper |  | 0.5984mil |  |
| Dielectric 9 | Dielectric | PP-006 | 4.5827mil | 4.160 |
| Bottom Layer | Copper |  | 1.378mil |  |
| Bottom Solder | Dielectric | SM-001 | 0.5906mil | 4.000 |
| Bottom Overlay | Surface |  |  |  |
| Bottom Paste | Surface |  |  |  |

## Reproduced in the KiCad jobset

- Fabrication layer views (pcb_export_pdf)
- Drill drawing + drill table (drill map) (pcb_export_drill)

## Not reproducible in KiCad

- Draftsman sheet composition (several views, tables and notes placed on one sheet, sheet zones, A3 template with logo): KiCad plots one board view per PDF page with the board's own drawing sheet
- Layer Stack Legend graphic and Drill Table placed on the sheet: the stack is listed above; the drill table is in the KiCad drill map PDF and drill report
- Assembly views drawn from component bodies/outlines with hole display filtering: approximated by F.Fab/B.Fab + Edge.Cuts plots
- Isometric projection views (vector): approximated by 3D raytraced renders
- BOM table on the sheet: exported as CSV instead
- Dimensions, callouts and view scale annotations
