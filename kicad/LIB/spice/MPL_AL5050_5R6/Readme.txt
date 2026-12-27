*Copyright ? 2020 MPS MPL Power Inductors Series
*For additional information, see www.monolithicpower.com

*Pspice-Library V1.4 assembled on Sep, 24, 2025

*This Pspice library contains all MPL Power Inductors Series

*Note:
*===============================================================
*Using these models outside its specification can lead to false results.
*The models describe the behaviour of typical elements, please keep in mind 
*the following: Real components can vary in the range given in the datasheets.


This library inlcudes 
Molded Series (MPL-AL / AT / AY), Semi-Shielded Series (MPL-SE), Shielded Series (MPL-SR7345)
MPL-ALSeries
===============================================================
The MPL-AL Series offers Low DCR/ACR and a flat-wire
construction, which provides even higher current ratings
than round-wire molded inductors.
Inductor size available MPL-AL / 4020 5030 5050 6050 6060

MPL-ATSeries
===============================================================
The MPL-AT Series offers a very low profile where height is
a design restriction. This series also offers Low DCR/ACR
and the ability to handle high current.
Inductor size available MPL-AT / 2010 2512 

MPL-AYSeries
===============================================================
The MPL-AY Series offers Low DCR/ACR and the ability to
handle high current.
Inductor size available  MPL-AY / 1050 1265

Semi-Shielded Series (MPL-SE)
MPL-SESeries
===============================================================
The MPL-SE semi-shielded power inductors are
shielded by an external magnetic epoxy resin for better
magnetic characteristics. Their design offers a lower DCR
and higher current capabilities.
Inductor size available  MPL-SE / 2512 4030 5040 6040

Shielded Series (MPL-SR)
MPL-SRSeries
===============================================================
The MPL-SR shielded power inductors offers improved mechanical 
stability and MnZn Core for better efficiency.

Inductor size available MPL-SR / 7345

Installation of MPL-XXSeries Model Library
===============================================================

Each MPL-XXSeries (MPS Power Inductor) for the 
circuit design program Pspice include the 
following 2 files:

MPL_XXSeries_Pspice.lb	ASCII data file. 
			Contains the data required for simulation. 
		
MPL_IND_PSPICE.olb	Symbol data file.
	                Graphics information required by the graphic user interface

There are two ways to install the library in PSpice:
===============================================================
1.0)  Place the library file: PSpice -> Edit Simulation Profile. Choose Configuration Files tab and Library category, then add MPL_XXSeries_Pspice.lb to Design.
    
1.1)  Place the symbol file: Place -> Part. Click add library(Alt+A) and choose MPL_IND_PSPICE.olb.

1.2)  Place the model in your schematic: choose the Part No. in Part List and click Enter.
	  

Note: In this case the library can be use with all schematic file.

    
