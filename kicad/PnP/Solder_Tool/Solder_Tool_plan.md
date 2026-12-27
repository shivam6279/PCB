# Solder tool

Solder paste tool board: plunger and auger steppers on TMC2209 drivers and two load cells on one ADS1220, controlled by an STM32G431 over CAN-FD.

## Requirements

- Supply: 24 V on the same 4-pin connector as CAN
- Connector: JST SH 4-pin, placeholder until a higher-current one is picked
- Motors: Plunger and auger, NEMA8 or NEMA11, within the TMC2209 limit
- Load cells: 2, smallest footprint: one two-channel ADC
- Load cell type: 4-wire, 350 Ohm bridge (assumed)
- Average 24 V motor input current: 0.25 A each (assumed)

## Blocks

- 24V + CAN connector: BM04B-SRSS-TB(LF)(SN)
- Input protection: LTC4368CDD-2#PBF
- 5V buck: AP63205WU-7
- 3V3 LDO: TLV77733PDBVR
- CAN-FD PHY: TJA1051TK/3/1J
- MCU: STM32G431KBU3
- Plunger stepper driver: TMC2209-LA
- Auger stepper driver: TMC2209-LA
- Load cell ADC: ADS1220IRVAR
- Load cell 1
- Load cell 2
- SWD header: FTSH-107-01-L-DV-K

## Connections

- 24V + CAN connector to Input protection: 24V_IN
- Input protection to 5V buck: 24V_MAIN
- 5V buck to 3V3 LDO: 5V0
- 24V + CAN connector to CAN-FD PHY: CAN_H, CAN_L
- CAN-FD PHY to MCU: FDCAN1 TX, RX
- MCU to Plunger stepper driver: STEP, DIR, DIAG, UART addr 0
- MCU to Auger stepper driver: STEP, DIR, DIAG, UART addr 1
- MCU to Load cell ADC: SPI1, CS, DRDY
- Load cell 1 to Load cell ADC: AIN0, AIN1
- Load cell 2 to Load cell ADC: AIN2, AIN3
- SWD header to MCU: SWDIO, SWCLK, NRST

## Power

- 24V_IN 24 V, 0.54 A, 13.1 W
-   24V_MAIN 24 V, 0.54 A, load switch LTC4368CDD-2#PBF, 0 W lost
-     5V0 5 V, 0.18 A, buck AP63205WU-7, 0.16 W lost
-       3V3 3.3 V, 80 mA, LDO TLV77733PDBVR, 0.14 W lost

## Parts

- 1 x STM32G431KBU3 (STMicroelectronics), MCU. Same as the gantry board https://www.st.com/resource/en/datasheet/stm32g431kb.pdf
- 2 x TMC2209-LA (Trinamic), Stepper driver. Same circuit as the main PnP board
- 1 x ADS1220IRVAR (Texas Instruments), 24-bit ADC for both load cells. Two differential inputs, gain 128 and a ratiometric reference in one 3.5 x 3.5 mm package https://www.ti.com/lit/ds/symlink/ads1220.pdf
- 1 x TJA1051TK/3/1J (NXP), CAN-FD transceiver. Same circuit as the main PnP board
- 1 x LTC4368CDD-2#PBF (Analog Devices), Input protection. Same circuit as the main PnP board
- 1 x AP63205WU-7 (Diodes Incorporated), 5 V buck. Same circuit as the main PnP board https://www.diodes.com/assets/Datasheets/AP63200-AP63201-AP63203-AP63205.pdf
- 1 x TLV77733PDBVR (Texas Instruments), 3.3 V LDO. Same circuit as the main PnP board
- 1 x ECS-250-12-33B2Q-JES-TR3 (ECS), 25 MHz crystal. Same part as the main PnP board

## Watch

- One ADS1220 reads the two load cells in turn, not at the same moment.
- The bridges run from the 5 V buck output, which is also the ADC reference (REFP0, REFN0), so supply drift cancels. Filter it at the ADC.
- Stepper sense resistors: use 110 mOhm instead of the main board's 2 mOhm, which gives 1.77 A RMS full scale.
- Input protection sense resistor changes from 2 mOhm (25 A trip) to 20 mOhm (2.5 A trip).
- The JST SH placeholder is rated 1.0 A, less than the 2.5 A protection trip current.
- The LTC4368-2 disconnects at 3 mV reverse, so energy from a braking motor stays on this board's 24 V bus.
- The overvoltage trip of the reused protection circuit is 31.9 V, above the 29 V maximum supply of the TMC2209 listed in the library.

## Open questions

- Final 24 V + CAN connector.
- Load cell part numbers and their connector.
- Motor part numbers, to set the run currents.
