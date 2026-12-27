# Gantry Z + vacuum R driver

Drives the Z stepper and the two vacuum R steppers of the PnP gantry from 24 V, controlled over CAN-FD by an STM32G431.

## Requirements

- Supply: 24 V on the 4-pin power + CAN connector
- Motors: Z NEMA17, R1 and R2 NEMA8 or NEMA11, all within the TMC2209 limit
- Control: CAN-FD
- Inputs: Z endstop only, no R index
- Motor supply currents: Z 0.7 A, R1 and R2 0.25 A each from 24 V (assumed)

## Blocks

- 24 V + CAN connector: BM04B-SRSS-TB(LF)(SN)
- Input Protection: LTC4368CDD-2#PBF
- 5V Buck: AP63205WU-7
- 3V3 LDO: TLV77733PDBVR
- CAN-FD: TJA1051TK/3/1J
- MCU: STM32G431KBU3
- Z Driver: TMC2209-LA
- R1 Driver: TMC2209-LA
- R2 Driver: TMC2209-LA
- Z Endstop: BM02B-SRSS-TB(LF)(SN)
- SWD + debug UART: FTSH-107-01-L-DV-K

## Connections

- 24 V + CAN connector to Input Protection: 24V_IN
- Input Protection to 5V Buck: 24V_MAIN
- 5V Buck to 3V3 LDO: 5V0
- 24 V + CAN connector to CAN-FD: CAN_H, CAN_L
- CAN-FD to MCU: CAN_TX, CAN_RX
- MCU to Z Driver: STEP, DIR, DIAG, TMC_UART addr 0
- MCU to R1 Driver: STEP, DIR, DIAG, TMC_UART addr 1
- MCU to R2 Driver: STEP, DIR, DIAG, TMC_UART addr 2
- Z Endstop to MCU: Z_ENDSTOP
- SWD + debug UART to MCU: SWD, UART

## Power

- 24V_IN 24 V, 1.24 A, 29.7 W
-   24V_MAIN 24 V, 1.24 A, load switch LTC4368CDD-2#PBF, 0 W lost
-     5V0 5 V, 0.15 A, buck AP63205WU-7, 0.13 W lost
-       3V3 3.3 V, 80 mA, LDO TLV77733PDBVR, 0.14 W lost

## Parts

- 1 x STM32G431KBU3 (), MCU with CAN-FD. Used in OpticalSensor; the same on both new boards
- 3 x TMC2209-LA (), Stepper driver. Same as the main PnP board
- 1 x TJA1051TK/3/1J (), CAN-FD transceiver. Same as the main PnP board
- 1 x LTC4368CDD-2#PBF (), Input protection. Same as the main PnP board
- 1 x AP63205WU-7 (), 5 V buck. Same as the main PnP board
- 1 x TLV77733PDBVR (), 3.3 V LDO. Same as the main PnP board
- 1 x ECS-250-12-33B2Q-JES-TR3 (), 25 MHz crystal. Same as the main PnP board

## Watch

- The JST SH placeholder is rated 1.0 A per contact, but about 1.24 A is needed: do not run all motors at full current through it.
- Stepper sense resistors are 110 mOhm: 1.77 A RMS at full scale, set lower over UART.
- Input sense resistor is 20 mOhm: trips at 2.5 A typical.
- Overvoltage cut-off is 27.6 V, below the TMC2209's 29 V; the main PnP board cuts off at 31.9 V.
- The LTC4368-2 disconnects on reverse current, so braking energy stays on this board's 24 V bus.

## Open questions

- Final power + CAN connector, rated at least 2.5 A per contact.
- Motor part numbers, to set the run currents.
