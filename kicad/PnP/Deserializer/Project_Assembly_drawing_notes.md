# Project_Assembly.PCBDwf (Altium Draftsman drawing)

KiCad has no Draftsman. This file keeps the drawing's text content; the views are approximated by jobs in the project jobset (listed below).

- Source document recorded in the drawing: `Project.PcbDoc`
- Board recorded in the views: `POE_dev_board_1G.PcbDoc` (the drawing was created from a template made for that board; template values such as the specification table describe that board, not this one)

## Document parameters (non-empty)

| Name | Value |
|---|---|
| Author | Shivam Sharma |
| ApprovedBy | N/A |
| Title | PCB ASSEMBLY SPECIFICATIONS |
| Rule | * |
| Organization | My Company |
| Address1 | Address Line 1 |
| Address2 | Address Line 2 |
| Address3 | Address Line 3 |
| Address4 | Address Line 4 |
| CompanyName | * |
| Engineer | * |
| ImagePath | * |

## Sheet 1: Summary

Sheet size A3.

Views:

- BoardProjectionViewData: "View from =ViewSide side (Scale =ViewScale)" (side ISOBack)
- BoardProjectionViewData: "View from =ViewSide side (Scale =ViewScale)" (side ISOFront)
- BoardAssemblyViewData: "View from =ViewSide side (Scale =ViewScale)" (side Top)
- BoardAssemblyViewData: "View from =ViewSide side (Scale =ViewScale)" (side Bottom)

### SPECIFICATIONS

| NOTE # | NOTE |
|---|---|
| 1 | ALL SPECIFICATIONS REFERENCED SHALL BE OF THE LATEST REVISION UNLESS OTHERWISE NOTED |
| 2 | SUPPLIER SHALL NOT MODIFY THE DESIGN WITHOUT WRITTEN PERMISSION |
| 3 | REFER TO EXCEL BOM FOR UP-TO-DATE INFORMATION |
| 4 | THE BOM IN THIS DOCUMENT IS PURELY AN AID TO ASSEMBLY OPERATIONS AND MAY NOT HAVE THE MOST UP-TO-DATE DATA OR ALL APPROVED COMPONENT ALTERNATIVE. |

Notes on the sheet:

> =Title
> "=ProjectTitle"
> Variant: "=VariantName"

## Sheet 2: Realistic View Top

Sheet size A3.

Views:

- BoardRealisticViewData: "Realistic View TOP"

## Sheet 3: Assembly View Top

Sheet size A3.

Views:

- BoardAssemblyViewData: "View from =ViewSide side (Scale =ViewScale)" (side Top, scale 2.5)

## Sheet 4: Assembly View Bottom

Sheet size A3.

Views:

- BoardRealisticViewData: "Realistic View BOTTOM"

## Sheet 5: Assembly View Bottom

Sheet size A3.

Views:

- BoardAssemblyViewData: "View from =ViewSide side (Scale =ViewScale)" (side Bottom, scale 2.5)

## Sheet 6: Isometric Views

Sheet size A3.

Views:

- BoardProjectionViewData: "View from =ViewSide side (Scale =ViewScale)" (side ISOFront)
- BoardProjectionViewData: "View from =ViewSide side (Scale =ViewScale)" (side ISOBack)

## Sheet 7: BOM

Sheet size A3.

Views:

- BillOfMaterialsView: "Bill Of Materials" (side All)

Notes on the sheet:

> BOM FOR REFERENCE ONLY
> ALWAYS REFER TO THE LATEST EXCEL BOM PROVIDED
> Please consider  LCSC (立创商城) as our first supplier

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

- Assembly view Top (pcb_export_pdf)
- Assembly view Bottom (pcb_export_pdf)
- Realistic view Top (pcb_render)
- Realistic view Bottom (pcb_render)
- Isometric view front (pcb_render)
- Isometric view back (pcb_render)
- Bill of materials (sch_export_bom)

## Not reproducible in KiCad

- Draftsman sheet composition (several views, tables and notes placed on one sheet, sheet zones, A3 template with logo): KiCad plots one board view per PDF page with the board's own drawing sheet
- Layer Stack Legend graphic and Drill Table placed on the sheet: the stack is listed above; the drill table is in the KiCad drill map PDF and drill report
- Assembly views drawn from component bodies/outlines with hole display filtering: approximated by F.Fab/B.Fab + Edge.Cuts plots
- Isometric projection views (vector): approximated by 3D raytraced renders
- BOM table on the sheet: exported as CSV instead
- Dimensions, callouts and view scale annotations
