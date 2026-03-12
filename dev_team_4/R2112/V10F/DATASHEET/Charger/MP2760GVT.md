|     |     |     |     |     |     |     |     |     | MP2760  |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | ------- | --- |
I2C-Controlled, 1-Cell to 4-Cell Buck-Boost
Charger with NVDC Power Path Management
| DESCRIPTION  |     |     |     |     |     | FEATURES  |     |     |     |     |
| ------------ | --- | --- | --- | --- | --- | --------- | --- | --- | --- | --- |
The MP2760 is a buck-boost charger for battery  •  Buck-Boost Charger for 1 to 4 Cells in
packs with 1 to 4 cells in series. It accepts a
Series Battery Pack
wide  4V  to  22V  input  voltage  (V )  range  to  •  4V to 22V Input Voltage (V )
|     |     |     |     | IN  |     |     |     |     | IN  |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
charge the battery. The battery voltage can be  •  Up to 26V Sustainable Voltage (Up to 28V
| above       | or  below  | V   | due  to  the  | buck-boost  |     |                                             |     |     |     |     |
| ----------- | ---------- | --- | ------------- | ----------- | --- | ------------------------------------------- | --- | --- | --- | --- |
|             |            | IN  |               |             |     | with External MOSFET)                       |     |     |     |     |
| topology.   |            |     |               |             |     | •  Supports USB 2.0, USB 3.0, USB 3.1, USB  |     |     |     |     |
When  the  input  is  present,  the  MP2760  3.2, Type-C and USB PD 3.0 Settings
|     |     |     |     |     |     | •  Smooth Transition for Buck and Boost Mode   |     |     |     |     |
| --- | --- | --- | --- | --- | --- | ---------------------------------------------- | --- | --- | --- | --- |
operates in charge mode. The device measures
the battery voltage and charges the battery with  •  Configurable Maximum Input Current (I )
IN
four  phases:  constant  current  trickle  charge,  Limit and Minimum V IN  Limit
constant  current  pre-charge,  constant  current  •  Up to 6A Configurable Charge Current
fast  charge,  and  constant  voltage  charge.  •  Configurable Battery-Full Voltage Up to
4.68V/Cell with 0.5% Accuracy
Additional features include charge termination
and automatic recharge.  •  Configurable 4V to 21V IN Output Voltage in
|                                            |                                        |     |     |     |     | Source Mode (V                 |     | ) with 20mV/Step   |     |     |
| ------------------------------------------ | -------------------------------------- | --- | --- | --- | --- | ------------------------------ | --- | ------------------ | --- | --- |
| The MP2760 integrates the input current (I |                                        |     |     |     | )   |                                |     | IN_SRC             |     |     |
|                                            |                                        |     |     |     | IN  | •  Compatible with USB PD 3.0  |     |                    |     |     |
| limit and V                                |  limit to avoid overloading the input  |     |     |     |     |                                |     |                    |     |     |
IN
|     |     |     |     |     |     | •  Up to 6A Output Current with 50mA/Step  |     |     |     |     |
| --- | --- | --- | --- | --- | --- | ------------------------------------------ | --- | --- | --- | --- |
power source. This is compliant with USB PD
| specifications.  |         |                    |                 |             |     | 500kHz to 1.2MHz Configurable f              |     |     | SW   |     |
| ---------------- | ------- | ------------------ | --------------- | ----------- | --- | -------------------------------------------- | --- | --- | ---- | --- |
|                  |         |                    |                 |             |     | •  I2C or SMBus Host Control Interface       |     |     |      |     |
| The              | MP2760  | provides           | narrow-voltage  |             | DC  |                                              |     |     |      |     |
|                  |         |                    |                 |             |     | •  Input Power Source Status Indication Pin  |     |     |      |     |
| (NVDC)           | power   | path  management.  |                 | A  battery  |     |                                              |     |     |      |     |
|                  |         |                    |                 |             |     | •  Integrated 10-Bit ADC for Monitoring      |     |     |      |     |
FET (BATFET) controls an external N-channel
|         |     |           |                |          |     | •  Analog Output Pin to Monitor Battery  |     |     |     |     |
| ------- | --- | --------- | -------------- | -------- | --- | ---------------------------------------- | --- | --- | --- | --- |
| MOSFET  | to  | regulate  | the  system’s  | minimum  |     |                                          |     |     |     |     |
Current in Charge Mode and Source Mode
| voltage  | and  | provide  | a  battery  | supplement  |     |                                            |     |     |     |     |
| -------- | ---- | -------- | ----------- | ----------- | --- | ------------------------------------------ | --- | --- | --- | --- |
|          |      |          |             |             |     | •  Input OVP, System OVP, and Battery OVP  |     |     |     |     |
function. The device can also supply a wide 4V
|     |     |     |     |     |     | •  System SCP in Charge Mode  |     |     |     |     |
| --- | --- | --- | --- | --- | --- | ----------------------------- | --- | --- | --- | --- |
to 21V voltage range at the IN pin when source
|     |     |     |     |     |     | •  Output SCP in USB PD Source Mode  |     |     |     |     |
| --- | --- | --- | --- | --- | --- | ------------------------------------ | --- | --- | --- | --- |
mode is enabled. The MP2760 also has an IN
output current in source mode (I ) limit up  •  Battery Missing Detection
IN_SRC
|                  |        |                 |       |      |     | •  NTC Pin Floating Detection             |     |     |     |     |
| ---------------- | ------ | --------------- | ----- | ---- | --- | ----------------------------------------- | --- | --- | --- | --- |
| to  6A.          | These  | are  compliant  | with  | USB  | PD  |                                           |     |     |     |     |
| specifications.  |        |                 |       |      |     | •  Integrated N-Channel MOSFET for Input  |     |     |     |     |
Power Pass-Through or OVP
| The charge and discharge parameters (e.g. I |                |           |           |          |       |                                          |     |     |     |     |
| ------------------------------------------- | -------------- | --------- | --------- | -------- | ----- | ---------------------------------------- | --- | --- | --- | --- |
|                                             |                |           |           |          | IN    | •  Integrated N-Channel MOSFET for NVDC  |     |     |     |     |
| limit,                                      | V IN   limit,  | charging  | current,  | battery  | full  |                                          |     |     |     |     |
Power Path Control
regulation voltage, IN output voltage in source
|         |        |          |                      |     |     | •  Configurable Battery Temperature          |     |     |     |     |
| ------- | ------ | -------- | -------------------- | --- | --- | -------------------------------------------- | --- | --- | --- | --- |
| mode (V |        | ), and I | ) can be configured  |     |     |                                              |     |     |     |     |
|         | IN_SRC | IN_SRC   |                      |     |     | Protection Threshold, Compliant with JEITA   |     |     |     |     |
via the I2C/SMBus interface. The MP2760 can
|       |          |           |             |              |     | •  Thermal Regulation and Thermal Shutdown  |     |     |     |     |
| ----- | -------- | --------- | ----------- | ------------ | --- | ------------------------------------------- | --- | --- | --- | --- |
| also  | provide  | statuses  | and  fault  | information  |     |                                             |     |     |     |     |
|       |          |           |             |              |     | •  Available in a TQFN-30 (4mmx5mm)         |     |     |     |     |
through the I2C/SMBus registers.
Package
To guarantee safe operation, the IC limits the
APPLICATIONS
| die  temperature  |     | to  a  | configurable  | threshold.  |     |     |     |     |     |     |
| ----------------- | --- | ------ | ------------- | ----------- | --- | --- | --- | --- | --- | --- |
Other safety features include input over-voltage  •  Ultrabooks, Notebooks, Tablets
protection  (OVP),  battery  OVP,  system  OVP,  •  USB PD Devices
thermal shutdown, and a configurable timer to
|     |     |     |     |     |     | •  General Multiple-Cell Applications  |     |     |     |     |
| --- | --- | --- | --- | --- | --- | -------------------------------------- | --- | --- | --- | --- |
prevent prolonged charging of a dead battery.
All MPS parts are lead-free, halogen-free, and adhere to the RoHS directive.
| The  | MP2760  | is  available  | in  | a  TQFN-30  |     |                  |          |                          |                 |          |
| ---- | ------- | -------------- | --- | ----------- | --- | ---------------- | -------- | ------------------------ | --------------- | -------- |
|      |         |                |     |             |     | For  MPS  green  | status,  | please  visit  the  MPS  | website  under  | Quality  |
(4mmx5mm) package.  Assurance.  “MPS”,  the  MPS  logo,  and  “Simple,  Easy  Solutions”  are
trademarks of Monolithic Power Systems, Inc. or its subsidiaries.
|                  |     |     |     |     |                     |     |     |     |     | 1   |
| ---------------- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     |     | MonolithicPower.com |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |
| --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL APPLICATION
| B      | S S | B   |
| ------ | --- | --- |
| IA P S | W W | S   |
T
| T      | 1 2 | 2   |
| ------ | --- | --- |
| IA N 1 |     |     |
R S 1 T o  S y s te m
S Y S
IN
B G A T E
|     | Q 1 | Q 3 |
| --- | --- | --- |
A C G A T E B A T F E T
S R P
A D P R S 2
|     | Q 2 | Q 4 |
| --- | --- | --- |
S R N
| F B |           | B A T T |
| --- | --------- | ------- |
|     | M P 2 7 6 | 0       |
A D D R
N T C
| A C O K |     | V N T C |
| ------- | --- | ------- |
Pn D  lle
S D A
T S
C o tr o r
S C L
V C C
IN T
A G N D
P G N D

  2
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
  © 2023 MPS. All Rights Reserved.

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
ORDERING INFORMATION
|     | Part Number*       |     | Package  | Top Marking  | MSL Rating  |     |
| --- | ------------------ | --- | -------- | ------------ | ----------- | --- |
|     | MP2760GVT-xxxx**   |     |          | See Below    | 1           |     |
|     | MP2760GVT-000A***  |     |          | See Below    | 1           |     |
TQFN-30
|     | MP2760GVT-010A****  |     |     | See Below  | 1   |     |
| --- | ------------------- | --- | --- | ---------- | --- | --- |
(4mmx5mm)
|     | MP2760GVT-030A*****   |     |                 | See Below  | 1   |     |
| --- | --------------------- | --- | --------------- | ---------- | --- | --- |
|     | MP2760GVT-040A******  |     |                 | See Below  | 1   |     |
|     | EVKT-MP2760           |     | Evaluation kit  | See Below  | -   |     |
* For Tape & Reel, add suffix -Z (e.g. MP2760GVT-xxxx-Z).
** “xxxx” is the register setting option. Contact an MPS FAE to obtain an “xxxx” value.
*** “-000A” is the factory default for 2-cell applications. This content can be viewed in the I2C register map.
**** “-010A” is the factory default for 1-cell applications.
***** “-030A” is the factory default for 3-cell applications.
****** “-040A” is the factory default for 4-cell applications.
TOP MARKING

MPS: MPS prefix
Y: Year code
WW: Week code
MP2760: Part number
LLLLLL: Lot number

EVALUATION KIT EVKT-MP2760
EVKT-MP2760 kit contents (items below can be ordered separately):
| #  Part Number    |     | Item                     |     |     |     | Quantity  |
| ----------------- | --- | ------------------------ | --- | --- | --- | --------- |
| 1  EV2760-VT-00A  |     | MP2760 evaluation board  |     |     |     | 1         |
Includes one USB to I2C communication interface, one USB
| 2  EVKT-USBI2C-02 bag  |     |     |     |     |     | 1   |
| ---------------------- | --- | --- | --- | --- | --- | --- |
cable, and one ribbon cable
3  Online resources  Include datasheet, user guide, product brief, and GUI  1
Order directly from MonolithicPower.com or our distributors.
Input Power
Supply
|     | GUI | USB Cable | USB to I2C  | Ribbon Cable |     |     |
| --- | --- | --------- | ----------- | ------------ | --- | --- |
EV2760-VT-00A Battery
Communication
Interface
Load

Figure 1: EVKT-MP2760 Evaluation Kit Set-Up
  3
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
PACKAGE REFERENCE
TOP VIEW
MP2760 Rev. 1.2 MonolithicPower.com 4
6/15/2023 MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
© 2023 MPS. All Rights Reserved.
T S
V C
A G N
S D
S C
IN
A D D
/IM O
V N T
N T
C
D
A
L
T
R
N
C
C
1
2
3
4
5
6
7
8
9
CCV
3 0
1 0
NTC
BF
2 9
1 1
ACOK
PDA
2
1
BATT
8
2
ETAGCA
2 7
1 3
BGATE
PAI
2 6
1 4
SRN
NAI
2 5
1 5
SRP
2 4
2 3
2 2
2 1
2 0
1 9
1 8
1 7
1 6
IA N
B S T 1
IN
S W 1
P G N D
S W 2
S Y S
B S T 2
TQFN-30 (4mmx5mm)

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
PIN FUNCTIONS
Pin # Name Description
VCC LDO output. Connect a 4.7μF ceramic capacitor from the VCC pin to AGND. VCC
1, 30 VCC
is a 3.6V output that can pull up the internal circuit and open-drain pins.
2 AGND Analog ground. All parameter settings refer to this ground.
I2C/SMBus data. The SDA pin is an open drain. Connect SDA to the logic rail through a
3 SDA
10kΩ resistor.
I2C/SMBus clock. The SCL pin is an open drain. Connect SCL to the logic rail through a
4 SCL
10kΩ resistor.
5 - I - N ----- T --- Interrupt request output. This pin is open-drain structure that must be pulled up to VCC
via an external 10kΩ resistor.
6 ADDR Internal use. Connect a resistor less than 115kΩ to the AGND pin.
Temperature sense/current monitoring. This pin can be used as either a temperature
7 TS/IMON sense pin or a current monitoring pin. If this pin is configured as IMON, it can monitor the
battery charging current in charge mode, and the discharging current in source mode.
Battery temperature-sense bias. The VNTC pin is used as the voltage bias of the NTC
8 VNTC
comparator resistor divider for both the feedback and reference.
Negative temperature coefficient thermistor pin. The NTC pin is the battery
9, 10 NTC
temperature-sense input.
11 A ---- C ----- O ----- K --- Input power good indication. This pin is an open-drain output that indicates when the
adapter is present. This pin must be pulled up to VCC via an external 10kΩ resistor.
Battery pin. Connect the BATT pin to the battery pack’s positive terminal. It is
12 BATT recommended to use two 22μF ceramic capacitors. To reduce IR drop, place the battery
as close as possible to the BATT pin.
Battery N-channel MOSFET gate driver. The BGATE pin drives the N-channel
13 BGATE
MOSFET between the SYS and BATT pins.
14 SRN Sense resistor negative terminal.
15, 16 SRP Sense resistor positive terminal.
17 BST2 Bootstrap. Connect a 100nF bootstrap capacitor between the BSTx and SWx pins to
form a floating supply across the power switch driver. This drives the power MOSFET’s
23 BST1
gate above the supply voltage.
System pin. SYS is the power output of the MP2760. Place a 1μF ceramic capacitor
18 SYS from SYS to PGND, and as close as possible to the IC. It is recommended to use four
22μF ceramic capacitors and one 1μF ceramic capacitor.
19 SW2 Switching node. SW2 is the middle point of the boost phase’s half-bridge.
20 PGND Power ground.
21 SW1 Switching node. SW1 is the middle point of the buck phase’s half-bridge.
Input pin. IN is the power stage input of the IC. It is recommended to place four 10μF
22 IN
ceramic capacitors at IN.
24, 25 IAN Input current-sense negative terminal.
26 IAP Input current-sense positive terminal.
Input N-channel MOSFET gate driver. The ACGATE pin drives the external pass-
27 ACGATE through N-channel MOSFET. Connect a 1MΩ resistor between ACGATE and the N-
channel MOSFET’s source port.
MP2760 Rev. 1.2 MonolithicPower.com 5
6/15/2023 MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
© 2023 MPS. All Rights Reserved.

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
PIN FUNCTIONS (continued)
| Pin #  Name  | Description  |     |     |     |     |
| ------------ | ------------ | --- | --- | --- | --- |
Adapter voltage sense. If the ADP over-voltage protection (OVP) threshold is reached,
an external OVP MOSFET (if available) is turned off by the ACGATE driver, and the
28  ADP
power stage is disabled. The MP2760 should draw its internal biased voltage from ADP.
It is recommended to place one 10μF ceramic capacitor at ADP.
Feedback.  In  source  mode,  FB  is  the  IN  output  voltage  in  source  mode  (V )
IN_SRC
29  FB  feedback pin. If V IN_SRC  feedback is configured via the register, this pin is not functional.
Float FB or connect it to AGND.
| ABSOLUTE MAXIMUM RATINGS (1)  |     |     | Thermal Resistance (4)  | θ   | θ   |
| ----------------------------- | --- | --- | ----------------------- | --- | --- |
|                               |     |     |                         | JA  | JC  |
ADP, ACGATE to PGND .............. -0.3V to +28V
TQFN-30 (4mmx5mm) ........... 38 ....... 8 .... °C/W
| IAP, IAN, IN to PGND |  .............. -0.3V to +26V  |     |     |     |     |
| -------------------- | ------------------------------ | --- | --- | --- | --- |
 (DC)
| IAP, IAN, IN to PGND  |  ............ -0.3V to +28V  |     |         |     |     |
| --------------------- | ---------------------------- | --- | ------- | --- | --- |
|                       | (20ns)                       |     | Notes:  |     |     |
IAP to IAN .................................... -3.6V to +3.6V  1)  Exceeding these ratings may damage the device.
2)  The maximum allowable power dissipation is a function of the
| SW1, SW2 to PGND  | (DC)  ............... -0.3V to +24V  |     |     |     |     |
| ----------------- | ------------------------------------ | --- | --- | --- | --- |
maximum junction temperature, T (MAX), the junction-to-
| SW1, SW2 to PGND  |  ................ -2V to +28V  |     |     | J   |     |
| ----------------- | ------------------------------ | --- | --- | --- | --- |
(20ns) ambient  thermal  resistance,  θ JA ,  and  the  ambient
SYS, BATT to PGND .................... -0.3V to +24V  temperature, T A . The maximum allowable continuous power
|                                                       |     |     | dissipation at any ambient temperature is calculated by P |                          |     |
| ----------------------------------------------------- | --- | --- | --------------------------------------------------------- | ------------------------ | --- |
| SRP, SRN to PGND ..................... -0.3V to +24V  |     |     |                                                           |                          | D   |
|                                                       |     |     | (MAX) = (T (MAX) - T ) / θ                                | . Exceeding the maximum  |     |
J A JA
SRP to SRN ................................. -3.6V to +3.6V  allowable power dissipation can produce an excessive die
BGATE to PGND .......................... -0.3V to +26V  temperature, and the device may go into thermal shutdown.
Internal thermal shutdown circuitry protects the device from
BST1 to SW1 .......................................... 0 to 5V
permanent damage.
BST2 to SW2 .......................................... 0 to 5V  3)  The  device  is  not  guaranteed  to  function  outside  of  its
operating conditions.
All other pins to AGND .................... -0.3V to +5V
4)  Measured on JESD51-7, 4-layer PCB.
Junction temperature ................................ 150°C
Lead temperature ..................................... 260°C
| Continuous power dissipation (T |  = 25°C) (2) |     |     |     |     |
| ------------------------------- | ------------ | --- | --- | --- | --- |
A
 ................................................................. 3.29W
Storage Temperature….  ......... -65°C to +150°C
ESD Ratings
Human body model (HBM) .......................... 2kV
Charged device model (CDM) ................... 750V
Recommended Operating Conditions (3)
| Supply voltage (V ) ............................ 4V to 22V  |     |     |     |     |     |
| ----------------------------------------------------------- | --- | --- | --- | --- | --- |
IN
Input current (I IN ) ................................... Up to 6A
| System current (I ) ............................. Up to 6A  |     |     |     |     |     |
| ----------------------------------------------------------- | --- | --- | --- | --- | --- |
SYS
| Charge current (I ) .............................. Up to 6A  |     |     |     |     |     |
| ------------------------------------------------------------ | --- | --- | --- | --- | --- |
CC
| Battery voltage (V | ) ................... Up to 18.72V  |     |     |     |     |
| ------------------ | ----------------------------------- | --- | --- | --- | --- |
BATT
| Operating junction temp (T | ) .... -40°C to +125°C  |     |     |     |     |
| -------------------------- | ----------------------- | --- | --- | --- | --- |
J
|                  |     |                     |     |     | 6   |
| ---------------- | --- | ------------------- | --- | --- | --- |
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
ELECTRICAL CHARACTERISTICS
| V  = 5.0V, V |  = 3.7V/cell, T |  = 25°C, unless otherwise noted.  |            |           |             |
| ------------ | --------------- | --------------------------------- | ---------- | --------- | ----------- |
| IN           | BATT            | A                                 |            |           |             |
| Parameter    |                 | Symbol                            | Condition  | Min  Typ  | Max  Units  |
Input Power Characteristics
| Input voltage range  |     | V   |     | 4    | 22  V  |
| -------------------- | --- | --- | --- | ---- | ------ |
IN
ADP under-voltage
|     |     | V        |   V  falling  | 2.4  2.6  | 2.8  V  |
| --- | --- | -------- | ------------- | --------- | ------- |
|     |     | ADP_UVLO | ADP           |           |         |
lockout (UVLO) threshold
| ADP UVLO hysteresis  |     |     | V ADP  rising  |   1  |   V  |
| -------------------- | --- | --- | -------------- | ---- | ---- |
ADP over-voltage lockout
|     |     | V ADP_OVP |   V ADP  rising  | 23.3  23.9  | 24.4  V  |
| --- | --- | --------- | ---------------- | ----------- | -------- |
(OVLO) threshold
| ADP OVLO hysteresis  |     |     | V ADP  falling  |   500  |   mV  |
| -------------------- | --- | --- | --------------- | ------ | ----- |
ADP over-voltage
| protection (OVP)  |     |     | V  falling  |   100  |   ms  |
| ----------------- | --- | --- | ----------- | ------ | ----- |
ADP
recovery deglitch time
Input UVLO recovery
|     |     | t          |   V  rising  |   30  |   ms  |
| --- | --- | ---------- | ------------ | ----- | ----- |
|     |     | INUVLO_DGL | IN           |       |       |
degltich time
|     |     |     | V IN  falling, REG11h, bits[9:8] = 00  | 3.0  3.2  | 3.4  V  |
| --- | --- | --- | -------------------------------------- | --------- | ------- |
Input under-voltage  V IN  falling, REG11h, bits[9:8] = 01  6.15  6.4  6.65  V
V
| protection (UVP)  |     | IN_UVP |                                        |              |           |
| ----------------- | --- | ------ | -------------------------------------- | ------------ | --------- |
|                   |     |        | V IN  falling, REG11h, bits[9:8] = 10  | 11.65  12    | 12.35  V  |
|                   |     |        | V IN  falling, REG11h, bits[9:8] = 11  | 16.35  16.8  | 17.15  V  |
V IN  rising, REG11h, bits[9:8] = 01, 10,
| Input UVP threshold  |     |     |        |   328  |   mV  |
| -------------------- | --- | --- | ------ | ------ | ----- |
|                      |     |     | or 11  |        |       |
hysteresis
|     |     |     | V IN  rising, REG11h, bits[9:8] = 00  |   490  |   mV  |
| --- | --- | --- | ------------------------------------- | ------ | ----- |
Input UVP recovery
|                |     | t         |   V  rising, REG11h, bit[10] = 0   |   30     |   ms    |
| -------------- | --- | --------- | ---------------------------------- | -------- | ------- |
| deglitch time  |     | INUVP_DGL | IN                                 |          |         |
|                |     |           | V  rising, REG11h, bits[7:6] = 00  | 7  7.25  | 7.5  V  |
IN
|     |     |     | V  rising, REG11h, bits[7:6] = 01  | 10.9  11.25  | 11.6  V  |
| --- | --- | --- | ---------------------------------- | ------------ | -------- |
IN
| Input OVP threshold  |     | V IN_OVP |                                    |               |           |
| -------------------- | --- | -------- | ---------------------------------- | ------------- | --------- |
|                      |     |          | V  rising, REG11h, bits[7:6] = 10  | 17.15  17.65  | 18.05  V  |
IN
|     |     |     | V  rising, REG11h, bits[7:6] = 11  | 22  22.45  | 22.9  V  |
| --- | --- | --- | ---------------------------------- | ---------- | -------- |
IN
|                          |     |             | V IN  rising, REG11h, bit[10] = 0  |   1    |   µs  |
| ------------------------ | --- | ----------- | ---------------------------------- | ------ | ----- |
| Input OVP deglitch time  |     | t INOVP_DGL |                                    |        |       |
|                          |     |             | V IN  rising, REG11h, bit[10] = 1  |   15   |   ms  |
| Input OVP hysteresis     |     |             | V  falling                         |   320  |   mV  |
IN
Input OVP recovery
|     |     |     | V  falling  |   30  |   ms  |
| --- | --- | --- | ----------- | ----- | ----- |
IN
deglitch time
DC/DC Converter
V IN  = 5V, buck-boost mode, ACGATE
|     |     |     |     |   550  | 620  µA  |
| --- | --- | --- | --- | ------ | -------- |
and BGATE are disabled
V  = 5V/9V, buck-boost mode,
IN
|                          |     |      | BGATE is disabled, ACGATE is  |   1  | 1.2  mA  |
| ------------------------ | --- | ---- | ----------------------------- | ---- | -------- |
| Input quiescent current  |     | I    |                               |      |          |
|                          |     | IN_Q | enabled                       |      |          |
V  = 5V/9V, buck-boost mode,
IN
|     |     |     | BGATE and ACGATE are enabled,  |   7  | 9.1  mA  |
| --- | --- | --- | ------------------------------ | ---- | -------- |
charging disabled
| VCC LDO output voltage  |     | V   |   V  = 5V, I  = 15mA  |   3.6  |   V   |
| ----------------------- | --- | --- | --------------------- | ------ | ----- |
|                         |     | VCC | IN VCC                |        |       |
| VCC LDO current limit   |     | I   | V  = 5V, V  = 3.3V    |   23   |   mA  |
|                         |     | VCC | IN VCC                |        |       |
  7
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |
| ---------------- | --- | --- | ------------------- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |
| --- | --- | --- | --------------------------------- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
ELECTRICAL CHARACTERISTICS (continued)
| V  = 5.0V, V |  = 3.7V/cell, T |  = 25°C, unless otherwise noted.  |           |             |
| ------------ | --------------- | --------------------------------- | --------- | ----------- |
| IN           | BATT            | A                                 |           |             |
| Parameter    |                 | Symbol  Condition                 | Min  Typ  | Max  Units  |
IN to SW1 N-channel
|     |     | R ON_Q1     |   10  |   mΩ  |
| --- | --- | ----------- | ----- | ----- |
MOSFET (Q1) on resistance
SW1 to PGND N-channel
|                            |     | R     |   8  |   mΩ  |
| -------------------------- | --- | ----- | ---- | ----- |
| MOSFET (Q2) on resistance  |     | ON_Q2 |      |       |
SYS to SW2 N-channel
|                            |     | R     |   8  |   mΩ  |
| -------------------------- | --- | ----- | ---- | ----- |
| MOSFET (Q3) on resistance  |     | ON_Q3 |      |       |
SW2 to PGND N-channel
|     |     | R     |   20  |   mΩ  |
| --- | --- | ----- | ----- | ----- |
ON_Q4
MOSFET (Q4) on resistance
|                      |     | REG0Eh, bits[6:4] = 000  | 450  500  | 550  kHz  |
| -------------------- | --- | ------------------------ | --------- | --------- |
|                      |     | REG0Eh, bits[6:4] = 001  | 540  600  | 660  kHz  |
|                      |     | REG0Eh, bits[6:4] = 010  | 630  700  | 770  kHz  |
|                      |     | REG0Eh, bits[6:4] = 100  | 675  750  | 825  kHz  |
| Operation frequency  |     | f                        |           |           |
SW
|     |     | REG0Eh, bits[6:4] = 011  | 720  800    | 880  kHz   |
| --- | --- | ------------------------ | ----------- | ---------- |
|     |     | REG0Eh, bits[6:4] = 101  | 810  900    | 990  kHz   |
|     |     | REG0Eh, bits[6:4] = 110  | 900  1000   | 1100  kHz  |
|     |     | REG0Eh, bits[6:4] = 111  | 1070  1200  | 1280  kHz  |
1 cell OTP code setting,
|     |     |     | 3.53  3.6  | 3.69  V  |
| --- | --- | --- | ---------- | -------- |
REG07h, bits[6:0] = 001 0010
2 cells OTP code setting,
|     |     |     | 6.2  6.4  | 6.6  V  |
| --- | --- | --- | --------- | ------- |
REG07h, bits[6:0] = 010 0000
Minimum system voltage  2 cells OTP code setting,
|          |     | V                                     | 7  7.2  | 7.4  V  |
| -------- | --- | ------------------------------------- | ------- | ------- |
| setting  |     | SYS_MIN REG07h, bits[6:0] = 010 0100  |         |         |
3 cells OTP code setting,
|     |     |     | 8.73  9  | 9.27  V  |
| --- | --- | --- | -------- | -------- |
REG07h, bits[6:0] = 010 1101
4 cells OTP code setting,
|     |     |     | 11.64  12  | 12.36  V  |
| --- | --- | --- | ---------- | --------- |
REG07h, bits[6:0] = 011 1100
T  = 25°C, 1 cell OTP code
A
setting,
|     |     |     | 45  100  | 180  mV  |
| --- | --- | --- | -------- | -------- |
REG10h, bits[4:0] = 10100,
Battery track regulation  REG10h, bits[10:9] = 00
V
| voltage  |     | TRACK |     |     |
| -------- | --- | ----- | --- | --- |
T A  = 0 to 70°C, 1 cell OTP code
setting,
|     |     |     | 40  100  | 185  mV  |
| --- | --- | --- | -------- | -------- |
REG10h, bits[4:0] = 10100,
REG10h, bits[10:9] = 00
  8
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |
| --- | --- | --------------------------------- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
ELECTRICAL CHARACTERISTICS (continued)
| V  = 5.0V, V |  = 3.7V/cell, T |         |  = 25°C, unless otherwise noted.  |            |     |     |           |             |
| ------------ | --------------- | ------- | --------------------------------- | ---------- | --- | --- | --------- | ----------- |
| IN           | BATT            |         | A                                 |            |     |     |           |             |
| Parameter    |                 | Symbol  |                                   | Condition  |     |     | Min  Typ  | Max  Units  |
T = 25°C, 2 cells OTP code setting,
A
|     |     |     |     | REG10h, bits[4:0] = 10100,   |     |     | 115  200  | 370  mV  |
| --- | --- | --- | --- | ---------------------------- | --- | --- | --------- | -------- |
REG10h, bits[10:9] = 01
T = 0 to 70°C, 2 cells OTP code setting,
A
|     |     |     |     | REG10h, bits[4:0] = 10100,   |     |     | 110  200  | 375  mV  |
| --- | --- | --- | --- | ---------------------------- | --- | --- | --------- | -------- |
REG10h, bits[10:9] = 01
Battery track regulation
V
| voltage  |     |     | TRACK | T = 25°C, 3 cells OTP code setting,  |     |     |     |     |
| -------- | --- | --- | ----- | ------------------------------------ | --- | --- | --- | --- |
A
|     |     |     |     | REG10h, bits[4:0] = 10100,   |     |     |   300  |   mV  |
| --- | --- | --- | --- | ---------------------------- | --- | --- | ------ | ----- |
REG10h, bits[10:9] =10
T = 25°C, 4 cells OTP code setting,
A
|     |     |     |     | REG10h, bits[4:0] = 10100,   |     |     |   430  |   mV  |
| --- | --- | --- | --- | ---------------------------- | --- | --- | ------ | ----- |
REG10h, bits[10:9] = 11
|                    |     |     |          | V SYS  rising, as a percentage of V |     | SYS   |        |      |
| ------------------ | --- | --- | -------- | ----------------------------------- | --- | ----- | ------ | ---- |
| SYS OVP threshold  |     | V   | SYS_OV   |                                     |     |       |   110  |   %  |
regulation, REG11h, bits[14:13] = 11
| SYS OVP hysteresis  |     |     |     | V  falling  |     |     |   5  |   %  |
| ------------------- | --- | --- | --- | ----------- | --- | --- | ---- | ---- |
SYS
|                     |     |     |        | V  falling, as a percentage of V      |     |     |       |      |
| ------------------- | --- | --- | ------ | ------------------------------------- | --- | --- | ----- | ---- |
| SYS UVP threshold   |     | V   |        | SYS                                   |     | SYS |   75  |   %  |
|                     |     |     | SYS_UV | regulation, REG11h, bits[12:11] = 00  |     |     |       |      |
|                     |     |     |        | V  falling, as a percentage of V      |     |     |       |      |
| SYS UVP hysteresis  |     |     |        | SYS                                   |     | SYS |   5   |   %  |
regulation
| SYS UVP deglitch time  |     | t           |  V  |  falling  |     |     |   10  |   ms  |
| ---------------------- | --- | ----------- | --- | --------- | --- | --- | ----- | ----- |
|                        |     | SYSUVP__DGL |     | SYS       |     |     |       |       |
SYS UV recovery
|     |     |     |     | V SYS  rising  |     |     |   375  |   ms  |
| --- | --- | --- | --- | -------------- | --- | --- | ------ | ----- |
deglitch time
Battery Charger
|     |     |     |     | 1-cell OTP code setting   |     |     | 3.4    | 4.68  V  |
| --- | --- | --- | --- | ------------------------- | --- | --- | ------ | -------- |
Battery charge voltage  2-cell OTP code setting  6.8    9.36  V
|                   |     | V        |     |                          |                            |     |         |           |
| ----------------- | --- | -------- | --- | ------------------------ | -------------------------- | --- | ------- | --------- |
| regulation range  |     | BATT_REG |     |                          |                            |     |         |           |
|                   |     |          |     | 3-cell OTP code setting  |                            |     | 10.2    | 14.04  V  |
|                   |     |          |     | 4-cell OTP code setting  |                            |     | 13.6    | 18.72  V  |
|                   |     |          |     | T A  = 25°C, V           | BATT_REG  = 4.35V, 1-cell  |     |         |           |
|                   |     |          |     |                          |                            |     | -0.5    | +0.5  %   |
OTP code setting
|     |     |     |     | T  = 0°C to 70°C, V |  = 4.35V, 1- |     |         |          |
| --- | --- | --- | --- | ------------------- | ------------ | --- | ------- | -------- |
|     |     |     |     | A                   | BATT_REG     |     | -0.7    | +0.7  %  |
cell OTP code setting
|     |     |     |     | T  = 25°C, V |  = 8.4V, 2-cell OTP  |     |         |          |
| --- | --- | --- | --- | ------------ | -------------------- | --- | ------- | -------- |
|     |     |     |     | A            | BATT_REG             |     | -0.5    | +0.5  %  |
code setting
|                         |     |     |     | T  = 0°C to 70°C, V    |  = 8.4V, 2- |     |         |          |
| ----------------------- | --- | --- | --- | ---------------------- | ----------- | --- | ------- | -------- |
|                         |     |     |     | A                      | BATT_REG    |     |         |          |
|                         |     |     |     |                        |             |     | -0.7    | +0.7  %  |
| Battery charge voltage  |     |     |     | cell OTP code setting  |             |     |         |          |

regulation accuracy
|     |     |     |     | T A  = 25°C, V | BATT_REG  = 12.6V, 3-cell  |     |         |          |
| --- | --- | --- | --- | -------------- | -------------------------- | --- | ------- | -------- |
|     |     |     |     |                |                            |     | -0.5    | +0.5  %  |
OTP code setting
|     |     |     |     | T  = 0°C to 70°C, V |  = 12.6V, 3- |     |         |          |
| --- | --- | --- | --- | ------------------- | ------------ | --- | ------- | -------- |
|     |     |     |     | A                   | BATT_REG     |     | -0.7    | +0.7  %  |
cell OTP code setting
|     |     |     |     | T  = 25°C, V |  = 16.8V, 4-cell  |     |         |          |
| --- | --- | --- | --- | ------------ | ----------------- | --- | ------- | -------- |
|     |     |     |     | A            | BATT_REG          |     | -0.5    | +0.5  %  |
OTP code setting
|     |     |     |     | T A  = 0°C to 70°C, V | BATT_REG  = 16.8V, 4- |     |         |          |
| --- | --- | --- | --- | --------------------- | --------------------- | --- | ------- | -------- |
|     |     |     |     |                       |                       |     | -0.7    | +0.7  %  |
cell OTP code setting
  9
| MP2760 Rev. 1.2  |     |     |     |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | --- | --- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
ELECTRICAL CHARACTERISTICS (continued)
| V  = 5.0V, V               |  = 3.7V/cell, T |  = 25°C, unless otherwise noted.  |            |     |     |           |       |        |
| -------------------------- | --------------- | --------------------------------- | ---------- | --- | --- | --------- | ----- | ------ |
| IN                         | BATT            | A                                 |            |     |     |           |       |        |
| Parameter                  |                 | Symbol                            | Condition  |     |     | Min  Typ  | Max   | Units  |
| Fast charge current range  |                 | I                                 |            |     |     | 0         | 6.35  | A      |
CC
|     |     |     | I = 6A, V |  = 7.6V, T |  = 25°C,   |               |        |     |
| --- | --- | --- | --------- | ---------- | ---------- | ------------- | ------ | --- |
|     |     |     | CC        | BATT       | A          | 5.850  6.000  | 6.240  | A   |
REG14h, bits[13:6] = 0111 1000
I CC  = 3A,
|                      |     |     |                                 |     |     | 2.895  3.015  | 3.190  | A   |
| -------------------- | --- | --- | ------------------------------- | --- | --- | ------------- | ------ | --- |
| Fast charge current  |     |     | REG14h, bits[13:6] = 0011 1100  |     |     |               |        |     |
I
| (V  > V |  + V          | )  CC |               |     |     |               |        |     |
| ------- | ------------- | ----- | ------------- | --- | --- | ------------- | ------ | --- |
| BATT    | SYS_MIN TRACK |       | I CC  = 2A,   |     |     |               |        |     |
|         |               |       |               |     |     | 1.940  2.030  | 2.175  | A   |
REG14h, bits[13:6] = 0010 1000
|     |     |     | I  = 500mA, T | = 25°C,  |     |               |        |     |
| --- | --- | --- | ------------- | -------- | --- | ------------- | ------ | --- |
|     |     |     | CC            | A        |     | 0.440  0.550  | 0.660  | A   |
REG14h, bits[13:6] = 0000 1010
Fast charge current
|            |         |     | I CC  = 2A, V | BATT  = 6.2V,   |           |        |      |     |
| ---------- | ------- | --- | ------------- | --------------- | --------- | ------ | ---- | --- |
| accuracy   |         |     |               |                 |           | -10    | +10  | %   |
|            |         |     | V SYS_MIN     | = 6.4V, V TRACK |  = 100mV  |        |      |     |
| (V  < V    | )       |     |               |                 |           |        |      |     |
| BATT       | SYS_MIN |     |               |                 |           |        |      |     |
Pre-charge to fast charge  REG0Bh, bit[12] = 1  2.9  3  3.1  V/cell
V
BATT_PRE
| threshold  |     |     | REG0Bh, bit[12] = 0  |     |     | 2.45  2.55  | 2.6  | V/cell  |
| ---------- | --- | --- | -------------------- | --- | --- | ----------- | ---- | ------- |
Pre-charge to fast charge
|     |     |     |     |     |     |   30  |     | ms  |
| --- | --- | --- | --- | --- | --- | ----- | --- | --- |
deglitch time
|     |     |     | 1 cell   |     |     |   85   |     | mV  |
| --- | --- | --- | -------- | --- | --- | ------ | --- | --- |
|     |     |     | 2 cells  |     |     |   160  |     | mV  |
Pre-charge to fast charge

| hysteresis                |     |     | 3 cells  |     |     |   240  |      | mV  |
| ------------------------- | --- | --- | -------- | --- | --- | ------ | ---- | --- |
|                           |     |     | 4 cells  |     |     |   315  |      | mV  |
| Pre-charge current range  |     | I   |          |     |     | 0      | 1.5  | A   |
PRE
|     |     |     | 2 cells, V |  = 5V, I |  = 300mA,  |        |      |     |
| --- | --- | --- | ---------- | -------- | ---------- | ------ | ---- | --- |
|     |     |     |            | BATT     | PRE        | -20    | +20  | %   |
REG0Fh, bits[7:4] = 0011
Pre-charge current

| accuracy  |     |     | 2 cells, V |  = 5V, I |  = 500mA,   |        |      |     |
| --------- | --- | --- | ---------- | -------- | ----------- | ------ | ---- | --- |
|           |     |     |            | BATT     | PRE         |        |      |     |
|           |     |     |            |          |             | -15    | +15  | %   |
REG0Fh, bits[7:4] = 0101
Trickle charge to pre-
|     |     | V BATT_TC |   V BATT |  rising  |     |   2  |     | V/cell  |
| --- | --- | --------- | -------- | -------- | --- | ---- | --- | ------- |
charge threshold
Trickle charge to pre-
|                    |     |     | V    |  falling  |     |   200  |     | mV/cell  |
| ------------------ | --- | --- | ---- | --------- | --- | ------ | --- | -------- |
| charge hysteresis  |     |     | BATT |           |     |        |     |          |
Trickle charge current
|     |     | I   |     |     |     | 0    | 750  | mA  |
| --- | --- | --- | --- | --- | --- | ---- | ---- | --- |
TC
range
|                         |     |     | 2 cells, V | BATT  = 3V, I | TC  = 100mA,  |          |      |     |
| ----------------------- | --- | --- | ---------- | ------------- | ------------- | -------- | ---- | --- |
| Trickle charge current  |     |     |            |               |               | 65  100  | 150  | mA  |
REG0Fh, bits[11:8] = 0010
| Auto-recharge battery  |     |     | Lower than battery charge voltage,  |     |     |        |     |          |
| ---------------------- | --- | --- | ----------------------------------- | --- | --- | ------ | --- | -------- |
|                        |     |     |                                     |     |     |   120  |     | mV/cell  |
| voltage threshold      |     |     | REG10h, bit[11] = 0                 |     |     |        |     |          |
Battery auto-recharge
|                |     | t        |     |     |     |   240  |     | ms  |
| -------------- | --- | -------- | --- | --- | --- | ------ | --- | --- |
| deglitch time  |     | RECH_DGL |     |     |     |        |     |     |
Battery OVP threshold  V   V  rising  170  230  285  mV/cell
|                         |     | BATT_OVP | BATT |           |     |        |     |          |
| ----------------------- | --- | -------- | ---- | --------- | --- | ------ | --- | -------- |
| Battery OVP hysteresis  |     |          | V    |  falling  |     |   113  |     | mV/cell  |
BATT
| Battery OVP deglitch time  |     |     |     |                     |     |   30  |     | ms  |
| -------------------------- | --- | --- | --- | ------------------- | --- | ----- | --- | --- |
|                            |     |     |     |                     |     |       |     | 10  |
| MP2760 Rev. 1.2            |     |     |     | MonolithicPower.com |     |       |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
ELECTRICAL CHARACTERISTICS (continued)
| V  = 5.0V, V |  = 3.7V/cell, T |  = 25°C, unless otherwise noted.  |            |           |      |        |
| ------------ | --------------- | --------------------------------- | ---------- | --------- | ---- | ------ |
| IN           | BATT            | A                                 |            |           |      |        |
| Parameter    |                 | Symbol                            | Condition  | Min  Typ  | Max  | Units  |
Total charge and pre-
|     |     |     |     | 1.8  2  | 2.2  | hr  |
| --- | --- | --- | --- | ------- | ---- | --- |
charge timer
Total charge timer    REG12h, bits[12:11] = 11  18  20  22  hr
I TERM  = 100mA, 2 cells,
|     |     |     | V  = 8.4V,   |   100  |     | mA  |
| --- | --- | --- | ------------ | ------ | --- | --- |
BATT
REG0Fh, bits[3:0] = 0010
I  = 200mA, 2 cells,
TERM
| Termination current  |     |     | V  = 8.4V,   |   220  |     | mA  |
| -------------------- | --- | --- | ------------ | ------ | --- | --- |
BATT
REG0Fh, bits[3:0] = 0100
I TERM  = 400mA, 2 cells,
|     |     |     | V  = 8.4V,   |   420  |     | mA  |
| --- | --- | --- | ------------ | ------ | --- | --- |
BATT
REG0Fh, bits[3:0] = 1000
Charge Termination
|     |     | t   |     |   1  |     | s   |
| --- | --- | --- | --- | ---- | --- | --- |
TERM_DGL
Deglitch Time
Pin Leakage Current
SRP, SRN leakage current  I LKG_SRP_SRN     -0.5    +0.5  µA
IAP, IAN leakage current  I LKG_IAP_IAN     -0.5    +0.5  µA
Input Current and Input Voltage Limit
| Input current limit range  |     | I   |     | 0    | 5.8  | A   |
| -------------------------- | --- | --- | --- | ---- | ---- | --- |
IN_LIM
REG08h, bits[6:0] = 000 1010,
|     |     |     |     | 0.368  0.430  | 0.50  | A   |
| --- | --- | --- | --- | ------------- | ----- | --- |
I IN_LIM  = 0.5A, T A  = 25°C
REG08h, bits[6:0] = 001 0010,
|     |     |     |     | 0.768  0.820  | 0.90  | A   |
| --- | --- | --- | --- | ------------- | ----- | --- |
I  = 0.9A
IN_LIM
REG08h, bits[6:0] = 001 1110,
| Input current limit  |     | I      |            | 1.322  1.410  | 1.50  | A   |
| -------------------- | --- | ------ | ---------- | ------------- | ----- | --- |
|                      |     | IN_LIM | I  = 1.5A  |               |       |     |
IN_LIM
REG08h, bits[6:0] = 011 1100,
|     |     |     |     | 2.762  2.873  | 2.98  | A   |
| --- | --- | --- | --- | ------------- | ----- | --- |
 = 25°C
I IN_LIM  = 3.0A, T A
REG08h, bits[6:0] = 110 0100,
|     |     |     |     | 4.688  4.836  | 4.98  | A   |
| --- | --- | --- | --- | ------------- | ----- | --- |
I  = 5.0A, T  = 25°C
IN_LIM A
REG06h, bits[7:0] = 0011 1001,
|     |     |     |     | 4.44  4.58  | 4.72  | V   |
| --- | --- | --- | --- | ----------- | ----- | --- |
V  = 4.56V
IN_MIN
REG06h, bits[7:0] =1000 0010,
|     |     |     |     | 10.19  10.40  | 10.61  | V   |
| --- | --- | --- | --- | ------------- | ------ | --- |
V  = 10.4V
| Input minimum voltage  |     |     | IN_MIN |     |     |     |
| ---------------------- | --- | --- | ------ | --- | --- | --- |
V
| regulation  |     | IN_MIN | REG06h, bits[7:0] =1010 1010,   |               |        |     |
| ----------- | --- | ------ | ------------------------------- | ------------- | ------ | --- |
|             |     |        |                                 | 13.33  13.60  | 13.87  | V   |
V IN_MIN  = 13.6V
REG06h, bits[7:0] =1110 0111,
|     |     |     |     | 18.11  18.48  | 18.85  | V   |
| --- | --- | --- | --- | ------------- | ------ | --- |
V  = 18.48V
IN_MIN
Thermal Regulation and Protection
Thermal shutdown rising
|                |     | T      | T  rising  |   150  |     | °C  |
| -------------- | --- | ------ | ---------- | ------ | --- | --- |
| threshold (5)  |     | J_SHDN | J          |        |     |     |
Thermal shutdown
|     |     |     |     |   20  |     | °C  |
| --- | --- | --- | --- | ----- | --- | --- |
hysteresis (5)
Thermal regulation
|     |     | T J_REG   | REG0Fh, bits[14:12] = 111  |   120  |     | °C  |
| --- | --- | --------- | -------------------------- | ------ | --- | --- |
threshold
  11
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
ELECTRICAL CHARACTERISTICS (continued)
| V  = 5.0V, V |  = 3.7V/cell, T |  = 25°C, unless otherwise noted.  |            |     |     |      |      |      |        |
| ------------ | --------------- | --------------------------------- | ---------- | --- | --- | ---- | ---- | ---- | ------ |
| IN           | BATT            | A                                 |            |     |     |      |      |      |        |
| Parameter    |                 | Symbol                            | Condition  |     |     | Min  | Typ  | Max  | Units  |
Battery Temperature Monitoring
NTC floating threshold  V   V  rising as a percentage of V     95    %
|     |     | NTC_FLT | NTC |     | VNTC |     |     |     |     |
| --- | --- | ------- | --- | --- | ---- | --- | --- | --- | --- |
NTC floating threshold
|     |     |     | V NTC  falling as a percentage of V |     | VNTC |     | 3   |     | %   |
| --- | --- | --- | ----------------------------------- | --- | ---- | --- | --- | --- | --- |
hysteresis
|                          |     |      | V NTC  rising as a percentage of V |     | VNTC | ,     |       |       |     |
| ------------------------ | --- | ---- | ---------------------------------- | --- | ---- | ----- | ----- | ----- | --- |
| NTC cold temp threshold  |     | V    |                                    |     |      | 73.5  | 74.5  | 75.5  | %   |
|                          |     | COLD | REG0Dh, bits[1:0] = 01             |     |      |       |       |       |     |
NTC cold temp threshold
|                          |     |     | V  falling as a percentage of V |     |       |       | 1.2   |       | %   |
| ------------------------ | --- | --- | ------------------------------- | --- | ----- | ----- | ----- | ----- | --- |
| hysteresis               |     |     | NTC                             |     | VNTC  |       |       |       |     |
|                          |     |     | V  rising as a percentage of V  |     |       | ,     |       |       |     |
| NTC cool temp threshold  |     | V   |   NTC                           |     | VNTC  | 64.2  | 65.2  | 66.2  | %   |
COOL
REG0Dh, bits[3:2] =10
NTC cool temp threshold
|     |     |     | V NTC  falling as a percentage of V |     | VNTC |     | 1.2  |     | %   |
| --- | --- | --- | ----------------------------------- | --- | ---- | --- | ---- | --- | --- |
hysteresis
| NTC warm temp  |     |      | V  falling as a percentage of  |     |     |       |       |       |     |
| -------------- | --- | ---- | ------------------------------ | --- | --- | ----- | ----- | ----- | --- |
|                |     | V    |   NTC                          |     |     | 32.2  | 33.2  | 34.2  | %   |
| threshold      |     | WARM | V , REG0Dh, bits[5:4] = 01     |     |     |       |       |       |     |
VNTC
NTC warm temp
|                          |     |         | V  rising as a percentage of V  |     |      |       | 1.2   |       | %   |
| ------------------------ | --- | ------- | ------------------------------- | --- | ---- | ----- | ----- | ----- | --- |
| threshold hysteresis     |     |         | NTC                             |     | VNTC |       |       |       |     |
|                          |     |         | V  falling as a percentage of V |     |      | ,     |       |       |     |
|                          |     |         | NTC                             |     | NTC  |       |       |       |     |
| NTC hot temp threshold   |     | V HOT   |                                 |     |      | 22.6  | 23.6  | 24.6  | %   |
REG0Dh, bits[7:6] = 10
NTC hot temp threshold
|     |     |     | V NTC  rising as a percentage of V |     | NTC |     | 1.2  |     | %   |
| --- | --- | --- | ---------------------------------- | --- | --- | --- | ---- | --- | --- |
hysteresis
REG0Dh, bits[12:10] = 011,
| TS Hot  |     | V   |             |     |     | 12.5  | 13.5  | 14.5  | %   |
| ------- | --- | --- | ----------- | --- | --- | ----- | ----- | ----- | --- |
|         |     | TS  | T  = 100°C  |     |     |       |       |       |     |
A
| VNTC voltage  |     | V    |   T  = 0 to 70°C  |     |     | 1.26  | 1.28  | 1.30  | V   |
| ------------- | --- | ---- | ----------------- | --- | --- | ----- | ----- | ----- | --- |
|               |     | VNTC | A                 |     |     |       |       |       |     |
Source Mode
|     |     |     | I  = 0A, V |  = 7.6V   |     |       |     |       |     |
| --- | --- | --- | ---------- | --------- | --- | ----- | --- | ----- | --- |
|     |     |     | IN_SRC     | BATT      |     | 4.85  | 5   | 5.15  | V   |
REG09h, bits[9:0] = 00 1111 1010
|     |     |     | I  = 0A, V |  = 7.6V   |     |       |     |       |     |
| --- | --- | --- | ---------- | --------- | --- | ----- | --- | ----- | --- |
|     |     |     | IN_SRC     | BATT      |     |       |     |       |     |
|     |     |     |            |           |     | 8.82  | 9   | 9.18  | V   |
REG09h, bits[9:0] = 01 1100 0010
| IN output voltage in  |     |        | I IN_SRC  = 0A, V                 | BATT  = 7.6V,  |     |        |     |        |     |
| --------------------- | --- | ------ | --------------------------------- | -------------- | --- | ------ | --- | ------ | --- |
|                       |     | V      |                                   |                |     | 11.76  | 12  | 12.24  | V   |
| source mode           |     | IN_SRC | REG09h, bits[9:0] = 10 0101 1000  |                |     |        |     |        |     |
|                       |     |        | I  = 0A, V                        |  = 7.6V,       |     |        |     |        |     |
|                       |     |        | IN_SRC                            | BATT           |     | 14.7   | 15  | 15.3   | V   |
REG09h, bits[9:0] = 10 1110 1110
|     |     |     | I  = 0A, V |  = 7.6V,  |     |       |     |       |     |
| --- | --- | --- | ---------- | --------- | --- | ----- | --- | ----- | --- |
|     |     |     | IN_SRC     | BATT      |     | 19.7  | 20  | 20.3  | V   |
REG09h, bits[9:0] = 11 1110 1000
FB reference voltage for  REG09h, bits[9:0] = 11 1110 1000  1.194  1.206  1.218  V
V
| external setting      |     | FB        |                                       |                  |     |        |        |        |     |
| --------------------- | --- | --------- | ------------------------------------- | ---------------- | --- | ------ | ------ | ------ | --- |
|                       |     |           | REG09h, bits[9:0] = 00 1111 1010      |                  |     | 0.306  | 0.313  | 0.320  | V   |
|                       |     |           | V BATT  = 7.4V, V                     | IN_SRC  rising,  |     |        |        |        |     |
| Output OVP in source  |     |           | percentage of output voltage setting  |                  |     |        |        |        |     |
|                       |     | V         |                                       |                  |     |        | 110    |        | %   |
| mode                  |     | IN_SRC_OV | in source mode,                       |                  |     |        |        |        |     |
REG11h, bits[14:13] = 11
Output OVP hysteresis in
|     |     |     | V IN_SRC  falling  |     |     |     | 5   |     | %   |
| --- | --- | --- | ------------------ | --- | --- | --- | --- | --- | --- |
source mode
Output UVP in source
|                  |     | V         |   REG11h, bits[12:11] = 00  |     |     |     | 75  |     | %   |
| ---------------- | --- | --------- | --------------------------- | --- | --- | --- | --- | --- | --- |
| mode             |     | IN_SRC_UV |                             |     |     |     |     |     |     |
|                  |     |           |                             |     |     |     |     |     | 12  |
| MP2760 Rev. 1.2  |     |           | MonolithicPower.com         |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
ELECTRICAL CHARACTERISTICS (continued)
| V  = 5.0V, V |  = 3.7V/cell, T |  = 25°C, unless otherwise noted.  |            |     |      |      |             |
| ------------ | --------------- | --------------------------------- | ---------- | --- | ---- | ---- | ----------- |
| IN           | BATT            | A                                 |            |     |      |      |             |
| Parameter    |                 | Symbol                            | Condition  |     | Min  | Typ  | Max  Units  |
Output UVP hysteresis in
|     |     |     |     |     |     | 5   |   %  |
| --- | --- | --- | --- | --- | --- | --- | ---- |
source mode
Output UV deglitch time
|     |     | t IN_SRC_UV_DGL |   V IN_SRC |  falling  |     | 10  |   ms  |
| --- | --- | --------------- | ---------- | --------- | --- | --- | ----- |
in source mode
Output UV recovery
| deglitch time in source  |     |     | V   |  rising  |     | 30  |   ms  |
| ------------------------ | --- | --- | --- | -------- | --- | --- | ----- |
IN_SRC
mode
REG0Ah, bits[6:0] = 001 1110,
|     |     |     |     |     | 900  |     |   mA  |
| --- | --- | --- | --- | --- | ---- | --- | ----- |
V BATT  = 7.4V
IN output current
REG0Ah, bits[6:0] = 010 1100,
| regulation in source  |     | I      |      |          | 1500  |     |   mA  |
| --------------------- | --- | ------ | ---- | -------- | ----- | --- | ----- |
|                       |     | IN_SRC | V    |  = 7.4V  |       |     |       |
| mode                  |     |        | BATT |          |       |     |       |
REG0Ah, bits[6:0] = 100 1100,
|     |     |     |     |     | 3000  |     |   mA  |
| --- | --- | --- | --- | --- | ----- | --- | ----- |
V  = 7.4V
BATT
Battery UVLO threshold  V   V  falling  2.5  2.6  2.7  V/cell
|                          |     | BATT_UVLO | BATT |          |     |      |            |
| ------------------------ | --- | --------- | ---- | -------- | --- | ---- | ---------- |
| Battery UVLO hysteresis  |     |           | V    |  rising  |     | 280  |   mV/cell  |
BATT
| Battery low-voltage  |     |     | V   |  falling,   |      |      |              |
| -------------------- | --- | --- | --- | ----------- | ---- | ---- | ------------ |
|                      |     | V   |   B | A TT        | 3.1  | 3.2  | 3.3  V/cell  |
BATT_LOW
| threshold  |     |     | R E | G 0Bh, bits[10:9] = 10  |     |     |     |
| ---------- | --- | --- | --- | ----------------------- | --- | --- | --- |
Battery low-voltage
|     |     |     | V BATT |  rising  |     | 200  |   mV/cell  |
| --- | --- | --- | ------ | -------- | --- | ---- | ---------- |
hysteresis
Battery low-voltage
|                |     |     | V    |  falling                   |     | 30  |   ms  |
| -------------- | --- | --- | ---- | -------------------------- | --- | --- | ----- |
| deglitch time  |     |     | BATT |                            |     |     |       |
|                |     |     | V    |  = 0V, V  = 4.35V, source  |     |     |       |
|                |     |     | IN   | BATT                       |     |     |       |
mode disabled, BGATE
|     |     |     |     |     | 24  | 28.3  | 33.8  μA  |
| --- | --- | --- | --- | --- | --- | ----- | --------- |
disabled, ACGATE disabled,
T  = 25°C
A
|                           |     |              | V                        |  = 0V, V  = 4.35V, source  |     |       |           |
| ------------------------- | --- | ------------ | ------------------------ | -------------------------- | --- | ----- | --------- |
|                           |     |              | IN                       | BATT                       |     |       |           |
| Battery standby current   |     | I            |    mode disabled, BGATE  |                            |     |       |           |
|                           |     | BATT_STANDBY |                          |                            | 23  | 28.3  | 36.8  μA  |
disabled, ACGATE disabled,
T  = 0°C to 70°C
A
|     |     |     | V IN                  |  = 0V, V BATT  = 8.4V, source  |     |     |           |
| --- | --- | --- | --------------------- | ------------------------------ | --- | --- | --------- |
|     |     |     | mode disabled, BGATE  |                                | 28  | 33  | 39.3  μA  |
disabled, ACGATE disabled
  13
| MP2760 Rev. 1.2  |     |     |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | --- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
ELECTRICAL CHARACTERISTICS (continued)
| V  = 5.0V, V |  = 3.7V/cell, T |         |  = 25°C, unless otherwise noted.            |                |         |         |       |      |      |      |        |
| ------------ | --------------- | ------- | ------------------------------------------- | -------------- | ------- | ------- | ----- | ---- | ---- | ---- | ------ |
| IN           | BATT            |         | A                                           |                |         |         |       |      |      |      |        |
| Parameter    |                 | Symbol  | Condition                                   |                |         |         |       | Min  | Typ  | Max  | Units  |
|              |                 |         | V                                           | =  0V,  V   =  | 4.35V,  | source  | mode  |      |      |      |        |
|              |                 |         | IN                                          | BATT           |         |         |       |      |      |      |        |
|              |                 |         | disabled, BGATE is enabled, ADC off, clock  |                |         |         |       |      | 600  | 690  | μA     |
off, ACGATE disabled
|     |     |     | V  = 0V, V |  = 8.4V, source mode disabled,  |      |              |       |     |     |       |     |
| --- | --- | --- | ---------- | ------------------------------- | ---- | ------------ | ----- | --- | --- | ----- | --- |
|     |     |     | IN         | BATT                            |      |              |       |     |     |       |     |
|     |     |     | BGATE      | is  enabled,                    | ADC  | off,  clock  | off,  |     | 70  | 81.8  | μA  |
ACGATE disabled
|                    |     |     | V                                          | =  0V,  V   =  | 4.35V,  | source  | mode   |     |     |      |     |
| ------------------ | --- | --- | ------------------------------------------ | -------------- | ------- | ------- | ------ | --- | --- | ---- | --- |
|                    |     |     | IN                                         | BATT           |         |         |        |     |     |      |     |
|                    |     |     | disabled, BGATE is enabled, ADC on, clock  |                |         |         |        |     |     | 1.5  | mA  |
| Battery quiescent  |     |     | on, ACGATE disabled                        |                |         |         |        |     |     |      |     |
I BATT_Q
| current  |     |     | V  = 0V, V |  = 8.4V, source mode disabled,  |      |              |      |     |     |        |     |
| -------- | --- | --- | ---------- | ------------------------------- | ---- | ------------ | ---- | --- | --- | ------ | --- |
|          |     |     | IN         | BATT                            |      |              |      |     |     |        |     |
|          |     |     | BGATE      | is  enabled,                    | ADC  | off,  clock  | on,  |     |     | 0.655  | mA  |
ACGATE disabled
V BATT  = 4.35V, source mode disabled, BGATE
|     |     |     | is  enabled,  | ADC  on,  | clock  | on,  ACGATE  |     |     |     | 5   | mA  |
| --- | --- | --- | ------------- | --------- | ------ | ------------ | --- | --- | --- | --- | --- |
disabled, IN floating
|     |     |     | V  = 0V, V |  = 8.4V, source mode disabled,  |      |             |      |     |     |     |     |
| --- | --- | --- | ---------- | ------------------------------- | ---- | ----------- | ---- | --- | --- | --- | --- |
|     |     |     | IN         | BATT                            |      |             |      |     |     |     |     |
|     |     |     | BGATE      | is  enabled,                    | ADC  | on,  clock  | on,  |     |     | 5   | mA  |
ACGATE disabled, IN floating
BGATE and ACGATE Driver
|     |     |     | 1 cell, V | BATT  = 4.35V, above V |     | SYS  when  |     |     |     |     |     |
| --- | --- | --- | --------- | ---------------------- | --- | ---------- | --- | --- | --- | --- | --- |
|     |     |     |           |                        |     |            |     | 4   |     |     | V   |
enabled
| BGATE  |     | V     |   2 cells, V |  = 8.4V, above V |     |  when  |     |     |     |     |     |
| ------ | --- | ----- | ------------ | ---------------- | --- | ------ | --- | --- | --- | --- | --- |
|        |     | BGATE |              | BATT             |     | SYS    |     | 6   |     |     | V   |
enabled
|     |     |     | Above V |  when disabled  |     |     |     | 0   |     |     | V   |
| --- | --- | --- | ------- | --------------- | --- | --- | --- | --- | --- | --- | --- |
SYS
|     |     |     | Above V |  when enabled  |     |     |     |     | 6   |     | V   |
| --- | --- | --- | ------- | -------------- | --- | --- | --- | --- | --- | --- | --- |
ADP
| ACGATE  |     | V ACGATE |         |                 |     |     |     |     |     |     |     |
| ------- | --- | -------- | ------- | --------------- | --- | --- | --- | --- | --- | --- | --- |
|         |     |          | Above V |  when disabled  |     |     |     |     | 0   |     | V   |
ADP
Open-Drain Pin Characteristics (INT, ACOK)
Logic low voltage
|     |     | V   | I = 10mA  |     |     |     |     |     |     | 0.4  | V   |
| --- | --- | --- | --------- | --- | --- | --- | --- | --- | --- | ---- | --- |
|     |     | L   | SINK      |     |     |     |     |     |     |      |     |
threshold
Analog-to-Digital Converter (ADC)
| Sample rate      |     |     |     |                     |     |     |     |     | 50    |     | kHz   |
| ---------------- | --- | --- | --- | ------------------- | --- | --- | --- | --- | ----- | --- | ----- |
| ADC reference    |     |     |     |                     |     |     |     |     | 1.28  |     | V     |
| ADC resolution   |     |     |     |                     |     |     |     |     | 10    |     | bits  |
|                  |     |     |     |                     |     |     |     |     |       |     | 14    |
| MP2760 Rev. 1.2  |     |     |     | MonolithicPower.com |     |     |     |     |       |     |       |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
ELECTRICAL CHARACTERISTICS (continued)
| V  = 5.0V, V |  = 3.7V/cell, T |  = 25°C, unless otherwise noted.  |           |             |
| ------------ | --------------- | --------------------------------- | --------- | ----------- |
| IN           | BATT            | A                                 |           |             |
| Parameter    |                 | Symbol  Condition                 | Min  Typ  | Max  Units  |
SMBus  Interface  (SMBus  Should  Support  I2C  Specifications.  I2C/SMBus  Lines  are  Compatible  with
1.8V/3.3V/5V Logic)
Input high threshold level  V IH   V PULL_UP  = 1.8V, SDA and SCL  1.3      V
Input low threshold level  V IL   V PULL_UP  = 1.8V, SDA and SCL      0.4  V
Output low threshold level  V OL   I SINK  = 1mA      0.4  V
| Pin leakage current  |     | I LEAK     | -0.2    | +0.2  µA  |
| -------------------- | --- | ---------- | ------- | --------- |
SMBus Timing Characteristics (5)
| SMBus clock frequency  |     | f SCL     | 10    | 400  kHz  |
| ---------------------- | --- | --------- | ----- | --------- |
Between a stop and start
| Bus free time  |     |     | 1.3    |   µs   |
| -------------- | --- | --- | ------ | ------ |
condition
Start condition hold time (after
| which the first clock is  |     |     | 0.6    |   µs  |
| ------------------------- | --- | --- | ------ | ----- |
generated)
| Start condition set-up time  |     |     | 0.6    |   µs     |
| ---------------------------- | --- | --- | ------ | -------- |
| Stop condition set-up time   |     |     | 0.6    |   µs     |
| Data hold time               |     |     | 0      |   ns     |
| Data set-up time             |     |     | 100    |   ns     |
| Clock low timeout            |     |     | 25     | 35  ms   |
| Clock low period             |     |     | 1.3    |   µs     |
| Clock high period            |     |     | 0.6    | 50  µs   |
| Clock/data falling time      |     |     |        | 300  ns  |
| Clock/data rising time       |     |     |        | 300  ns  |
Notes:
5)  Guaranteed by design.
  15
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
  © 2023 MPS. All Rights Reserved.

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL CHARACTERISTICS
ECV1 f f i c i e n c y   v s .   C h a r g e   C u r r e n t  i n   Efficiency vs. Charge Current in
|     | h a r | g e  M o d | e   |     |     |     | Charge Mode  |     |     |     |     |
| --- | ----- | ---------- | --- | --- | --- | --- | ------------ | --- | --- | --- | --- |
=  4 V , V =  5 V /9 V , fS =  6 0 0 k H z ,  V = 8V, V = 5V/9V/12V/15V/20V,
|                | B A T T   | IN       |     | W   |     |                | BATT                       | IN  |     |        |     |
| -------------- | --------- | -------- | --- | --- | --- | -------------- | -------------------------- | --- | --- | ------ | --- |
|                | -c e ll b | a tte ry |     |     |     |                | f = 600kHz, 2-cell battery |     |     |        |     |
| 1              | 0 0 %     |          |     |     |     | 100%           | SW                         |     |     |        |     |
| )%( YCNEICIFFE |           |          |     |     |     | )%( YCNEICIFFE |                            |     |     |        |     |
|                | 9 5 %     |          |     |     |     | 95%            |                            |     |     |        |     |
|                | 9 0 %     |          |     |     |     | 90%            |                            |     |     | VIN=5V |     |
VIN=9V
VIN=12V
|     | 8 5 % |     |     |            |     | 85% |     |     |     |     |     |
| --- | ----- | --- | --- | ---------- | --- | --- | --- | --- | --- | --- | --- |
|     |       |     |     | V IN = 5 V |     |     |     |     |     |     |     |
VIN=15V
|     |     |     |     | V IN = 9 V |     |     |     |     |     |     |     |
| --- | --- | --- | --- | ---------- | --- | --- | --- | --- | --- | --- | --- |
VIN=20V
|     | 8 0 % |         |        |                   |     | 80% |     |             |     |     |     |
| --- | ----- | ------- | ------ | ----------------- | --- | --- | --- | ----------- | --- | --- | --- |
|     | 0     | 1       | 2      | 3 4               | 5   |     | 0 1 | 2           | 3   | 4 5 |     |
|     |       | C H A R | G E  C | U R R E N T  (A ) |     |     |     | CURRENT (A) |     |     |     |
ECVV f f i c i e n c y   v s .   C h a r g e   C u r r e n t  i n   Efficiency vs. Charge Current in
|     | h a r | g e  M o d e |     |     |     |     | Charge Mode |     |     |     |     |
| --- | ----- | ------------ | --- | --- | --- | --- | ----------- | --- | --- | --- | --- |
=  1 2 V , f =  6 0 0 k H z , 3 -c e ll b a tte r y ,  V = 16V, f = 600kHz, 4-cell battery,
|     | B A T T    | S W           |             |     |     |      | BATT                  | SW  |     |     |     |
| --- | ---------- | ------------- | ----------- | --- | --- | ---- | --------------------- | --- | --- | --- | --- |
|     | =  5       | V /9 V /1 2 V | /1 5 V /2 0 | V   |     |      | V = 5V/9V/12V/15V/20V |     |     |     |     |
| 1   | 0 0 % IN   |               |             |     |     | 100% | IN                    |     |     |     |     |
)%( YCNEICIFFE
|     | 9 5 % |     |     |     |     | )%( YCNEICIFFE 95% |     |     |     |     |     |
| --- | ----- | --- | --- | --- | --- | ------------------ | --- | --- | --- | --- | --- |
VIN=5V
|     | 9 0 % |     |     | VVVVV IN = 59112 VV2 |     | 90% |     |     |     |        |     |
| --- | ----- | --- | --- | -------------------- | --- | --- | --- | --- | --- | ------ | --- |
|     |       |     |     | IN =                 |     |     |     |     |     | VIN=9V |     |
VIN=12V
|     | 8 5 % |     |     | IN = V |     |     |     |     |     |     |     |
| --- | ----- | --- | --- | ------ | --- | --- | --- | --- | --- | --- | --- |
85%
|     |       |     |         | IN = 5 V |     |     |     |             |     | VIN=15V |     |
| --- | ----- | --- | ------- | -------- | --- | --- | --- | ----------- | --- | ------- | --- |
|     |       |     |         | IN = 0 V |     |     |     |             |     | VIN=20V |     |
|     | 8 0 % |     |         |          |     | 80% |     |             |     |         |     |
|     | 0     | 1   | 2       | 3 4      | 5   |     | 0 1 | 2           | 3   | 4 5     |     |
|     |       | C U | R R E N | T  ( A ) |     |     |     | CURRENT (A) |     |         |     |

Efficiency vs. Source Current in  Efficiency vs. Source Current in
|      | Source Mode                |         |           |     |     |      | Source Mode           |                            |     |     |     |
| ---- | -------------------------- | ------- | --------- | --- | --- | ---- | --------------------- | -------------------------- | --- | --- | --- |
|      | V = 4.2V, V                |         | = 5V/9V,  |     |     |      | V = 8.4V, f           | = 600kHz, 2-cell battery,  |     |     |     |
|      | BATT                       | IN_SRC  |           |     |     |      | BATT                  | SW                         |     |     |     |
|      | f = 600kHz, 1-cell battery |         |           |     |     |      | V = 5V/9V/12V/15V/20V |                            |     |     |     |
| 100% | SW                         |         |           |     |     | 100% | IN_SRC                |                            |     |     |     |
)%(  YCNEICIFFE
| )%  | 95% |     |     |     |     | 95% |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
 Y (
C
N
|     | 90% |     |     |     |     | 90% |     |     | VIN_SRC=5V |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | ---------- | --- | --- |
E
| IC  |     |     |     |     |     |     |     |     | VIN_SRC=9V |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | ---------- | --- | --- |
IF
| F   |     |     |     |            |     |     |     |     | VIN_SRC=12V |     |     |
| --- | --- | --- | --- | ---------- | --- | --- | --- | --- | ----------- | --- | --- |
| E   | 85% |     |     | VIN_SRC=5V |     | 85% |     |     |             |     |     |
VIN_SRC=15V
|     |     |             |     | VIN_SRC=9V |     |     |       |             | VIN_SRC=20V |       |     |
| --- | --- | ----------- | --- | ---------- | --- | --- | ----- | ----------- | ----------- | ----- | --- |
|     | 80% |             |     |            |     | 80% |       |             |             |       |     |
|     |     |             |     |            |     |     | 0.5 1 | 1.5         | 2           | 2.5 3 |     |
|     | 0.5 | 1 1.5       |     | 2 2.5      | 3   |     |       |             |             |       |     |
|     |     | CURRENT (A) |     |            |     |     |       | CURRENT (A) |             |       |     |

|                  |     |     |     |     |                     |     |     |     |     |     | 16  |
| ---------------- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     |     | MonolithicPower.com |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL CHARACTERISTICS (continued)
ES f f i c i e n c y   v s .   S o u r c e   C u r r e n t  i n   ESVV f f i c i e n c y   v s .   S o u r c e   C u r r e n t  i n
|     | o u r c e |  M o d e |     |     |     | o u r c e |  M o d e |     |     |
| --- | --------- | -------- | --- | --- | --- | --------- | -------- | --- | --- |
VV =  1 2 .6 V , f =V  6/1 05 0 k H z , 3 -c e ll b a tte ry ,  =  1 6 .8 V , f =V  6/1 05 0 k H z , 4 - c e ll b a tte ry ,
|     | B A T T      | S W          |     |          |         | B A T T      | S W         |        |     |
| --- | ------------ | ------------ | --- | -------- | ------- | ------------ | ----------- | ------ | --- |
|     | =            |  5 V /9 V /1 | 2   | V /2 0 V |         | =  5         | V /9 V /1 2 | V /2 0 | V   |
|     | IN _ S R C   |              |     |          | 1 0 0 % | IN _ S R C   |             |        |     |
1 0 0 %
| )%(YCNEICIFFE |     |     |     |     | )%( YCNEICIFFE |     |     |     |     |
| ------------- | --- | --- | --- | --- | -------------- | --- | --- | --- | --- |
9 5 %
9 5 %
| 9 0 % |     |     | VVVVV | IN _ S R C = 5 V   | 9 0 % |     |     | V IN | _ S R C = 5 V     |
| ----- | --- | --- | ----- | ------------------ | ----- | --- | --- | ---- | ----------------- |
|       |     |     |       | IN _ S R C = 9 V   |       |     |     | V IN | _ S R C = 9 V     |
|       |     |     |       | IN _ S R C = 1 2 V |       |     |     | V IN | _ S R C = 1 2 VVV |
| 8 5 % |     |     |       |                    | 8 5 % |     |     |      |                   |
|       |     |     |       | IN _ S R C = 1 5 V |       |     |     | V IN | _ S R C = 1 5     |
|       |     |     |       | IN _ S R C = 2 0 V |       |     |     | V IN | _ S R C = 2 0     |
8 0 %
8 0 %
|     |        |       |       |          |     | 0 .5 1 | 1 .5  | 2           | 2 .5 3 |
| --- | ------ | ----- | ----- | -------- | --- | ------ | ----- | ----------- | ------ |
|     | 0 .5 1 | 1 .5  |       | 2 2 .5 3 |     |        |       |             |        |
|     |        | C U R | R E N | T   (A ) |     |        | C U R | R E N T  (A | )      |

  17
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |
| --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL PERFORMANCE CHARACTERISTICS
C  = 10μF x 5, C  = 22μF x 4, C = 22μF x 2, L1 = 1.5μH, f  = 600kHz, I  = 3000mA,
| IN  | SYS | BATT  |     | SW  | IN_LIM |
| --- | --- | ----- | --- | --- | ------ |
I  = 3100mA, unless otherwise noted.
CC
|     | Charge Profile  |     |     | Charge Profile  |     |
| --- | --------------- | --- | --- | --------------- | --- |
5V/3A input, VBATT_REG = 4.35V (1 cell),   9V/3A input, VBATT_REG = 4.35V (1 cell),
ICC = 3.1A, battery simulator with 10mV/step  ICC = 3.1A, battery simulator with 10mV/step
|             |     |     |             |     |     |
| ----------- | --- | --- | ----------- | --- | --- |
|             |     |     |             |     |     |
|             |     |     |             |     |     |
|             |     |     |             |     |     |
|             |     |     |             |     |     |
|             |     |     |             |     |     |
| CH2: VSYS   |     |     | CH2: VSYS   |     |     |
| CH1: VBATT  |     |     | CH1: VBATT  |     |     |
|             |     |     |             |     |     |
| CH4: IBATT  |     |     | CH4: IBATT  |     |     |

|     |                         |     |     |                         |     |
| --- | ----------------------- | --- | --- | ----------------------- | --- |
|     |                         |     |     |                         |     |
|     | V  Step from 5V to 12V  |     |     | V  Step from 12V to 5V  |     |
|     | IN                      |     |     | IN                      |     |
VBATT = 4V (1 cell), ICC = 2A, charge enabled  VBATT = 4V (1 cell), ICC = 2A, charge enabled
|           |     |     |           |     |     |
| --------- | --- | --- | --------- | --- | --- |
|           |     |     |           |     |     |
|           |     |     |           |     |     |
| CH1:      |     |     | CH1:      |     |     |
| VIN_ADP   |     |     | VIN_ADP   |     |     |
| CH2: SW1  |     |     | CH2: SW1  |     |     |
|           |     |     |           |     |     |
| CH3: SW2  |     |     | CH3: SW2  |     |     |
|           |     |     |           |     |     |
| CH4: IL   |     |     | CH4: IL   |     |     |

|     |                      |     |     |                      |     |
| --- | -------------------- | --- | --- | -------------------- | --- |
|     |                      |     |     |                      |     |
|     | Start-Up through IN  |     |     | Start-Up through IN  |     |
5V input power on, VBATT= 4V (1 cell), charge  5V input power on, VBATT = 4V (1 cell), ICC = 4A,
|            | disabled, ISYS = 0A  |     |            | charge enabled, ISYS = 0A  |     |
| ---------- | -------------------- | --- | ---------- | -------------------------- | --- |
|            |                      |     |            |                            |     |
|            |                      |     |            |                            |     |
|            |                      |     |            |                            |     |
|            |                      |     |            |                            |     |
|            |                      |     | CH1:       |                            |     |
| CH1:       |                      |     | VIN_ADP    |                            |     |
| VIN_ADP    |                      |     | CH2:       |                            |     |
| CH2: ACOK  |                      |     | ACOK       |                            |     |
|            |                      |     |            |                            |     |
| CH3: VSYS  |                      |     | CH3: VSYS  |                            |     |
| CH4: IL    |                      |     | CH4: IL    |                            |     |

|     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- |
  18
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL PERFORMANCE CHARACTERISTICS (continued)
C  = 10μF x 5, C  = 22μF x 4, C = 22μF x 2, L1 = 1.5μH, f  = 600kHz, I  = 3000mA,
| IN  | SYS | BATT  |     | SW  | IN_LIM |
| --- | --- | ----- | --- | --- | ------ |
I  = 3100mA, unless otherwise noted.
CC
|     | I  Transient Response  |     |   I    |  Transient Response  |     |
| --- | ---------------------- | --- | ------ | -------------------- | --- |
|     | IN_LIM                 |     | IN_LIM |                      |     |
5V input, IIN_LIM = 2A, VBATT = 4V (1 cell),   5V input, IIN_LIM = 2A, VBATT = 4V (1 cell),
ICC = 1A, charge enabled, ISYS = 0A to 2A
ICC = 1A, charge disabled, ISYS = 0.5A to 1.5A
|            |     |     |            |     |     |
| ---------- | --- | --- | ---------- | --- | --- |
| CH4: ISYS  |     |     |            |     |     |
|            |     |     | CH4: ISYS  |     |     |

CH1: VSYS
| (4V offset)  |     |     | CH1: VSYS   |     |     |
| ------------ | --- | --- | ----------- | --- | --- |
|              |     |     |             |     |     |
|              |     |     |             |     |     |

CH2: IIN
| CH2: IIN  |     |     | CH3: IBATT  |     |     |
| --------- | --- | --- | ----------- | --- | --- |
CH3: IBATT

|     |                        |     |     |                       |     |
| --- | ---------------------- | --- | --- | --------------------- | --- |
|     |                        |     |     |                       |     |
|     | V  Transient Response  |     | V   |  Transient Response   |     |
|     | IN_MIN                 |     |     | IN_MIN                |     |
5V/1A input, VIN_MIN = 4.4V, VBATT = 4V (1 cell),  5V/1A input, VIN_MIN = 4.4V, VBATT = 4V (1 cell),
ICC = 1A, charge enabled, ISYS = 0.5A to 2A  ICC = 1A, charge disabled, ISYS = 0.5A to 2A
|              |     |     |              |     |     |
| ------------ | --- | --- | ------------ | --- | --- |
|              |     |     |              |     |     |
|              |     |     |              |     |     |
| CH4: ISYS    |     |     | CH4: ISYS    |     |     |
| CH1: VSYS    |     |     | CH1: VSYS    |     |     |
| (4V offset)  |     |     | (4V offset)  |     |     |
|              |     |     |              |     |     |
|              |     |     |              |     |     |
| CH2: VIN     |     |     |              |     |     |
| (4V offset)  |     |     | CH2: VIN     |     |     |
| CH3: IBATT   |     |     | (4V offset)  |     |     |

CH3: IBATT

|     |                        |     |     |                           |     |
| --- | ---------------------- | --- | --- | ------------------------- | --- |
|     |                        |     |     |                           |     |
|     | System Load Transient  |     | V   |  Start-Up in Source Mode  |     |
IN_SRC
5V input, VBATT = 4V (1 cell), charge disabled,  VBATT = 4V (1 cell), VIN_SRC = 5V, no load
|     | ISYS = 0.5A to 2A  |     | current  |     |     |
| --- | ------------------ | --- | -------- | --- | --- |
|     |                    |     |          |     |     |
|     |                    |     |          |     |     |
|     |                    |     |          |     |     |
|     |                    |     |          |     |     |

CH 4: ISYS

CH1:

VIN_SRC
CH1: VSYS
CH2: SW1
(4V offset)
|     |     |     | CH3: SW2  |     |     |
| --- | --- | --- | --------- | --- | --- |
|     |     |     | CH4: IL   |     |     |

  19
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL PERFORMANCE CHARACTERISTICS (continued)
C  = 10μF x 5, C  = 22μF x 4, C = 22μF x 2, L1 = 1.5μH, f  = 600kHz, I  = 3000mA,
| IN  | SYS | BATT  |     | SW  | IN_LIM |
| --- | --- | ----- | --- | --- | ------ |
I  = 3100mA, unless otherwise noted.
CC
  V  Start-Up in Source Mode     Load Transient in Source Mode
IN_SRC
VBATT = 4V (1 cell), VIN_SRC = 5V, 0.5A load  VBATT = 4V (1 cell), VIN_SRC = 5V, load current
|     | current  |     | between 0.5A and 1.5A   |     |     |
| --- | -------- | --- | ----------------------- | --- | --- |
|     |          |     |                         |     |     |
|     |          |     |                         |     |     |
|     |          |     |                         |     |     |
|     |          |     |                         |     |     |
|     |          |     |                         |     |     |
|     |          |     |                         |     |     |

CH1: VIN_SRC

CH2: SW1
CH4: IIN_SRC
| CH3: SW2  |     |     | CH1:  |     |     |
| --------- | --- | --- | ----- | --- | --- |

VIN_SRC
CH4: IL

|     |                          |     |     |     |     |
| --- | ------------------------ | --- | --- | --- | --- |
|     |                          |     |     |     |     |
|     | V  Short in Source Mode  |     |     |     |     |
IN_SRC
VBATT = 4V (1 cell), VIN_SRC = 5V, no load
current
|     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- |

CH2: SW1
CH3: SW2
CH1: VIN_SRC

CH4: IL

|     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- |
|     |     |     |     |     |     |
|     |     |     |     |     |     |
|     |     |     |     |     |     |
|     |     |     |     |     |     |
  20
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL PERFORMANCE CHARACTERISTICS (continued)
 = 22μF x 2, L1 = 1.5μH, f
C  = 10μF x 5, C  = 22μF x 4, C  = 600kHz, I  = 3000mA,
| IN  | SYS | BATT |     | SW  | IN_LIM |
| --- | --- | ---- | --- | --- | ------ |
I  = 2000mA, 8.4V full, unless otherwise noted.
CC
|     | Charge Profile  |     |   Charge Profile  |     |     |
| --- | --------------- | --- | ----------------- | --- | --- |
5V/3A input, VBATT_REG = 8.4V (2 cell), ICC = 2A,  9V/3A input, VBATT_REG = 8.4V (2 cell), ICC = 2A,
battery simulator with 10mV/step  battery simulator with 10mV/step
|             |     |     |             |     |     |
| ----------- | --- | --- | ----------- | --- | --- |
|             |     |     |             |     |     |
|             |     |     |             |     |     |
|             |     |     |             |     |     |
|             |     |     |             |     |     |
| CH3: VSYS   |     |     | CH3: VSYS   |     |     |
| CH1: VBATT  |     |     | CH1: VBATT  |     |     |
|             |     |     |             |     |     |
| CH4: IBATT  |     |     | CH4: IBATT  |     |     |

|     |                 |     |     |     |     |
| --- | --------------- | --- | --- | --- | --- |
|     |                 |     |     |     |     |
|     | Charge Profile  |     |     |     |     |
V  Step from 5V to 12V
|     | 20/3A input, VBATT_REG = 8.4V (2 cell), ICC = 2A,  |     | IN  |     |     |
| --- | -------------------------------------------------- | --- | --- | --- | --- |
VBATT = 7.6V (2 cell), ICC = 2A, charge enabled
battery simulator with 10mV/step

CH1:

VIN_ADP

CH3: SW2
CH3: VSYS

CH1: VBATT
CH2: SW1
|             |     |     |     |     |     |
| ----------- | --- | --- | --- | --- | --- |
| CH4: IBATT  |     |     |     |     |     |
CH4: IL

|     |                         |     |                   |     |     |
| --- | ----------------------- | --- | ----------------- | --- | --- |
|     |                         |     |                   |     |     |
|     | V  Step from 12V to 5V  |     |   Charge Enabled  |     |     |
IN
VBATT = 7.6V (2 cell), ICC = 2A, charge enabled  9V input, VBATT = 7.4V (2 cell), ICC = 2A
|          |     |     |          |     |     |
| -------- | --- | --- | -------- | --- | --- |
|          |     |     |          |     |     |
|          |     |     |          |     |     |
| CH1:     |     |     | CH1:     |     |     |
| VIN_ADP  |     |     | VIN_ADP  |     |     |
CH3: SW2
|           |     |     | CH4: IBATT  |     |     |
| --------- | --- | --- | ----------- | --- | --- |
| CH2: SW1  |     |     |             |     |     |

|          |     |     | CH2: SW1  |     |     |
| -------- | --- | --- | --------- | --- | --- |
| CH4: IL  |     |     | CH3: SW2  |     |     |

|     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- |
  21
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL PERFORMANCE CHARACTERISTICS (continued)
 = 22μF x 2, L1 = 1.5μH, f
C  = 10μF x 5, C  = 22μF x 4, C  = 600kHz, I  = 3000mA,
| IN  | SYS | BATT |     |     | SW  | IN_LIM |
| --- | --- | ---- | --- | --- | --- | ------ |
I  = 2000mA, 8.4V full, unless otherwise noted.
CC
|     |     |     |     | V  Power On  |     |     |
| --- | --- | --- | --- | ------------ | --- | --- |
IN
Charge Disabled
9V input power on, VBATT = 7.4V (2 cell),
9V input, 7.4V (2 cell) and 2A charge
ICC = 2A, charge disable, ISYS = 0A
|     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- |
|     |     |     |     |     |     |     |
|     |     |     |     |     |     |     |
CH1:
| VIN_ADP  |     |     | CH3: VSYS  |     |     |     |
| -------- | --- | --- | ---------- | --- | --- | --- |

CH1:
CH4: IBATT
VIN_ADP

|     |     |     | CH2:  |     |     |     |
| --- | --- | --- | ----- | --- | --- | --- |
ACOK
| CH2: SW1  |     |     |     |     |     |     |
| --------- | --- | --- | --- | --- | --- | --- |
CH3: SW2
CH4: IL

|     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- |
|     |     |     |     |     |     |     |

|     | V IN  Power On  |     |     | I IN_MIN |  Transient Response  |     |
| --- | --------------- | --- | --- | -------- | -------------------- | --- |
9V input power on, VBATT = 7.4V (2 cell),   9V input, IIN_MIN = 1.5A, VBATT = 7.4V (2 cell),
ICC = 2A, charge enabled, ISYS = 0A  ICC = 1A, charge enabled, ISYS = 0A to 2A
|     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- |
|     |     |     |     |     |     |     |

CH4: ISYS

|            |     |     |              |     |     |     |
| ---------- | --- | --- | ------------ | --- | --- | --- |
| CH1:       |     |     | CH1: VSYS    |     |     |     |
| VIN_ADP    |     |     | (7V offset)  |     |     |     |
|            |     |     |              |     |     |     |
| CH2: ACOK  |     |     | CH2: IIN     |     |     |     |

| CH3: VSYS  |     |     | CH3: IBATT  |     |     |     |
| ---------- | --- | --- | ----------- | --- | --- | --- |
CH4: IL

|     |                        |     |     |                                             |                      |     |
| --- | ---------------------- | --- | --- | ------------------------------------------- | -------------------- | --- |
|     |                        |     |     |                                             |                      |     |
|     |                        |     |     | V                                           |  Transient Response  |     |
|     | I  Transient Response  |     |     | IN_MIN                                      |                      |     |
|     | IN_LIM                 |     |     | 9V/1A input, VIN_MIN = 8.4V, VBATT = 7.4V   |                      |     |
9V input, IIN_MIN = 1.5A, VBATT = 7.4V (2 cell),
(2 cell), ICC = 1A, charge enabled,
|            | charge disabled, ISYS = 0.5A to 2A  |     |     | ISYS = 0.5A to 2A  |     |     |
| ---------- | ----------------------------------- | --- | --- | ------------------ | --- | --- |
|            |                                     |     |     |                    |     |     |
| CH4: ISYS  |                                     |     |     |                    |     |     |
|            |                                     |     |     |                    |     |     |
CH4: ISYS
CH1: VSYS

(7V offset)
CH1: VSYS

(7V offset)

CH2: VIN
CH2: IIN
(9V offset)

CH3: IBATT
CH3: IBATT

  22
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL PERFORMANCE CHARACTERISTICS (continued)
 = 22μF x 2, L1 = 1.5μH, f
C  = 10μF x 5, C  = 22μF x 4, C  = 600kHz, I  = 3000mA,
| IN  |     | SYS | BATT |     |     | SW  | IN_LIM |
| --- | --- | --- | ---- | --- | --- | --- | ------ |
I  = 2000mA, 8.4V full, unless otherwise noted.
CC
|     | V      |  Transient Response  |     |     |                        |     |     |
| --- | ------ | -------------------- | --- | --- | ---------------------- | --- | --- |
|     | IN_MIN |                      |     |     | System Load Transient  |     |     |
9V/1A input, VIN_MIN = 8.4V, VBATT = 7.4V
|            |                  |                                      |     |     | 5 V  i n p | u t ,  V   =  7.4V (2 cell), charge disabled,  |     |
| ---------- | ---------------- | ------------------------------------ | --- | --- | ---------- | ---------------------------------------------- | --- |
|            | ( 2  c e ll ) ,  | I C C  =   1 A ,  charge disabled,   |     |     |            | B A T T                                        |     |
|            |                  |                                      |     |     | IS   =  0  | . 5 A   t o   2 A                              |     |
|            | IS Y S  =   0 .  | 5 A   to   2 A                       |     |     | YS         |                                                |     |
|            |                  |                                      |     |     |            |                                                |     |
|            |                  |                                      |     |     |            |                                                |     |
|            |                  |                                      |     |     |            |                                                |     |
| CH4: ISYS  |                  |                                      |     |     |            |                                                |     |

CH4: ISYS

CH1: VSYS

(7V offset)

CH2: VIN
| (9V offset)  |     |     |     | CH1: VSYS  |     |     |     |
| ------------ | --- | --- | --- | ---------- | --- | --- | --- |
(7V offset)
CH3: IBATT

|     |                        |     |     |     |     |                           |     |
| --- | ---------------------- | --- | --- | --- | --- | ------------------------- | --- |
|     | System Load Transient  |     |     |     | V   |  Start-Up in Source Mode  |     |
IN_SRC
9V input, VBATT = 7.4V (2 cell), charge disabled,  VBATT = 7.4V (2cell), VIN_SRC = 5V, no load
|     | ISYS = 0.5A to 2A  |     |     |     | current  |     |     |
| --- | ------------------ | --- | --- | --- | -------- | --- | --- |
|     |                    |     |     |     |          |     |     |
|     |                    |     |     |     |          |     |     |
|     |                    |     |     |     |          |     |     |
|     |                    |     |     |     |          |     |     |

CH4: ISYS

CH1:

VIN_SRC

CH2: SW1
| CH1: VSYS    |     |     |     |           |     |     |     |
| ------------ | --- | --- | --- | --------- | --- | --- | --- |
| (7V offset)  |     |     |     | CH3: SW2  |     |     |     |

CH4: ISYS

|     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- |
  V  Start-Up in Source Mode    Load Transient in Source Mode
IN_SRC
VBATT = 7.4V (2 cell), VIN_SRC = 5V, 1A load  VBATT = 7.4V (2 cell), VIN_SRC = 5V, load current
|               | current  |     |     |     | between 0.5A and 1.5A   |     |     |
| ------------- | -------- | --- | --- | --- | ----------------------- | --- | --- |
|               |          |     |     |     |                         |     |     |
|               |          |     |     |     |                         |     |     |
|               |          |     |     |     |                         |     |     |
|               |          |     |     |     |                         |     |     |
|               |          |     |     |     |                         |     |     |
|               |          |     |     |     |                         |     |     |
| CH1: VIN_SRC  |          |     |     |     |                         |     |     |
CH2: SW1
CH4: IIN_SRC
|     |     |     |     | CH1:  |     |     |     |
| --- | --- | --- | --- | ----- | --- | --- | --- |
VIN_SRC
CH3: SW2
CH4: ISYS

|     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- |
  23
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL PERFORMANCE CHARACTERISTICS (continued)
 = 22μF x 2, L1 = 1.5μH, f
C  = 10μF x 5, C  = 22μF x 4, C  = 600kHz, I  = 3000mA,
| IN  |     | SYS |     | BATT |     |     |     | SW  |     | IN_LIM |     |
| --- | --- | --- | --- | ---- | --- | --- | --- | --- | --- | ------ | --- |
I  = 2000mA, 8.4V full, unless otherwise noted.
CC
|     | V      |  Step from 5V to 15V  |     |     |     |     | V      |  Step from 15V to 5V  |     |     |     |
| --- | ------ | --------------------- | --- | --- | --- | --- | ------ | --------------------- | --- | --- | --- |
|     | IN_SRC |                       |     |     |     |     | IN_SRC |                       |     |     |     |
VIN_SRC from 5V to 15V, 1A load current  VIN_SRC from 15V to 5V, 1A load current
|               |     |     |     |     |     |           |     |     |     |     |     |
| ------------- | --- | --- | --- | --- | --- | --------- | --- | --- | --- | --- | --- |
|               |     |     |     |     |     |           |     |     |     |     |     |
|               |     |     |     |     |     |           |     |     |     |     |     |
|               |     |     |     |     |     |           |     |     |     |     |     |
| CH1: VIN_SRC  |     |     |     |     |     | CH1:      |     |     |     |     |     |
|               |     |     |     |     |     | VIN_SRC   |     |     |     |     |     |
| CH2: SW1      |     |     |     |     |     |           |     |     |     |     |     |
|               |     |     |     |     |     | CH2: SW1  |     |     |     |     |     |
|               |     |     |     |     |     |           |     |     |     |     |     |

CH3: SW3

|     |     |     |     |     |     | CH3: SW3  |                                 |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --------- | ------------------------------- | --- | --- | --- | --- |
|     |     |     |     |     |     |           |                                 |     |     |     |     |
|     |     |     |     |     |     |           |                                 |     |     |     |     |
|     |     |     |     |     |     |           |                                 |     |     |     |     |
|     |     |     |     |     |     |           | Output Current Limit in Source  |     |     |     |     |
V  Short in Source Mode
|     | IN_SRC |     |     |     |     |     | Mode  |     |     |     |     |
| --- | ------ | --- | --- | --- | --- | --- | ----- | --- | --- | --- | --- |
V B A T T  =  7.4V (2 cell), VIN_SRC = 5V, no load
|     |     | t   |     |     |     |     | VBATT = 7.4V (2 cell), VIN_SRC = 5V, IIN_SRC = 2A  |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | -------------------------------------------------- | --- | --- | --- | --- |
cu r r e n
|               |     |     |     |     |     |               |     |     |     |     |     |
| ------------- | --- | --- | --- | --- | --- | ------------- | --- | --- | --- | --- | --- |
|               |     |     |     |     |     |               |     |     |     |     |     |
|               |     |     |     |     |     |               |     |     |     |     |     |
|               |     |     |     |     |     |               |     |     |     |     |     |
|               |     |     |     |     |     |               |     |     |     |     |     |
|               |     |     |     |     |     |               |     |     |     |     |     |
| CH1: VIN_SRC  |     |     |     |     |     |               |     |     |     |     |     |
| CH3: SW2      |     |     |     |     |     | CH1:          |     |     |     |     |     |
| CH2: SW1      |     |     |     |     |     | VIN_SRC       |     |     |     |     |     |
|               |     |     |     |     |     | CH4: IIN_SRC  |     |     |     |     |     |
CH4: IL
|     |                   |     |      |            |     |     |                   |     |      |     |     |
| --- | ----------------- | --- | ---- | ---------- | --- | --- | ----------------- | --- | ---- | --- | --- |
|     |                   |     |      |            |     |     |                   |     |      |     |     |
|     | IMON Indicating I |     |      | in Charge  |     |     |                   |     |      |     |     |
|     |                   |     | BATT |            |     |     | IMON Indicating I |     |      | in  |     |
|     | Mode              |     |      |            |     |     |                   |     | BATT |     |     |
Discharge Mode
V = 7.4V
|     | BATT |     |     |     |     |     | V BATT | = 7.4V |     |     |     |
| --- | ---- | --- | --- | --- | --- | --- | ------ | ------ | --- | --- | --- |
| 600 |      |     |     |     |     |     | 1      |        |     |     |     |
500
0.8
)V
400
m
| ( N |     |     |     |     |     | )V  |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
0.6
| 300 |     |     |     |     |     | ( N |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
O
| M   |     |     |     |     |     | O   |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|     |     |     |     |     |     | M   | 0.4 |     |     |     |     |
I 200
I
| 100 |     |     |     |     |     |     | 0.2 |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
0
0
|                  | 0   | 1000 | 2000   | 3000 4000           |          |     |     |     |       |     |     |
| ---------------- | --- | ---- | ------ | ------------------- | -------- | --- | --- | --- | ----- | --- | --- |
|                  |     |      |        |                     |          |     | 0   | 2   | 4     | 6   | 8   |
|                  |     |      | I (mA) |                     |          |     |     |     | I (A) |     |     |
|                  |     |      | BATT   |                     |          |     |     |     | BATT  |     |     |
|                  |     |      |        |                     |          |     |     |     |       |     | 24  |
| MP2760 Rev. 1.2  |     |      |        | MonolithicPower.com |          |     |     |     |       |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
FUNCTIONAL BLOCK DIAGRAM
|     |     |     |     | BST1 | SW1 SW2 |     | BST2 |     |     |
| --- | --- | --- | --- | ---- | ------- | --- | ---- | --- | --- |
M1
|     | IN  |           |        |             |     |              |        |              | SYS |
| --- | --- | --------- | ------ | ----------- | --- | ------------ | ------ | ------------ | --- |
|     |     |           |        | Buck Phase  |     | Boost Phase  |        |              |     |
|     | IAN |           |        | Driver      |     |              | Driver |              | CSP |
|     |     | Input     |        |             |     |              |        | Battery-     |     |
|     |     | C u r r e | n t -  |             |     |              |        | C u r re n t |     |
|     | IAP | S e n s   | e      | PWM1        |     | PWM2         |        |              |     |
|     |     |           |        | VREF        |     |              | VREF   | S e n s e    |     |
|     |     | A m p     |        |             |     |              |        | A m p        |     |
Peak Current
|     |     |     |     |     | Protection and  |     |     | CSN |     |
| --- | --- | --- | --- | --- | --------------- | --- | --- | --- | --- |
Zero-Current
|     |     | Input Current  |     | Input    |           |     | System   |                  |     |
| --- | --- | -------------- | --- | -------- | --------- | --- | -------- | ---------------- | --- |
|     |     | Feedback       |     | Voltage  | Detection |     | Voltage  | Battery Current  |     |
Feedback
|     |        |        |     | Feedback |     |     | Feedback |     |     |
| --- | ------ | ------ | --- | -------- | --- | --- | -------- | --- | --- |
|     | ACGATE | ACGATE |     |          |     |     |          |     |     |
BGATE
|     |     | Charge  |     |     |     |     |     | Charge  |     |
| --- | --- | ------- | --- | --- | --- | --- | --- | ------- | --- |
Pump
|     |     |     |     |     | Stage Machine  |     |     | Pump | BGATE |
| --- | --- | --- | --- | --- | -------------- | --- | --- | ---- | ----- |
|     | ADP |     |     |     | and            |     |     |      |       |
ADP
PWM Control
|     |     | Sense |     |                |     | Battery Current  |     | Battery  | BATT |
| --- | --- | ----- | --- | -------------- | --- | ---------------- | --- | -------- | ---- |
|     |     |       |     | Input Current  |     | Feedback         |     | Voltage  |      |
Feedback
| VCC |     | Open  |     |     |     |     |     | Feedback |     |
| --- | --- | ----- | --- | --- | --- | --- | --- | -------- | --- |
Drain
| IN  |     | Indication |     |     | Compensation Out |     |     |     |     |
| --- | --- | ---------- | --- | --- | ---------------- | --- | --- | --- | --- |
ACOK
 Battery FET
Loop Control
|     | FB  |     |     |     | Switcher Loop  |     |     |     |     |
| --- | --- | --- | --- | --- | -------------- | --- | --- | --- | --- |
TS Sense
|     |        |     |     |          | Control |     |     |      | PGND |
| --- | ------ | --- | --- | -------- | ------- | --- | --- | ---- | ---- |
|     | V      |     |     | TJ Sense |         |     |     |      |      |
|     | PULLUP |     |     |          |         |     |     | Refs |      |
TS
Refs
Interrupt
|     | INT | PHY |     |     |           |     | VIN   |     |     |
| --- | --- | --- | --- | --- | --------- | --- | ----- | --- | --- |
| EC  |     |     |     |     |           |     |       |     | VCC |
|     |     |     |     |     | I2C/SMBus |     | VBATT |     |     |
VREF Power
|     | SCL |     |     |     | And |     | VSYS |     |     |
| --- | --- | --- | --- | --- | --- | --- | ---- | --- | --- |
Register
SDA
VNTC
Address
VNTC
|     | ADDR |     | Setting |     |     |     |     | Rails |     |
| --- | ---- | --- | ------- | --- | --- | --- | --- | ----- | --- |
|     | AGND |     |         |     |     |     |     |       | NTC |
NTC Ratio Sense

Figure 2: Functional Block Diagram

  25
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
  © 2023 MPS. All Rights Reserved.

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
| OPERATION  |     |     |     |     |     |     |     |     |     |     |     |     |
| ---------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
Table 2: Q1~Q4 Operation State in SRC Mode
Introduction
Buck-
The MP2760 is a highly integrated buck-boost
|                                               |     |     |     |     |     | MOSFET  |            | Boost  |            |        |     | Buck  |
| --------------------------------------------- | --- | --- | --- | --- | --- | ------- | ---------- | ------ | ---------- | ------ | --- | ----- |
| charger with four switching FETs that charge  |     |     |     |     |     |         |            |        |            | Boost  |     |       |
|                                               |     |     |     |     |     | Q1      | Switching  |        | Switching  |        |     | On    |
battery packs with 1 to 4 cells in series. The
|     |     |     |     |     |     | Q2  | Switching  |     | Switching  |     |     | Off  |
| --- | --- | --- | --- | --- | --- | --- | ---------- | --- | ---------- | --- | --- | ---- |
device also integrates two N-channel MOSFET
|          |             |          |               |     |      | Q3  |     | On   | Switching  |     | Switching  |     |
| -------- | ----------- | -------- | ------------- | --- | ---- | --- | --- | ---- | ---------- | --- | ---------- | --- |
| drivers  | for  input  | voltage  | pass-through  |     | and  |     |     |      |            |     |            |     |
|          |             |          |               |     |      | Q4  |     | Off  | Switching  |     | Switching  |     |
NVDC power path control.
|     |     |     |     |     |     | When  | the  input  | is  | absent,  | the  | MP2760  | can  |
| --- | --- | --- | --- | --- | --- | ----- | ----------- | --- | -------- | ---- | ------- | ---- |
The MP2760 can operate in reverse to power
operate in reverse to power the input from the
| the  input  | from  the  | battery.  | This  | function  | is  |     |     |     |     |     |     |     |
| ----------- | ---------- | --------- | ----- | --------- | --- | --- | --- | --- | --- | --- | --- | --- |
battery via I2C/SMBus control. In this scenario,
compliant with USB PD source mode.
the MP2760 can provide between 4V and 21V
When the input power is present, the MP2760  of output voltage, with 20mV/step at the input.
operates  in  charging  mode.  The  buck-boost  The device also has a 50mA/step current limit
converter has three operating modes:  in  this  mode.  Generally,  this  mode  is  called
source mode in USB PD applications.
•  Boost mode when the input voltage is below
the battery voltage.  When the input is absent and source mode is
|     |     |     |     |     |     | disabled,  | the  | MP2760  |     | operates  | in  | standby  |
| --- | --- | --- | --- | --- | --- | ---------- | ---- | ------- | --- | --------- | --- | -------- |
•  Buck mode when the input voltage is above
mode. In standby mode, Q1–Q4 are turned off,
the battery voltage.
and the system is powered by the battery via
•  Buck-boost mode when the input voltage is  the external battery FET (BATFET).
almost equal to the battery voltage.
VCC LDO Output
Figure 3 shows the MP2760’s power structure.
The MP2760 integrates an LDO to power the
|     |     |     |     |     |     | internal  | circuits,  | including  |     | the  | I2C  | block,  |
| --- | --- | --- | --- | --- | --- | --------- | ---------- | ---------- | --- | ---- | ---- | ------- |
|     | Q 1 |     |     | Q 3 |     |           |            |            |     |      |      |         |
MOSFET drivers, and biased current. The LDO
| IN  | S W 1 |     | S W 2 |     | S Y S |     |     |     |     |     |     |     |
| --- | ----- | --- | ----- | --- | ----- | --- | --- | --- | --- | --- | --- | --- |
---------------
can also pull up open drains, such as ACOK
--------
and INT.
|     |     |     |     |     |     | VCC is powered by V                       |         |     |  or V    |      | . When V |  >          |
| --- | --- | --- | --- | --- | --- | ----------------------------------------- | ------- | --- | -------- | ---- | -------- | ----------- |
|     |     |     |     |     |     |                                           |         |     | ADP      | BATT |          | ADP         |
|     | Q   | 2   | Q 4 |     |     |                                           |         |     |          |      |          |             |
|     |     |     |     |     |     | V                                         | ,  VCC  | is  | powered  | by   | V        |   both  in  |
|     |     |     |     |     |     | ADP_UVLO                                  |         |     |          |      | ADP      |             |
|     |     |     |     |     |     | charge mode and in source mode. When the  |         |     |          |      |          |             |
Figure 3: MP2760 Power Stage  input  is  absent  or  V   <  V ,  VCC  is
|     |     |     |     |     |     |     |     |     | ADP | ADP_UVLO |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | -------- | --- | --- |
Under different operation modes, the MOSFETs  powered by V BATT  while V BATT  > V BATT_UVLO .
(Q1, Q2, Q3, and Q4) operate at different states.  Input Power Status Indication
| Table 1 shows how the MOSFETs operate in    |     |       |     |     |     |                                              |     |           |                  | ---------------- |        |        |
| ------------------------------------------- | --- | ----- | --- | --- | --- | -------------------------------------------- | --- | --------- | ---------------- | ---------------- | ------ | ------ |
| charging mode.                              |     |       |     |     |     | The MP2760 has both an  ACOK pin and status  |     |           |                  |                  |        |        |
|                                             |     |       |     |     |     | register                                     | to  | indicate  | whether          | the              | input  | power  |
| Table 1: Q1~Q4 Operation State in Charging  |     |       |     |     |     |                                              |     |           | ---------------- |                  |        |        |
|                                             |     | Mode  |     |     |     | supply is present. The ACOK pin is an open-  |     |           |                  |                  |        |        |
|                                             |     |       |     |     |     | drain  structure                             |     | that      | is  pulled       | to               | AGND   | when   |
Buck-
| MOSFET  | Boost  |     |            |            | Buck  |        |      |        |     |     |     |     |
| ------- | ------ | --- | ---------- | ---------- | ----- | ------ | ---- | ------ | --- | --- | --- | --- |
|         |        |     | Boost      |            |       | V _    |  < V |  < V   | .   |     |     |     |
|         |        |     |            |            |       | IN UVP | IN   | IN_OVP |     |     |     |     |
| Q1      | On     |     | Switching  | Switching  |       |        |      |        |     |     |     |     |
The MP2760 also has status register PG_STAT
| Q2  | Off  |     | Switching  | Switching  |     |     |     |     |     |     |     |     |
| --- | ---- | --- | ---------- | ---------- | --- | --- | --- | --- | --- | --- | --- | --- |
that reports whether the input voltage is in its
| Q3  | Switching  |     | Switching  |     | On  |     |     |     |     |     |     |     |
| --- | ---------- | --- | ---------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
normal operation range. This status is only valid
| Q4                                        | Switching  |     | Switching  |     | Off  |                           |     |     |     |            |     |        |
| ----------------------------------------- | ---------- | --- | ---------- | --- | ---- | ------------------------- | --- | --- | --- | ---------- | --- | ------ |
|                                           |            |     |            |     |      | in charge mode, or when V |     |     |     |  exceeds V |     | _      |
|                                           |            |     |            |     |      |                           |     |     |     | IN         |     | IN UVP |
| Table 2 shows how the MOSFETs operate in  |            |     |            |     |      | but is below V            |     | .   |     |            |     |        |
IN_OVP
source (SRC) mode.
Input Over-Voltage Protection (OVP)
|     |     |     |     |     |     | The  MP2760  |     | has  | two  | tiers  for  | input  | over- |
| --- | --- | --- | --- | --- | --- | ------------ | --- | ---- | ---- | ----------- | ------ | ----- |
voltage protection (OVP). A dedicated ADP pin
|                  |     |     |     |     |                     |     |     |     |     |     |     | 26  |
| ---------------- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     |     | MonolithicPower.com |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
| senses  | the  | input  | voltage.  | If  V |   >  V      | ,   |     |     |     |     |     |     |
| ------- | ---- | ------ | --------- | ----- | ----------- | --- | --- | --- | --- | --- | --- | --- |
|         |      |        |           |       | ADP ADP_OVP |     |     |     |     |     |     |     |
ACGATE  is  pulled  down  to  turn  off  M1  In p u t B u c k -B o o s t S y s t e m
| immediately.  |     | Meanwhile,  |     | the  | buck-boost  |     |     |     |     |     |     |     |
| ------------- | --- | ----------- | --- | ---- | ----------- | --- | --- | --- | --- | --- | --- | --- |
converter  turns  off.  The  MP2760  reports  the  C h a rg e  IP B aF tte ry
B G A T E
| ADP OVP fault in the fault register. The device  |           |           |     |             |             |     |     |     | C o re    |     | E T |     |
| ------------------------------------------------ | --------- | --------- | --- | ----------- | ----------- | --- | --- | --- | --------- | --- | --- | --- |
| has                                              | a  100ms  | deglitch  |     | time  when  | recovering  |     |     | M   | P 2 7 6 0 |     |     |     |
from an ADP OVP fault.
|     |     |     |     |     |     |     |     |     |     | B   | a t t e r y  P | a c k |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | -------------- | ----- |

|     |     | M 1 |     |     |     |     | Figure 5: NVDC Power Path Management  |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | ------------------------------------- | --- | --- | --- | --- | --- |
IN
Structure
The MP2760 can regulate the system voltage at
|     |     |     | A C GP A T | E M P 2 | 7 6 0 |     |                              |     |        |       |       |                   |
| --- | --- | --- | ---------- | ------- | ----- | --- | ---------------------------- | --- | ------ | ----- | ----- | ----------------- |
|     |     |     | A D        |         |       |     | a  minimum                   |     | level  | even  | when  | the  battery  is  |
|     |     |     |            |         |       |     | depleted. The MP2760 has a V |     |        |       |       |  setting.         |
SYS_MIN
|     |     |     |     |     |     |     | When  | charging  | is  | disabled  | (BATFET  | is  off),  |
| --- | --- | --- | --- | --- | --- | --- | ----- | --------- | --- | --------- | -------- | ---------- |

V  is regulated above the maximum values
SYS
Figure 4: ACGATE Driver
|     |     |     |     |     |     |     | (V      | ,  V | )  by  | V     | .  When  | V   >  |
| --- | --- | --- | --- | --- | --- | --- | ------- | ---- | ------ | ----- | -------- | ------ |
|     |     |     |     |     |     |     | SYS_MIN | BATT |        | TRACK |          | BATT   |
When V  < V  < V , the M1 turns on  V ,  V   always  tracks  the  real  battery
|     | IN_OVP |     | IN ADP_OVP |     |     |     | SYS_MIN | SYS |     |     |     |     |
| --- | ------ | --- | ---------- | --- | --- | --- | ------- | --- | --- | --- | --- | --- |
and the MP2760’s switch is disabled. Then a  voltage (see Figure 6).
| fault  | is  reported  |     | in  REG17h,  |     | bit[13].  | The  |     |     |     |     |     |     |
| ------ | ------------- | --- | ------------ | --- | --------- | ---- | --- | --- | --- | --- | --- | --- |
V
| BATFET  | turns  | on  | if  | the  BATFET  | block  | is  |     |     |     |     |     | S Y S |
| ------- | ------ | --- | --- | ------------ | ------ | --- | --- | --- | --- | --- | --- | ----- |
enabled (REG12h, bit[5] = 1).
|     |     |     |     |     |     |     |     | B a tte | ry  F E T |  is  o ff V |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | ------- | --------- | ----------- | --- | --- |
T R A C K
| Input Current Limit and Input Voltage Limit  |     |     |     |     |     |     |     |     |     |     |     | V       |
| -------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ------- |
|                                              |     |     |     |     |     |     |     | V   |     |     |     | B A T T |
S Y S _ R E G _ M IN
Regulation
V S Y S _ M IN
To meet the maximum current limit in the USB
specification and avoid overloading the adapter,
the MP2760 has both an input current limit and
input voltage limit. If either limit is reached, the

MP2760 regulates the duty cycle of Q1 and Q4  Figure 6: System Voltage Tracking
to limit the input power according to the setting.
|                             |     |     |     |     |     |     | When charging is enabled, the  |     |      |      |             | BATFET fully  |
| --------------------------- | --- | --- | --- | --- | --- | --- | ------------------------------ | --- | ---- | ---- | ----------- | ------------- |
| NVDC Power Path Management  |     |     |     |     |     |     | turns on when V                |     |      |  > V |             |  (V  +        |
|                             |     |     |     |     |     |     |                                |     | BATT |      | SYS_REG_MIN | SYS_MIN       |
The MP2760 also provides a BGATE driver to  V ).  In  this  scenario,  the  charge  current
TRACK
loop and battery voltage loop are implemented
| support  | NVDC  | power  |     | path  management.  |     | A   |     |     |     |     |     |     |
| -------- | ----- | ------ | --- | ------------------ | --- | --- | --- | --- | --- | --- | --- | --- |
BGATE driver provides the following features:  by  the  buck-boost  converter’s  PWM  control
(see Figure 7).
•  The system instantly starts up after the input
Battery FET is on
power turns on when the battery voltage is
| low.  |     |     |     |     |     |     |     |     |     |     | V   |     |
| ----- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
SYS
V
| •  The system voltage stays almost equal to  |     |     |     |     |     |     | SYS_REG_MIN |     |     |     |     |     |
| -------------------------------------------- | --- | --- | --- | --- | --- | --- | ----------- | --- | --- | --- | --- | --- |
V
the battery voltage to allow to use of a low  V SYS_MIN TRACK
voltage point-of-load (POL).
V BATT
| •  The  | battery  |     | can  supplement  |     | the  system  |     |     |     |     |     |     |     |
| ------- | -------- | --- | ---------------- | --- | ------------ | --- | --- | --- | --- | --- | --- | --- |
power when input power is limited.
Figure 7: System Voltage Regulation
•  When the input is present, the system takes
power  from  the  input  after  charge  When  V   <  V   and  charging  is
BATT SYS_REG_MIN
termination.  enabled, the buck-boost converter controls the
input current, input voltage, and system voltage
Figure 5 shows the NVDC power path structure.
loop. Meanwhile, BGATE controls the charge
current loop (trickle current charge, pre-charge,
and linear CC charge).
  27
| MP2760 Rev. 1.2  |     |     |     |     |     | MonolithicPower.com |     |     |     |     |     |     |
| ---------------- | --- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
Table 3 summarizes loop control.  system voltage falls below the battery voltage
|     |     |     |     |     |     |     | (V SYS  < V | BATT  - 30mV), the IC enters battery  |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | ----------- | ------------------------------------- | --- | --- | --- |
Table 3: MP2760 Loop Control Summary
supplement mode. In battery supplement mode,
|     | Condition  |     | DC/DC EA  |     | BGATE  |     |     |     |     |     |     |
| --- | ---------- | --- | --------- | --- | ------ | --- | --- | --- | --- | --- | --- |
the system load is powered by the battery and
|     |     |     | • I |     |     |     |                                   |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- |
|     |     |     | CC  |     |     |     | DC/DC converter simultaneously.   |     |     |     |     |
|     |     |     | • V |     |     |     |                                   |     |     |     |     |
BATT_REG
| V   |  > V |             |  • I   |          | • V      |     | Virtual Diode Mode Control                      |             |     |                 |        |
| --- | ---- | ----------- | ------ | -------- | -------- | --- | ----------------------------------------------- | ----------- | --- | --------------- | ------ |
|     | BATT | SYS_REG_MIN | IN_LIM |          | FWD      |     |                                                 |             |     |                 |        |
|     |      |             | • V    | IN_MIN   |          |     | Virtual diode mode is designed to optimize the  |             |     |                 |        |
|     |      |             | • T    |          |          |     |                                                 |             |     |                 |        |
|     |      |             |        | J_REG    |          |     | control transition between the battery and the  |             |     |                 |        |
|     |      |             |        |          | • I TC   |     | buck-boost                                      | converter.  | In  | virtual  diode  | mode,  |
|     |      |             | • V    |          |   • I    |     |                                                 |             |     |                 |        |
SYS_REG_MIN PRE BGATE regulates the BATFET’s V SD  under light
V  < V  • I IN_LIM   • I CC   discharge current conditions from the battery to
|     | BATT | SYS_REG_MIN |     |     |     |     |     |     |     |     |     |
| --- | ---- | ----------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|     |      |             | • V |     | • T |     |     |     |     |     |     |
IN_MIN J_REG the  system.  The  virtual  diode  mode  block  is
|     |     |     |     |     | • V   |     |                                        |     |     |     |     |
| --- | --- | --- | --- | --- | ----- | --- | -------------------------------------- | --- | --- | --- | --- |
|     |     |     |     |     | FWD   |     | only valid when the input is present.  |     |     |     |     |
|     |     |     | • V |     |       |     |                                        |     |     |     |     |
SYS_REG
|                  |     |     | • I    |     | • V   |     | A  comparator  | compares  |     | V   to  V |   to  |
| ---------------- | --- | --- | ------ | --- | ----- | --- | -------------- | --------- | --- | --------- | ----- |
| Charge Disabled  |     |     | IN_LIM |     | FWD   |     |                |           |     | SYS       | BATT  |
determine when the device should enter or exit
|     |     |     | • V |     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
IN_MIN
|                          |     |     |     |     |     |     | virtual diode. When V |     |  < V |  - 30mV, virtual  |     |
| ------------------------ | --- | --- | --- | --- | --- | --- | --------------------- | --- | ---- | ----------------- | --- |
| Active Current Foldback  |     |     |     |     |     |     |                       |     | SYS  | BATT              |     |
diode mode is enabled, and BGATE regulates
When V IN  is sufficiently high and V BATT  is below  V  to 24mV (about V ). As the discharge
|     |     |                                       |     |     |     |     | SD  |     | FWD |     |     |
| --- | --- | ------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| V   |     | , the system voltage is regulated at  |     |     |     |     |     |     |     |     |     |
SYS_REG_MIN current  increases,  the  battery’s  gate  drive
V SYS_REG_MIN ,  and  BATFET  works  linearly  to  increases  while  R   decreases,  until  the
DS
charge the battery with a trickle charge current,
|     |     |     |     |     |     |     | BATFET  | is  fully  on.  | When  | the  system  | load  |
| --- | --- | --- | --- | --- | --- | --- | ------- | --------------- | ----- | ------------ | ----- |
pre-charge current, or constant charge current.  current  drops,  V   rises  above  V .  The
|     |     |     |     |     |     |     |     | SYS |     | BATT |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ---- | --- |
If the input current limit or input voltage limit is  device exits virtual diode mode when V SYS  >
V  + 30mV.
| reached while the system load increases, the  |     |     |     |     |     |     | BATT |     |     |     |     |
| --------------------------------------------- | --- | --- | --- | --- | --- | --- | ---- | --- | --- | --- | --- |
system  voltage  drops.  Once  V SYS   drops  by  Battery Charge Profile (Supports Linear CC
| 80mV/cell,  |     | BGATE    | pulls        | down  | to  reduce     | the  | Charge)  |     |     |     |     |
| ----------- | --- | -------- | ------------ | ----- | -------------- | ---- | -------- | --- | --- | --- | --- |
| charge      |     | current  | and  ensure  | that  | the  system’s  |      |          |     |     |     |     |
In charge mode, the IC has six control loops to
power requirements are prioritized.
regulate the input voltage, input current, charge
Battery Supplement Mode  current, battery charge voltage, system voltage,
and the device’s junction temperature.
| When  | the  | input  | current  | or  | input  voltage  | is  |     |     |     |     |     |
| ----- | ---- | ------ | -------- | --- | --------------- | --- | --- | --- | --- | --- | --- |
limited, the charge current is reduced to prevent  The  IC  provides  four  main  charging  phases:
the input current or input voltage from dropping  constant current trickle charge, constant current
further.  If  the  input  source  is  still  overloaded  pre-charge, constant current fast charge, and
when the charge current has dropped to zero,  constant voltage charge. Figure 8 on page 29
the system voltage continues to fall. When the  shows the charging phases.
|                  |     |     |     |     |     |                     |     |     |     |     | 28  |
| ---------------- | --- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     |     |     | MonolithicPower.com |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
V
B A T T _ R E G
IC
|     |     |     | S y | s te m  V o lta | g e |     |     |     |     |     |     | C   |     |     |
| --- | --- | --- | --- | --------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
V
|     |     | S Y S _ M IN |     |         |             |     |     | C h a rg | e  C u rre | n t |     |     |     |     |
| --- | --- | ------------ | --- | ------- | ----------- | --- | --- | -------- | ---------- | --- | --- | --- | --- | --- |
|     |     |              |     | B a tte | ry  V o lta | g e |     |          |            |     |     |     |     |     |
V
B A T T _ P R E
V
B A T T _ T C
IP
R E
|     |     |     |     |     |     |     |     |     |     |     |     | ITIT E R M |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ---------- | --- | --- |
C

Figure 8: Charge in NVDC Mode
Phase 1 (Constant-Current Trickle Charge)  •  Linear charge mode when V  < V
|       |      |               |     |            |     |          |     |     |     |     |     | BATT_PRE |     | BATT |
| ----- | ---- | ------------- | --- | ---------- | --- | -------- | --- | --- | --- | --- | --- | -------- | --- | ---- |
| When  | the  | input  power  |     | qualifies  | as  | a  good  |     | < V |     | .   |     |          |     |      |
SYS_REG_MIN
power supply, the IC checks the battery voltage
|                                                    |     |     |     |     |     |     |     | In linear charge mode, V |     |                                   |     |  is regulated at  |     |     |
| -------------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | ------------------------ | --- | --------------------------------- | --- | ----------------- | --- | --- |
| to decide if trickle charging is required. If the  |     |     |     |     |     |     |     |                          |     |                                   |     | SYS               |     |     |
|                                                    |     |     |     |     |     |     |     | V                        |     | , and the charge current loop is  |     |                   |     |     |
SYS_REG_MIN
| battery voltage is below V |         |          |     |         | , a configurable  |      |     |                        |     |         |       |       |        |      |
| -------------------------- | ------- | -------- | --- | ------- | ----------------- | ---- | --- | ---------------------- | --- | ------- | ----- | ----- | ------ | ---- |
|                            |         |          |     | BATT_TC |                   |      |     | implemented by BGATE.  |     |         |       |       |        |      |
| trickle                    | charge  | current  | is  | set     | to  charge        | the  |     |                        |     |         |       |       |        |      |
| battery.                   |         |          |     |         |                   |      | •   | Switching              |     | charge  | mode  | when  | V BATT |   >  |
|                            |         |          |     |         |                   |      |     | V                      |     | .       |       |       |        |      |
SYS_REG_MIN
Phase 2 (Constant-Current Pre-Charge)
In switching charge mode, the BATFET is
| When the battery voltage exceeds V |     |         |             |     |         | , the   |     |        |          |      |         |          |       |     |
| ---------------------------------- | --- | ------- | ----------- | --- | ------- | ------- | --- | ------ | -------- | ---- | ------- | -------- | ----- | --- |
|                                    |     |         |             |     | BATT_TC |         |     | fully  | on  and  | the  | charge  | current  | loop  | is  |
| IC  starts                         | to  | safely  | pre-charge  |     | the     | deeply  |     |        |          |      |         |          |       |     |
implemented by the converter’s PWM.
| depleted  | battery  |     | until  | the  battery  |     | voltage  |     |     |     |     |     |     |     |     |
| --------- | -------- | --- | ------ | ------------- | --- | -------- | --- | --- | --- | --- | --- | --- | --- | --- |
reaches the pre-charge to fast charge threshold  The fast charge current can be configured via
| (V       | ). If  | V        |   is not reached  |     |     | before  | REG14h, bits[13:6].   |     |     |     |     |     |     |     |
| -------- | ------ | -------- | ----------------- | --- | --- | ------- | --------------------- | --- | --- | --- | --- | --- | --- | --- |
| BATT_PRE |        | BATT_PRE |                   |     |     |         |                       |     |     |     |     |     |     |     |
pre-charge timer (about 2 hours) expires, the
Phase 4 (Constant-Voltage Charge)
charge cycle ends and a corresponding timeout
When the battery voltage rises to the battery full
fault signal is asserted. The pre-charge current
can be configured via the I2C register REG0Fh,  voltage (V BATT_REG , set via REG15h, bits[14:4]),
the charge current begins to taper off.
| bits[7:4], and V |     |     |  can be configured via  |     |     |     |     |     |     |     |     |     |     |     |
| ---------------- | --- | --- | ----------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
BATT_PRE
| REG0Bh,  | bit[12].  |     | There  | are  two  | options  | for  |     |     |     |     |     |     |     |     |
| -------- | --------- | --- | ------ | --------- | -------- | ---- | --- | --- | --- | --- | --- | --- | --- | --- |
The charge cycle is considered complete when
V : 2.5V/cell for LiFePO4 batteries, and  the  charge  current  reaches  the  termination
BATT_PRE
| 3.0V/cell  | for  | lithium-ion  |     | batteries  | with  | other  |              |     |     |                                      |     |     |     |     |
| ---------- | ---- | ------------ | --- | ---------- | ----- | ------ | ------------ | --- | --- | ------------------------------------ | --- | --- | --- | --- |
|            |      |              |     |            |       |        | threshold (I |     |     | , set via REG0Fh, bits[3:0]) if the  |     |     |     |     |
TERM
| chemistries.  |     |     |     |     |     |     | termination function is enabled. If I |     |     |     |     |     |  is not  |     |
| ------------- | --- | --- | --- | --- | --- | --- | ------------------------------------- | --- | --- | --- | --- | --- | -------- | --- |
TERM
reached before the safety charge timer expires,
Phase 3 (Constant-Current Fast Charge)
|       |               |     |          |          |     |              | the  | charge  | cycle  | ends  | and  | a  corresponding  |     |     |
| ----- | ------------- | --- | -------- | -------- | --- | ------------ | ---- | ------- | ------ | ----- | ---- | ----------------- | --- | --- |
| When  | the  battery  |     | voltage  | exceeds  |     | V BATT_PRE   |      |         |        |       |      |                   |     |     |
timeout fault signal is asserted. See the Safety
| (set  via  | REG0Bh,  |     | bit[12]),  | the  | IC  enters  | the  |     |     |     |     |     |     |     |     |
| ---------- | -------- | --- | ---------- | ---- | ----------- | ---- | --- | --- | --- | --- | --- | --- | --- | --- |
Timer section on page 31 for more details.
| constant  | current  | charge  |     | (fast  | charge)  | phase.  |     |     |     |     |     |     |     |     |
| --------- | -------- | ------- | --- | ------ | -------- | ------- | --- | --- | --- | --- | --- | --- | --- | --- |
The constant current charge has two different
charge modes:
|                  |     |     |     |     |     |                     |     |     |     |     |     |     |     | 29  |
| ---------------- | --- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     |     |     | MonolithicPower.com |     |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
Automatic Recharge  junction  temperature  regulation  threshold  can
When the battery is fully charged and charging  be set via REG0Fh, bits[14:12].
is terminated, the battery may be discharged  Buck,  Buck-Boost,  and  Boost  Mode
due to system consumption or self-discharge.
Transitions
When the battery voltage is discharged below
The MP2760 always monitors the input voltage
| the  configurable  |     | recharge  |     | threshold,  |     | the  IC  |     |     |     |     |     |
| ------------------ | --- | --------- | --- | ----------- | --- | -------- | --- | --- | --- | --- | --- |
and system voltage. The device automatically
| automatically  |     | starts  | a   | new  charging  |     | cycle  |     |     |     |     |     |
| -------------- | --- | ------- | --- | -------------- | --- | ------ | --- | --- | --- | --- | --- |
switches between different modes according to
without needing to manually re-start a charging
|            |      |        |        |             |      |        | V IN  and V | SYS  (see Figure 9).   |     |     |     |
| ---------- | ---- | ------ | ------ | ----------- | ---- | ------ | ----------- | ---------------------- | --- | --- | --- |
| cycle  if  | the  | input  | power  | is  valid.  | The  | timer  |             |                        |     |     |     |
resets  when  the  automatic  recharge  cycle  When V  > 90% x V , the MP2760 transitions
|          |     |     |     |     |     |     |                                      | IN  | SYS |     |     |
| -------- | --- | --- | --- | --- | --- | --- | ------------------------------------ | --- | --- | --- | --- |
| begins.  |     |     |     |     |     |     | from boost mode to buck-boost mode.  |     |     |     |     |
A new charge cycle can start when all of the  When V IN  <75% x V SYS , the MP2760 transitions
following conditions are valid:  from buck-boost mode to boost mode.
•  The input power is plugged back in.   When  V   <  120%  x  V ,  the  MP2760
|     |     |     |     |     |     |     |     | IN  |     | SYS |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
transitions from buck mode to buck-boost mode.
| •  Battery  |     | charging  | is  | enabled  |     | by  the  |       |              |     |           |         |
| ----------- | --- | --------- | --- | -------- | --- | -------- | ----- | ------------ | --- | --------- | ------- |
| I2C/SMBus.  |     |           |     |          |     |          | When  | V   >  135%  | x   | V ,  the  | MP2760  |
|             |     |           |     |          |     |          |       | IN           |     | SYS       |         |
transitions from buck-boost mode to buck mode.
•  No thermistor fault has occurred.
•  No safety timer fault has occurred.
|     |     |     |     |     |     |     |     | B u c k |     |     | B u c k |
| --- | --- | --- | --- | --- | --- | --- | --- | ------- | --- | --- | ------- |
•  No  battery  over-voltage  condition  has  V IN  R is in g
occurred.
V  x  1 3 5 %
S YS
| •  The BATFET is not forced to turn off.  |     |     |     |     |     |     | V  x  1 2 | 0 % |     |     |     |
| ----------------------------------------- | --- | --- | --- | --- | --- | --- | --------- | --- | --- | --- | --- |
S YS
|                                                 |      |          |           |          |     |           |     | B u c k -B o o | s t | B u | c k -B o o s t |
| ----------------------------------------------- | ---- | -------- | --------- | -------- | --- | --------- | --- | -------------- | --- | --- | -------------- |
| This means that re-plugging the input power or  |      |          |           |          |     |           | V   | S Y S          |     |     |                |
| toggling                                        | the  | battery  | charging  | control  |     | bit  can  |     |                |     |     |                |
V  x  9 0 %
| restart  | a  charge  |     | cycle  | without  | any  | fault  | S YS |     |     |     |     |
| -------- | ---------- | --- | ------ | -------- | ---- | ------ | ---- | --- | --- | --- | --- |
V  x  7 5 %
S YS
occurring. The new charge cycle can start with
|                           |     |     |     |     |     |     |     | B o o s t |     |     | B o o s t |
| ------------------------- | --- | --- | --- | --- | --- | --- | --- | --------- | --- | --- | --------- |
| any phase, depending on V |     |     |     | .   |     |     |     |           |     |     |           |
BATT
|     |     |     |     |     |     |     |     |     |     | V  F a llin g |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ------------- | --- |
IN
Battery Over-Voltage Protection (OVP)

The IC provides battery over-voltage protection
Figure 9: Mode Transition Threshold
| (OVP).  | If  the  | battery  |     | voltage  | exceeds  | the  |     |     |     |     |     |
| ------- | -------- | -------- | --- | -------- | -------- | ---- | --- | --- | --- | --- | --- |
battery  over-voltage  threshold  (230mV  above  Pulse-Skip Mode (PSM)
the battery regulation voltage per cell), charging  The  MP2760  has  PSM  control  to  improve
is disabled. Battery OVP has a 30ms deglitch
|        |     |     |     |     |     |     | efficiency                                 | under  | light  loads.  | In  PSM,  | a  great  |
| ------ | --- | --- | --- | --- | --- | --- | ------------------------------------------ | ------ | -------------- | --------- | --------- |
| time.  |     |     |     |     |     |     | pulse width is skipped for lighter loads.  |        |                |           |           |
Under this condition, the BATFET turns off and  Cycle-by-Cycle MOSFET Current Limit
| V  is regulated at V |     |     |     |  + V | .   |     |     |     |     |     |     |
| -------------------- | --- | --- | --- | ---- | --- | --- | --- | --- | --- | --- | --- |
SYS TRACK BATT_REG The  MP2760  senses  the  high-side  MOSFET
Junction Thermal Regulation  (HS-FET) and the low-side (LS-FET) currents
|               |     |             |     |               |     |           | during  | loop  control,  | and  | provides  | a  valley  |
| ------------- | --- | ----------- | --- | ------------- | --- | --------- | ------- | --------------- | ---- | --------- | ---------- |
| The  thermal  |     | regulation  |     | loop  always  |     | monitors  |         |                 |      |           |            |
the internal junction temperature of the IC. If the  current limit in buck mode and a peak current
limit in boost mode in each switching cycle. In
| internal  | junction  | temperature  |     |     | exceeds  | the  |              |      |               |       |             |
| --------- | --------- | ------------ | --- | --- | -------- | ---- | ------------ | ---- | ------------- | ----- | ----------- |
|           |           |              |     |     |          |      | buck  mode,  | the  | next  period  | does  | not  start  |
temperature limit, the charge current is reduced
|            |             |           |      |              |     |          | before                  | the  inductor  | current                   | (I )  drops  | to  the  |
| ---------- | ----------- | --------- | ---- | ------------ | --- | -------- | ----------------------- | -------------- | ------------------------- | ------------ | -------- |
| to  keep   | the         | junction  |      | temperature  |     | at  the  |                         |                |                           | L            |          |
|            |             |           |      |              |     |          | valley current limit. I |                |  rises with a minimum on  |              |          |
| regulated  | threshold.  |           | The  | multiple     |     | thermal  |                         |                | L                         |              |          |
time, so the device may fold back the frequency
regulation thresholds (from 80°C to 120°C) help
when a valley current limit is triggered.
| the  system      |     | design          |     | meet           | the  | thermal             |     |     |     |     |     |
| ---------------- | --- | --------------- | --- | -------------- | ---- | ------------------- | --- | --- | --- | --- | --- |
| requirements     |     | for  different  |     | applications.  |      | The                 |     |     |     |     |     |
|                  |     |                 |     |                |      |                     |     |     |     |     | 30  |
| MP2760 Rev. 1.2  |     |                 |     |                |      | MonolithicPower.com |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
System Over-Voltage Protection (OVP)  (CC/CV)  timer  to  prevent  extended  charging
The MP2760 has both over-voltage (OV) and  cycles due to abnormal battery conditions. The
|                |     |             |     |        |      |         |     | total  safety  | timer  |     | for  linear  |     | charge  | (including  |     |
| -------------- | --- | ----------- | --- | ------ | ---- | ------- | --- | -------------- | ------ | --- | ------------ | --- | ------- | ----------- | --- |
| under-voltage  |     | protection  |     | (UVP)  | for  | system  |     |                |        |     |              |     |         |             |     |
voltage regulation.   trickle  charge,  pre-charge,  and  linear  CC
charge) is 2 hours when the battery voltage is
| When V |     |  > V   |  (configurable via REG11h,  |     |     |     |     |         |             |     |     |     |     |     |     |
| ------ | --- | ------ | --------------------------- | --- | --- | --- | --- | ------- | ----------- | --- | --- | --- | --- | --- | --- |
|        | SYS | SYS_OV |                             |     |     |     |     | below V | SYS_REG_MIN | .   |     |     |     |     |     |
bits[14:13]), the PWM is disabled, and a system
The switching CC/CV charge safety timer starts
| OV           | fault  | is  reported  |                     | in  the   | status  | and   | fault  |            |          |      |         |      |            |     |       |
| ------------ | ------ | ------------- | ------------------- | --------- | ------- | ----- | ------ | ---------- | -------- | ---- | ------- | ---- | ---------- | --- | ----- |
|              |        |               |                     |           |         |       |        | when  the  | battery  |      | enters  | the  | switching  |     | CC    |
| register.    |        | The  device   |                     | recovers  | when    | V SYS |   is   |            |          |      |         |      |            |     |       |
|              |        |               |                     |           |         |       |        | charging   | phase.   | The  | user    | can  | configure  |     | this  |
| lower than V |        |               |  by a hysteresis.   |           |         |       |        |            |          |      |         |      |            |     |       |
SYS_OV
timer via REG12h, bits[12:11].
System Short-Circuit Protection (SCP)
Both safety timers can be disabled via REG12h,
| When  | the  | system  | voltage  | is  | below  | the  | SYS  |           |              |     |        |       |      |          |     |
| ----- | ---- | ------- | -------- | --- | ------ | ---- | ---- | --------- | ------------ | --- | ------ | ----- | ---- | -------- | --- |
|       |      |         |          |     |        |      |      | bit[13].  | The  safety  |     | timer  | does  | not  | operate  | in  |
under-voltage threshold for 10ms, the switcher
source mode.
stops and automatically recovers to the starting
point after 375ms. In addition to the 375ms off  The safety timer is reset at the beginning of a
time,  the  MP2760  always  has  a  30ms  delay  new charging cycle. The following actions can
between when the switcher is enabled and the  also restart the safety timer:
PWM begins operating.
|     |     |     |     |     |     |     |     | •  Automatic  |     | recharge  |     | (reset  | when  | charging  |     |
| --- | --- | --- | --- | --- | --- | --- | --- | ------------- | --- | --------- | --- | ------- | ----- | --------- | --- |
ADC Conversion and Multiplexer  ends,  restarts  when  the  recharge  cycle
begins)
The MP2760 integrates a 10-bit SAR analog-to-
| digital  | converter  |              | (ADC)  | with      | 50kSPS.  | A        | 10- |            |         |     |           |     |         |     |       |
| -------- | ---------- | ------------ | ------ | --------- | -------- | -------- | --- | ---------- | ------- | --- | --------- | --- | ------- | --- | ----- |
|          |            |              |        |           |          |          |     | •  Charge  | enable  |     | toggling  |     | (reset  |     | when  |
| channel  |            | multiplexer  |        | measures  |          | certain  |     |            |         |     |           |     |         |     |       |
charging is disabled, restarts when charging
| parameters (see Table 4).  |     |     |     |     |     |     |     | is enabled)  |     |     |     |     |     |     |     |
| -------------------------- | --- | --- | --- | --- | --- | --- | --- | ------------ | --- | --- | --- | --- | --- | --- | --- |
Table 4: ADC Channels
•  Input power toggling (reset if input UVP or
|     | Sink Mode  |     |     | Source Mode  |     |     |     |     |     |     |     |     |     |     |     |
| --- | ---------- | --- | --- | ------------ | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
OVP occurs)
| • Input voltage  |     |     |     | •  Output voltage at the  |     |     |     |     |     |     |     |     |     |     |     |
| ---------------- | --- | --- | --- | ------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
• Input current  IN pin  •  USB  suspend  mode  toggling  (reset  when
the converter is disabled, restarts when the
| • System voltage   |     |     |     | •  Output current at the  |     |     |     |                        |     |     |     |     |     |     |     |
| ------------------ | --- | --- | --- | ------------------------- | --- | --- | --- | ---------------------- | --- | --- | --- | --- | --- | --- | --- |
| • Battery voltage  |     |     |     | IN pin                    |     |     |     | converter is enabled)  |     |     |     |     |     |     |     |
•  System voltage
• Charge current
•  Safety timer toggling (reset when the timer
| • Battery temperature  |     |     |     | •  Battery voltage    |     |     |     |                |     |           |     |       |      |        |     |
| ---------------------- | --- | --- | --- | --------------------- | --- | --- | --- | -------------- | --- | --------- | --- | ----- | ---- | ------ | --- |
|                        |     |     |     |                       |     |     |     | is  disabled,  |     | restarts  |     | when  | the  | timer  | is  |
| (NTC pin voltage       |     |     |     | •  Battery discharge  |     |     |     |                |     |           |     |       |      |        |     |
enabled again)
| ratio)                  |     |     |     | current                  |     |     |     |             |           |     |           |     |         |     |         |
| ----------------------- | --- | --- | --- | ------------------------ | --- | --- | --- | ----------- | --------- | --- | --------- | --- | ------- | --- | ------- |
| • TS pin voltage ratio  |     |     |     | •  Battery temperature.  |     |     |     |             |           |     |           |     |         |     |         |
|                         |     |     |     |                          |     |     |     | •  Thermal  | shutdown  |     | recovery  |     | (reset  |     | during  |
•  TS pin voltage ratio
• Chip junction  thermal  shutdown,  restarts  during  thermal
| temperature  |     |     |     | •  Chip junction  |     |     |     |     |     |     |     |     |     |     |     |
| ------------ | --- | --- | --- | ----------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
shutdown recovery)
temperature
|     |     |     |     |     |     |     |     | The  IC  | automatically  |     | suspends  |     |     | the  timer  | if  |
| --- | --- | --- | --- | --- | --- | --- | --- | -------- | -------------- | --- | --------- | --- | --- | ----------- | --- |
There are two conversion modes for the ADC.
either of the following situations occurs:
The first is continuous mode, while the second
is  one-shot  mode.  In  continuous  mode,  the  •  Battery supplement mode is initiated
| ADC  | keeps  | running  | and  | each  | parameter  |     | is  |     |     |     |     |     |     |     |     |
| ---- | ------ | -------- | ---- | ----- | ---------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
•  An NTC hot or cold fault occurs
| converted  |     | to  a  digital  |     | value  | every  | 370µs.  | In  |     |     |     |     |     |     |     |     |
| ---------- | --- | --------------- | --- | ------ | ------ | ------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
one-shot mode, the ADC only converts values  The IC automatically extends remaining timer
once after it is enabled, then the ADC turns off  duration by two times the original duration if any
of the below situations occur:
automatically to save power. To use one-shot
mode, source mode must be disabled, and only
•  The input current limit is reached but the
the battery can be connected.
device does not enter battery supplement
| Safety Timer  |     |     |     |     |     |     |     | mode  |     |     |     |     |     |     |     |
| ------------- | --- | --- | --- | --- | --- | --- | --- | ----- | --- | --- | --- | --- | --- | --- | --- |
The IC provides both a linear charger timer and
| switching        |     | constant  | current  |     | constant  | voltage  |                     |     |     |     |     |     |     |     |     |
| ---------------- | --- | --------- | -------- | --- | --------- | -------- | ------------------- | --- | --- | --- | --- | --- | --- | --- | --- |
|                  |     |           |          |     |           |          |                     |     |     |     |     |     |     |     | 31  |
| MP2760 Rev. 1.2  |     |           |          |     |           |          | MonolithicPower.com |     |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
•  The input voltage limit is reached but the  Where  R1  is  the  resistance  at  the  absolute
device does not enter battery supplement  temperature (T1), R2 is the resistance at the
| mode  |     |     |     |     |     | absolute temperature (T2), and β is a constant  |     |     |     |     |     |     |
| ----- | --- | --- | --- | --- | --- | ----------------------------------------------- | --- | --- | --- | --- | --- | --- |
that depends on the material of the thermistor.
•  There is a thermal loop but the device does
|     |     |     |     |     |     | The  | MP2760  | continuously  |     | monitors  |     | the  |
| --- | --- | --- | --- | --- | --- | ---- | ------- | ------------- | --- | --------- | --- | ---- |
not enter battery supplement mode
battery’s temperature by measuring the voltage
| Once  the  | IC  resolves  |     | the  above  | events,  | the  |     |     |     |     |     |     |     |
| ---------- | ------------- | --- | ----------- | -------- | ---- | --- | --- | --- | --- | --- | --- | --- |
at the NTC pin. This voltage is determined by
| timer  returns  | to  | its  standard  |     | duration.  | This  |     |     |     |     |     |     |     |
| --------------- | --- | -------------- | --- | ---------- | ----- | --- | --- | --- | --- | --- | --- | --- |
the resistor divider, which a ratio that is created
function can be disabled via REG12h, bit[10].
|                 |     |     |     |     |     | by  the  | NTC  | thermistor’s  |     | different  | resistances  |     |
| --------------- | --- | --- | --- | --- | --- | -------- | ---- | ------------- | --- | ---------- | ------------ | --- |
| Watchdog Timer  |     |     |     |     |     | under    | the  | battery’s     |     | different  | ambient      |     |
The  MP2760  has  a  watchdog  timer  that  temperatures (see Figure 10).
monitors the I2C interface. If the watchdog timer
VNT
| is enabled, the host must periodically reset the  |     |     |     |     |     |     |     | C   |     |     |     |     |
| ------------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
RT1
waterdog timer bit before the watchdog timer
|                                                  |     |     |     |     |     |     | NTC | Cold |     | Cool |            | NTC  |
| ------------------------------------------------ | --- | --- | --- | --- | --- | --- | --- | ---- | --- | ---- | ---------- | ---- |
| expires. If the watchdog timer expires, certain  |     |     |     |     |     |     |     |      |     |      | Protection |      |
RT2
registers are reset to their default values. See
|                |      |           |     |       |         |     |     | Hot | Warm |     |     |     |
| -------------- | ---- | --------- | --- | ----- | ------- | --- | --- | --- | ---- | --- | --- | --- |
| the  Register  | Map  | starting  | on  | page  | 40  to  |     |     |     |      |     |     |     |
RNTC
| determine  | which  | registers  | are  | reset  | after  the  | 103AT-2 |     |     |     |     |     |     |
| ---------- | ------ | ---------- | ---- | ------ | ----------- | ------- | --- | --- | --- | --- | --- | --- |

watchdog timer expires.
Figure 10: NTC Protection Circuit
The following actions reset the watchdog timer
The MP2760 internally sets a pre-determined
and force the IC to recover from watchdog timer
|     |     |     |     |     |     | upper and lower bound  |     |     | for this range. If the  |     |     |     |
| --- | --- | --- | --- | --- | --- | ---------------------- | --- | --- | ----------------------- | --- | --- | --- |
faults:
voltage at the NTC pin goes out of this range,
•  Write to the watchdog timer reset bit  the temperature is outside a safe operating limit.
|           |          |         |          |     |           | Then  | charging  | ends  | until  | the  | operating  |     |
| --------- | -------- | ------- | -------- | --- | --------- | ----- | --------- | ----- | ------ | ---- | ---------- | --- |
| •  Write  | to  the  | charge  | current  |     | register  |       |           |       |        |      |            |     |
temperature returns to the safe range.
(REG14h)
To satisfy JEITA requirements, the MP2760 has
| •  Write  | to  the  | charge  | voltage  |     | register.  |                    |     |              |     |      |       |          |
| --------- | -------- | ------- | -------- | --- | ---------- | ------------------ | --- | ------------ | --- | ---- | ----- | -------- |
|           |          |         |          |     |            | four  temperature  |     | thresholds:  |     | the  | cold  | battery  |
(REG15h)
|     |     |     |     |     |     | threshold  | (0°C  | by  | default),  | the  | cool  | battery  |
| --- | --- | --- | --- | --- | --- | ---------- | ----- | --- | ---------- | ---- | ----- | -------- |
The  watchdog  timer  can  be  disabled  via  threshold (10°C by default), the warm battery
REG12h, bits[8:7].  threshold (45°C by default), and the hot battery
threshold (60°C by default).
Battery Temperature Monitoring via the NTC
| Thermistor  |     |     |     |     |     | For a given NTC thermistor, these temperatures  |     |     |     |     |         |     |
| ----------- | --- | --- | --- | --- | --- | ----------------------------------------------- | --- | --- | --- | --- | ------- | --- |
|             |     |     |     |     |     | correspond to the V                             |     |     | , V | , V | , and V |     |
Thermally  sensitive  resistors  are  generally  COLD COOL WARM HOT
called  thermistors.  Negative  temperature  thresholds.  which  can  be  configured  via
|     |     |     |     |     |     | REG0Dh, bits[7:0]. When V |     |     |     |  < V |  or V |  >  |
| --- | --- | --- | --- | --- | --- | ------------------------- | --- | --- | --- | ---- | ----- | --- |
coefficient  (NTC)  thermistors  are  also  called  NTC HOT NTC
thermistors.  Depending  on  the  manufacturing  V ,  charging  is  suspended  and  the  timers
COLD
|                                                 |     |     |     |     |     | are suspended. When V |     |     |     |  < V |  < V |  or  |
| ----------------------------------------------- | --- | --- | --- | --- | --- | --------------------- | --- | --- | --- | ---- | ---- | ---- |
| method and the structure, there are many types  |     |     |     |     |     |                       |     |     | HOT | NTC  | WARM |      |
of  thermistors  for  various  purposes.  Unless  when  V   <  V   <  V ,  the  charging
|            |             |      |             |     |             |           | COOL | NTC |             | COLD |          |     |
| ---------- | ----------- | ---- | ----------- | --- | ----------- | --------- | ---- | --- | ----------- | ---- | -------- | --- |
|            |             |      |             |     |             | behavior  | can  | be  | configured  | via  | REG0Ch,  |     |
| otherwise  | specified,  | the  | thermistor  |     | resistance  |           |      |     |             |      |          |     |
values are classified at a standard temperature  bits[14:4].  Figure  11  on  page  33  shows  the
JEITA control profile.
of about 25°C. The resistance of a thermistor is
a function of its absolute temperature.
For more details, refer to the datasheet of the
| thermistor  | to  determine  |     | how  | resistance  | and  |     |     |     |     |     |     |     |
| ----------- | -------------- | --- | ---- | ----------- | ---- | --- | --- | --- | --- | --- | --- | --- |
absolute temperature are related. An example
can be calculated with Equation (1):
|                    |     |     |           (1)  |     |                     |     |     |     |     |     |     |     |
| ------------------ | --- | --- | -------------- | --- | ------------------- | --- | --- | --- | --- | --- | --- | --- |
|                    |     |     |                |     |                     |     |     |     |     |     |     | 32  |
| MP2760 Rev. 1.2    |     |     |                |     | MonolithicPower.com |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
|     |     |     |       |                  |                  |     |     | the  input  | current  | limit  | drops    | to    | 500mA  | with  |
| --- | --- | --- | ----- | ---------------- | ---------------- | --- | --- | ----------- | -------- | ------ | -------- | ----- | ------ | ----- |
|     |     |     | M a x | im u m  C h a rg | e  C u rre n t 1 | C   |     |             |          |        |          |       |        |       |
|     |     |     |       |                  |                  |     |     | 50mA/step   | every    |        | 62.5ms.  | When  | the    | IC    |
recovers from a TS fault, the input current limit
1/2C
|     |     |     |     |     |     |     |     | rises  to  | the  set  | value  | with  | 50mA/step  |     | every  |
| --- | --- | --- | --- | --- | --- | --- | --- | ---------- | --------- | ------ | ----- | ---------- | --- | ------ |
1/4C
62.5ms.
1/8C
M a x im u m  C h a rg e  V o lta g e : 4 .2 5 V When TS is configured to sense the BATFET
|     |        |     | (4 .2 | V  T y p ic a l) |        |       |     |                           |           |     |               |                  |               |     |
| --- | ------ | --- | ----- | ---------------- | ------ | ----- | --- | ------------------------- | --------- | --- | ------------- | ---------------- | ------------- | --- |
|     |        |     |       |                  |        |       |     | temperature, and V        |           |     |  < V          |                  | , the IC      |     |
|     |        |     |       |                  |        |       |     |                           |           |     | BATT          | SYS_REG_MIN      |               |     |
|     |        |     |       |                  |        |       |     | reduces                   | charging  |     | current       |                  | if  BATFET    |     |
|     |        |     | 20m   | V /C ell         |        |       |     |                           |           |     |               |                  |               |     |
|     |        |     |       |  to              |        |       |     | temperature reaches the V |           |     |               |  threshold. The  |               |     |
|     |        |     | 640m  | V /C ell         |        |       |     |                           |           |     | TS_HOT        |                  |               |     |
|     |        |     |       |                  |        |       |     | INT  signal               | asserts   |     | to  indicate  |                  | the  thermal  |     |
|     | C o ld | C o | o l   | N o rm a l       | W a rm | H o t |     |                           |           |     |               |                  |               |     |
|     |        |     |       |                  |        |       |     | regulation,               | though    |     | the  INT      | signal           | can           | be  |
masked via REG18h.
|     |     | T 1     | T 2       | T 3     | T 4       | T 5ºC    |     |     |     |     |     |     |     |     |
| --- | --- | ------- | --------- | ------- | --------- | -------- | --- | --- | --- | --- | --- | --- | --- | --- |
|     |     | (0 ºC ) | (1 0 ºC ) | (4 5 ºC | ) (5 0 ºC | ) (6 0 ) |     |     |     |     |     |     |     |     |
IMON Function
Figure 11: JEITA Control Profile
When the IMON function is enabled, the IMON
| The  | MP2760  |     | also  | monitors  |     | the  battery  |     |     |     |     |     |     |     |     |
| ---- | ------- | --- | ----- | --------- | --- | ------------- | --- | --- | --- | --- | --- | --- | --- | --- |
pin indicates the real-time battery current with a
| temperature  |     |     | in  source  | mode.  |     | If  the  NTC  |     |     |     |     |     |     |     |     |
| ------------ | --- | --- | ----------- | ------ | --- | ------------- | --- | --- | --- | --- | --- | --- | --- | --- |
gain of 0.1V/A in charge mode and 0.1V/A in
| function  |     | is  | enabled,  | an  | interrupt  | (INT)  | is  |     |     |     |     |     |     |     |
| --------- | --- | --- | --------- | --- | ---------- | ------ | --- | --- | --- | --- | --- | --- | --- | --- |
source mode.
| asserted  |             | if  the  | battery  | temperature  |     | is  below  |     |                   |               |     |           |     |                |     |
| --------- | ----------- | -------- | -------- | ------------ | --- | ---------- | --- | ----------------- | ------------- | --- | --------- | --- | -------------- | --- |
| V         |  or above V |          | .        |              |     |            |     | Thermal Shutdown  |               |     |           |     |                |     |
| HOT       |             |          | COLD     |              |     |            |     |                   |               |     |           |     |                |     |
|           |             |          |          |              |     |            |     | The  IC           | continuously  |     | monitors  |     | the  internal  |     |
NTC Floating Detection
|                                     |     |     |     |     |     |        |     | junction                                       | temperature  |     | to  | maximize  |     | power  |
| ----------------------------------- | --- | --- | --- | --- | --- | ------ | --- | ---------------------------------------------- | ------------ | --- | --- | --------- | --- | ------ |
| If the NTC voltage exceeds 95% of V |     |     |     |     |     | , the  |     |                                                |              |     |     |           |     |        |
|                                     |     |     |     |     |     | VNTC   |     | delivery and avoid overheating the chip. When  |              |     |     |           |     |        |
NTC pin is detected as floating, and an INT
|          |     |          |                |     |         |            |     | the  junction  | temperature  |        | reaches  |      | 150°C,     | the  |
| -------- | --- | -------- | -------------- | --- | ------- | ---------- | --- | -------------- | ------------ | ------ | -------- | ---- | ---------- | ---- |
| asserts  |     | to  the  | corresponding  |     | status  | register.  |     |                |              |        |          |      |            |      |
|          |     |          |                |     |         |            |     | PWM            | converter    | shuts  | down.    | The  | converter  |      |
When the NTC is floating, BGATE turns off the
|           |     |          |      |      |         |          |     | does  | not  resume  |     | normal  | operation  | until  | the  |
| --------- | --- | -------- | ---- | ---- | ------- | -------- | --- | ----- | ------------ | --- | ------- | ---------- | ------ | ---- |
| external  |     | BATFET,  | and  | the  | system  | voltage  | is  |       |              |     |         |            |        |      |
junction temperature drops below 120°C.
| regulated to V |     |     |          |  + V  | .   |     |     |     |     |     |     |     |     |     |
| -------------- | --- | --- | -------- | ----- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|                |     |     | BATT_REG | TRACK |     |     |     |     |     |     |     |     |     |     |
Host Mode and Default Mode
Battery Missing Detection
The IC is a host-controlled device. After power-
| The  | MP2760  |     | counts  | how  | often  | charging  |     |     |     |     |     |     |     |     |
| ---- | ------- | --- | ------- | ---- | ------ | --------- | --- | --- | --- | --- | --- | --- | --- | --- |
on reset (POR), the IC starts in the watchdog
| terminates  |     | every  | 10s.  | If  | charging  | terminates  |     |     |     |     |     |     |     |     |
| ----------- | --- | ------ | ----- | --- | --------- | ----------- | --- | --- | --- | --- | --- | --- | --- | --- |
timer expiration state or in its default mode. In
| more  | than  | three  | times  | in  | 10s,  | the  MP2760  |     |     |     |     |     |     |     |     |
| ----- | ----- | ------ | ------ | --- | ----- | ------------ | --- | --- | --- | --- | --- | --- | --- | --- |
this scenario, all the registers are under their
reports that the battery is missing in the status
default settings.
register and initiates an INT signal.
Any write to the IC transits it to host mode, then
TS/IMON Pin Function
all the device parameters can be configured by
The MP2760 has a TS/IMON pin that monitors  the host. To keep the device in host mode, the
| either  |     | the  | temperature  |     | or  current.  | When  |     |     |     |     |     |     |     |     |
| ------- | --- | ---- | ------------ | --- | ------------- | ----- | --- | --- | --- | --- | --- | --- | --- | --- |
host has to reset the watchdog timer regularly
REG10h, bit[12] = 0, this pin is configured for  by  writing  1  to  REG12h,  bit[9]  before  the
| temperature  |     |     | monitoring  | (TS).  | When  | REG10h,  |     |           |        |           |       |      |           |     |
| ------------ | --- | --- | ----------- | ------ | ----- | -------- | --- | --------- | ------ | --------- | ----- | ---- | --------- | --- |
|              |     |     |             |        |       |          |     | watchdog  | timer  | expires.  | Once  | the  | watchdog  |     |
bit[12]  =  1,  this  pin  is  used  for  current  timer  expires,  the  IC  goes  back  to  a  default
monitoring (IMON).
mode.
Temperature-Sense (TS) Function
|                                              |     |     |     |     |     |     |     | Impedance  | Compensation  |     |     | to  | Accelerate  |     |
| -------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | ---------- | ------------- | --- | --- | --- | ----------- | --- |
| When the temperature-sense (TS) function is  |     |     |     |     |     |     |     | Charging   |               |     |     |     |             |     |
enabled,  the  TS  pin  can  sense  either  the  During the entire charging cycle, the constant
external BATFET temperature or the input USB
voltage charging stage occupies larger ratios.
connector temperature via REG0Dh, bit[14].  To accelerate the charging cycle ensure that
the device stays in the constant current charge
When the TS pin is configured to sense the
stage for as long as possible.
| input  | connector  |     | temperature,  |     | and  | the  V |     |     |     |     |     |     |     |     |
| ------ | ---------- | --- | ------------- | --- | ---- | ------ | --- | --- | --- | --- | --- | --- | --- | --- |
TS_HOT
threshold (configured via REG0Dh, bits[12:10])
is reached, an INT signal asserts to indicate
that a TS fault has occurred. In charging mode,
|                  |     |     |     |     |     |     |                     |     |     |     |     |     |     | 33  |
| ---------------- | --- | --- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     |     |     |     | MonolithicPower.com |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
The IC compensates for the battery’s intrinsic  Output  Over-Voltage  Protection  (OVP)  in
resistance  by  adjusting  the  battery  regulation  Source Mode
| voltage  | according  |     | to  | the  charge  | current  | and  |              |     |           |     |         |     |               |     |
| -------- | ---------- | --- | --- | ------------ | -------- | ---- | ------------ | --- | --------- | --- | ------- | --- | ------------- | --- |
|          |            |     |     |              |          |      | The  MP2760  |     | features  |     | output  |     | over-voltage  |     |
internal  resistance.  In  addition,  a  maximum  protection  (OVP)  in  source  mode.  The  IC
| allowed regulated voltage (V |     |     |     |     | ) is also set  |     |                                                 |     |     |     |     |     |     |     |
| ---------------------------- | --- | --- | --- | --- | -------------- | --- | ----------------------------------------------- | --- | --- | --- | --- | --- | --- | --- |
|                              |     |     |     |     | CLAMP          |     | continuously monitors the voltage at IN pin in  |     |     |     |     |     |     |     |
for  safe  operation.  V BATT_REG_ACT   can  be  source mode. If V  > V , the PWM is
|     |     |     |     |     |     |     |     |     |     | IN  | IN_SRC_OV |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --------- | --- | --- | --- |
estimated with Equation (2):
disabled, and an output OVP fault is asserted in
|     |     |     |      |         |      |              | the  status  |     | and  | fault  | registers.  |     | The  | PWM  |
| --- | --- | --- | ---- | ------- | ---- | ------------ | ------------ | --- | ---- | ------ | ----------- | --- | ---- | ---- |
| V   |  =  |  V  | +  M | in  ( V | , IC |  x  R ) (2)  |              |     |      |        |             |     |      |      |
B A T T _R E G _A C T B A T T _R E G C LA M P H G _A C T B A T T recovers when V  drops below V  by a
|     |     |     |     |     |     |     |     |     | IN  |     |     |     | IN_SRC_OV |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --------- | --- |
hysteresis.
| Where       | V BATT_REG_ACT |           |     | is       | the  real  | battery  |         |                |     |     |             |     |        |     |
| ----------- | -------------- | --------- | --- | -------- | ---------- | -------- | ------- | -------------- | --- | --- | ----------- | --- | ------ | --- |
| regulation  |                | voltage,  | V   |          |   is  the  | battery  |         |                |     |     |             |     |        |     |
|             |                |           |     | BATT_REG |            |          | Output  | Short-Circuit  |     |     | Protection  |     | (SCP)  | in  |
regulation voltage set via REG15h, bits[14:4],
Source Mode
I  is the real-time charge current during
CHG_ACT
|                 |       |                         |         |     |          |        | The  IC     | also    | features            |       | output  |        | short-circuit  |          |
| --------------- | ----- | ----------------------- | ------- | --- | -------- | ------ | ----------- | ------- | ------------------- | ----- | ------- | ------ | -------------- | -------- |
| the operation,  |       | and Min uses the lower  |         |     |          | value  |             |         |                     |       |         |        |                |          |
|                 |       |                         |         |     |          |        | protection  | (SCP).  |                     | When  |         | the    | load           | current  |
| between V       |       |  and (I                 |         |     |  x R ).  |        |             |         |                     |       |         |        |                |          |
|                 | CLAMP |                         | CHG_ACT |     | BATT     |        |             |         |                     |       |         |        |                |          |
|                 |       |                         |         |     |          |        | reaches     | the     | IN  output current  |       |         | limit  | in source      |          |
Source Mode Operation  mode (I ), V  starts falling. When V  falls
|     |     |     |     |     |     |     |     | IN_SRC | IAP |     |     |     |     | IAP |
| --- | --- | --- | --- | --- | --- | --- | --- | ------ | --- | --- | --- | --- | --- | --- |
The  MP2760  can  work  in  source  mode  to  below  V   for  more  than  10ms,  the
IN_SRC_UVLO
output UVP fault asserts, and source mode is
supply power to the IN pin from the battery. To
ensure that the battery is not drained, the IC  disabled. V  restarts after 30ms.
|     |     |     |     |     |     |     |     | IAP |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
does not enter this mode if the battery is below
Battery Standby Mode
the configurable low battery threshold. Source
If only the battery is connected and the input
mode can be enabled when REG12h, bit[3] = 1.
source is absent (and source mode is disabled),
| When  | both  | charging  |     | and  | source  | mode  are  |           |      |        |      |      |       |          |     |
| ----- | ----- | --------- | --- | ---- | ------- | ---------- | --------- | ---- | ------ | ---- | ---- | ----- | -------- | --- |
|       |       |           |     |      |         |            | the  VCC  | LDO  | stays  | on.  | The  | IC’s  | maximum  |     |
enabled, source mode takes the higher priority.
|     |     |     |     |     |     |     | quiescent current (I |     |     | ) is 33μA. The low standby  |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | -------------------- | --- | --- | --------------------------- | --- | --- | --- | --- |
Q
In  source  mode,  the  IC  employs  a  fixed- current extends the battery’s running time.
| frequency (500kHz  |     |     | to  | 1.2MHz,  | which  | can  be  |     |     |     |     |     |     |     |     |
| ------------------ | --- | --- | --- | -------- | ------ | -------- | --- | --- | --- | --- | --- | --- | --- | --- |
Battery Under-Voltage Protection (UVP)
| configured)  |     | switching  |     | regulator.  | The  | device  |     |     |     |     |     |     |     |     |
| ------------ | --- | ---------- | --- | ----------- | ---- | ------- | --- | --- | --- | --- | --- | --- | --- | --- |
switches  from  PWM  operation  to  PSM  The  MP2760  has  two-level  battery  under-
|     |     |     |     |     |     |     | voltage  | protection  |     | (UVP).  |     | In  source  |     | mode,  |
| --- | --- | --- | --- | --- | --- | --- | -------- | ----------- | --- | ------- | --- | ----------- | --- | ------ |
operation under light loads. This operation is
similar to system voltage regulation in charge  when V  < V  for 30ms, the MP2760
|     |     |     |     |     |     |     |     | BATT | BATT_LOW |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | ---- | -------- | --- | --- | --- | --- | --- |
generates an INT signal and reports that the
mode.
battery voltage is low. Then the MP2760 turns
| The IN output voltage in source mode (V |     |       |      |     |                  | )      |           |             |     |            |     |      |          |      |
| --------------------------------------- | --- | ----- | ---- | --- | ---------------- | ------ | --------- | ----------- | --- | ---------- | --- | ---- | -------- | ---- |
|                                         |     |       |      |     |                  | IN_SRC | off  the  | buck-boost  |     | converter  |     | and  | latches  | the  |
| is  compliant                           |     | with  | USB  | PD  | specifications,  |        |           |             |     |            |     |      |          |      |
switcher off. Meanwhile, the external BATFET
| including 5V, 9V, 15V, and 20V. V |     |     |     |     |        |  can be  |                                                 |     |     |     |     |     |     |     |
| --------------------------------- | --- | --- | --- | --- | ------ | -------- | ----------------------------------------------- | --- | --- | --- | --- | --- | --- | --- |
|                                   |     |     |     |     | IN_SRC |          | turns on to power the system from the battery.  |     |     |     |     |     |     |     |
set by either the internal DAC or the external
|     |     |     |     |     |     |     | Only  V |   power  |     | on  again  |     | or  re-toggling  |     | the  |
| --- | --- | --- | --- | --- | --- | --- | ------- | -------- | --- | ---------- | --- | ---------------- | --- | ---- |
IN
FB pin. The output current can be configured
SRC_EN bit can reset the latch condition.
via the I2C SMBus (up to 5A with 50mA/step).
|                      |       |     |              |     |          |            | The  MP2760  |        | also  | has   |      | a  battery   |            | UVLO  |
| -------------------- | ----- | --- | ------------ | --- | -------- | ---------- | ------------ | ------ | ----- | ----- | ---- | ------------ | ---------- | ----- |
| Source               | mode  |     | is  enabled  |     | if  the  | following  |              |        |       |       |      |              |            |       |
|                      |       |     |              |     |          |            | threshold.   | When   |       | V     |   <  | 2.45V/cell,  |            | the   |
| conditions are met:  |       |     |              |     |          |            |              |        |       | BATT  |      |              |            |       |
|                      |       |     |              |     |          |            | BATFET       | turns  | off.  | When  |      | V            | >  (2.45V  | +     |
BATT
| •  V |  > V |          |     |     |     |     | 200mV) / cell, there is a 100ms deglitch time  |     |     |     |     |     |     |     |
| ---- | ---- | -------- | --- | --- | --- | --- | ---------------------------------------------- | --- | --- | --- | --- | --- | --- | --- |
| BATT |      | BATT_LOW |     |     |     |     |                                                |     |     |     |     |     |     |     |
before the BATFET turns on.
•  REG12h, bit[3] = 1
SMBus and I2C Compatibility
| To  meet  | the  | PD  | timing  | specification,  |     | V      |                                              |     |     |     |     |     |     |     |
| --------- | ---- | --- | ------- | --------------- | --- | ------ | -------------------------------------------- | --- | --- | --- | --- | --- | --- | --- |
|           |      |     |         |                 |     | IN_SRC | The MP2760 has an SCL/SDA interface that is  |     |     |     |     |     |     |     |
should settle within 275ms in source mode.
|     |     |     |     |     |     |     | compatible  |     | with  | the  | SMBus  | and  | I2C.  | The  |
| --- | --- | --- | --- | --- | --- | --- | ----------- | --- | ----- | ---- | ------ | ---- | ----- | ---- |
In source mode, the DC/DC converter can work  MP2760’s registers are 16 bits, so the device is
in buck mode, boost mode, or buck-boost mode,  compatible with both SMBus and the 16-bit I2C.
| according to the battery voltage and V |     |     |     |     |     | .   |     |     |     |     |     |     |     |     |
| -------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
IN_SRC
|                  |     |     |     |     |     |                     |     |     |     |     |     |     |     | 34  |
| ---------------- | --- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     |     |     | MonolithicPower.com |     |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
| The  system  | management     | bus  (SMBus)  | is  a       |     |     |     |     |     |     |     |
| ------------ | -------------- | ------------- | ----------- | --- | --- | --- | --- | --- | --- | --- |
| two-wire,    | bidirectional  | serial        | interface,  |     |     |     |     |     |     |     |
S D A
consisting of a data line (SDA) and a clock line
C h a n g e  o f
(SCL). The lines are externally pulled to a bus
|                               |     |     |     |       | D a ta |  lin e   | d a ta    |     |     |     |
| ----------------------------- | --- | --- | --- | ----- | ------ | -------- | --------- | --- | --- | --- |
| voltage when they are idle.   |     |     |     | S C L |        | a        | llo w e d |     |     |     |
s ta b le ;
|             |                 |            |         |     | d a ta  v | a lid   |     |     |     |     |
| ----------- | --------------- | ---------- | ------- | --- | --------- | ------- | --- | --- | --- | --- |
| Connecting  | to  the  line,  | a  master  | device  |     |           |         |     |     |     |     |
Figure 13: Data Validity
generates the SCL signal and device address,
then  arranges  the  communication  sequence.  Interrupt to Host (INT)
This is based on the principles of operation of
The IC also has an alert mechanism that can
I2C. The MP2760 interface is an SMBus slave  output an interrupt (INT) signal via the INT pin.
device  that  supports  both  standard  mode  The low-state INT pulse is output for 256μs to
(100kHz) and fast mode (400kHz). The SMBus  notify  the  system  of  operation  changes.  The
address is 0b0001 001x, where x is 0 (write) or  INT  output  is  designed  as  an  open-drain
1 (read). The MP2760 receives control inputs  structure that needs an external pull-up voltage
from  the  master  device,  such  as  a  source in real operation. The INT signal can be
microcontroller  (MCU)  or  a  digital  signal  masked via REG18h and REG19h.
processor.
Address
Start and Stop Commands
To avoid having multiple devices on the same
All transactions begin with a start (S) command  I2C bus with the same address, the MP2760’s
and  are  terminated  by  a  stop  (P)  command.  address  can  be  configured  via  the  one-time
Start and stop commands are always generated  programmable (OTP) memory (OTP address).
by the master. A start command is defined as a
|     |     |     |     | To  support  | multiple  | MP2760  |     | devices  | on  | the  |
| --- | --- | --- | --- | ------------ | --------- | ------- | --- | -------- | --- | ---- |
high-to-low transition on the SDA line while the
|     |     |     |     | same  | I2C/SMBUS  | lines,  | the  | device  |     | OTP  |
| --- | --- | --- | --- | ----- | ---------- | ------- | ---- | ------- | --- | ---- |
SCL is high. A stop command is defined as a
|     |     |     |     | address  | can  be  | adjusted  | via  | the  | REG05h,  |     |
| --- | --- | --- | --- | -------- | -------- | --------- | ---- | ---- | -------- | --- |
low-to-high transition on the SDA while the SCL
bits[6:3].
is high (see Figure 12).
The MP2760 also has a universal address, 5Ch.
Start and stop commands are always generated
When only one MP2760 device is in use, 5Ch
by the master. The bus is considered busy after
|     |     |     |     | or  the  | OTP  address  |     | can  be  | used  | as  | the  |
| --- | --- | --- | --- | -------- | ------------- | --- | -------- | ----- | --- | ---- |
the start command; it is considered free after
communication address.
the stop command.
The OTP address is 7 bits long, followed by the
| SDA |     |     |     | 8th  data  | direction  | bit  | (R/W).  | A  0  | indicates  | a   |
| --- | --- | --- | --- | ---------- | ---------- | ---- | ------- | ----- | ---------- | --- |
transmission (write), and a 1 indicates a request
| SCL   |     |     |       | for  data   | (read).  | REG05h,   | bits[6:3]  |     | can     | be  |
| ----- | --- | --- | ----- | ----------- | -------- | --------- | ---------- | --- | ------- | --- |
| Start |     |     | Stop  |             |          |           |            |     |         |     |
|       |     |     | (P)   | configured  | via      | the  OTP  | memory.    |     | Figure  | 14  |
|  (S)  |     |     |       |             |          |           |            |     |         |     |
Figure 12: Start and Stop Commands  shows the address bit arrangement for the OTP
address and universal address (5Ch).
Data Validity
| For data validity, the data on the SDA must be  |     |     |     | MSB |     |     |     |     | LSB |     |
| ----------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
stable during the high period of the clock. The   Highest 4 Bits
|                                               |     |     |     |     |       |               | 0   | 0   | 1 R/W |     |
| --------------------------------------------- | --- | --- | --- | --- | ----- | ------------- | --- | --- | ----- | --- |
| high or low state of the SDA can only change  |     |     |     |     | (OTP) |               |     |     |       |     |
| when the clock signal on the SCL is low (see  |     |     |     |     |       | Slave Address |     |     |       |     |

Figure 13). One clock pulse is generated for
OTP Address
each data bit transferred.
|     |     |     |     | MSB |     |     |     |     | LSB |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
When the bus is free, both lines are high.
|     |     |     |     |     | 1        0        1       1        1       0       0  |               |     |     | R/W |     |
| --- | --- | --- | --- | --- | ----------------------------------------------------- | ------------- | --- | --- | --- | --- |
|     |     |     |     |     |                                                       | Slave Address |     |     |     |     |
Universal Address (5Ch)
Figure 14: 7-Bit Address
|                  |     |     |                     |     |     |     |     |     |     | 35  |
| ---------------- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
SMBus Alert Response Address (ARA)  Each  byte  has  to  be  followed  by  an
The SMBus alert response address (ARA) is a  acknowledge (ACK) bit, which is generated by
the receiver, to signal to the transmitter that the
special address that can be used by the bus
| host.  |     |     |     |     |     |     |     | byte was successfully received.   |         |     |          |     |            |
| ------ | --- | --- | --- | --- | --- | --- | --- | --------------------------------- | ------- | --- | -------- | --- | ---------- |
|        |     |     |     |     |     |     |     | The  ACK                          | signal  | is  | defined  | as  | when  the  |
If more than one slave-only device is connected
on the bus, and all the INT lines are connected,  transmitter  releases  the  SDA  during  the
|     |     |     |     |     |     |     |     | acknowledge  | clock  | pulse.  | Then  |     | the  receiver  |
| --- | --- | --- | --- | --- | --- | --- | --- | ------------ | ------ | ------- | ----- | --- | -------------- |
a slave-only device can signal to the host that is
pulls SDA low, and SDA stays low during the
wants to talk via INT. The host processes the
period of the ninth clock.
interrupt signal and simultaneously accesses all
INT  devices  through  the  Alert  Response  If SDA is high during the ninth clock, this is
| Address  | (ARA).  |     | Only  | the  devices  | that  | pulled  |     |     |     |     |     |     |     |
| -------- | ------- | --- | ----- | ------------- | ----- | ------- | --- | --- | --- | --- | --- | --- | --- |
defined as the not acknowledge (NACK) signal.
INT low acknowledge the ARA.   The  master  can  then  generate  either  a  stop
The  host  performs  a  modified  receive  byte  condition  to  abort  the  transfer  or  a  repeated
start (Sr) condition to start a new transfer.
operation. The 7-bit device address transmitted
by the slave is placed in the 7 most significant
|     |     |     |     |     |     |     |     | All  clock  | pulses,  | including  |     | the  | acknowledge  |
| --- | --- | --- | --- | --- | --- | --- | --- | ----------- | -------- | ---------- | --- | ---- | ------------ |
bits of the byte. The eighth bit can be a 0 or 1 to
pulse (ninth clock pulse), are generated by the
indicate a write or read, respectively.
master. If the register address is not defined,
The SMBus ARA is 0b0001 100.  the IC sends back NACK and returns to an idle
state.
Byte Format
|     |     |     |     |     |     |     |     | Figure  | 16,  Figure  | 17,  | and  | Figure  | 18  provide  |
| --- | --- | --- | --- | --- | --- | --- | --- | ------- | ------------ | ---- | ---- | ------- | ------------ |
Each byte on the SDA line must be 8 bits long.
examples of different transmissions.
| The  | number  | of  | bytes  | to  be  transmitted  |     | per  |     |     |     |     |     |     |     |
| ---- | ------- | --- | ------ | -------------------- | --- | ---- | --- | --- | --- | --- | --- | --- | --- |
transfer is unrestricted. Data is transferred with
the most significant bit (MSB) first.
|     |     |     |     |     |     |               |                   |     |     | A   | ckn o w le d g | e m e n t    |     |
| --- | --- | --- | --- | --- | --- | ------------- | ----------------- | --- | --- | --- | -------------- | ------------ | --- |
|     |     |     |     |     |     | A ckn o w     | le d g e m e n t  |     |     |     |                |              |     |
|     |     |     |     |     |     | sig n a l fro | m  sla ve         |     |     | sig | n a l fro m    |  re ce ive r |     |
S D A
|     |     |     | M S B |     |     |     |     |     |     |     |     |     |     |
| --- | --- | --- | ----- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
S C L
|     | SRS TeT ApA | R T  o r  | 1   | 2   | 7   | 8   | 9     | 1   | 2   | 8   | 9   |     | SRS TeT OpA P  o r  |
| --- | ----------- | --------- | --- | --- | --- | --- | ----- | --- | --- | --- | --- | --- | ------------------- |
|     | e           | a te d    |     |     |     |     |       |     |     |     |     |     | e a te d            |
|     |             |           |     |     |     |     | A C K |     |     |     | A C | K   |                     |
|     |             | R T       |     |     |     |     |       |     |     |     |     |     | R T                 |
Figure 15: Acknowledge Bit
S D A
S C L
|     |     |     | S ta rt | 1 -7         | 8      | 9   | 1 -8   | 9     | 1 -8   | 9   | S to | p   |     |
| --- | --- | --- | ------- | ------------ | ------ | --- | ------ | ----- | ------ | --- | ---- | --- | --- |
|     |     |     |         | A d d re s s | R /W A | C K | D a ta | A C K | D a ta | A C | K    |     |     |
Figure 16: Byte Format
1 Bit 7 Bits 1 Bit 1 Bit 8 Bits 1 Bit 8 Bits 1 Bit 8 Bits 1 Bit1 Bit
S Slave Address 0 A Register Address A Low Byte Data A High Byte Data A P
From Master to Slave From Slave to Master A = Acknowledge (SDA Low) S = Start P = Stop
Figure 17: Singe Word Write
1 Bit 7 Bits 1 Bit1 Bit 8 Bits 1 Bit1 Bit 7 Bits 1 Bit1 Bit 8 Bits 1 Bit 8 Bits 1 Bit1 Bit
S Slave Address 0 A Register Address A S Slave Address 1 A Low Byte Data A High Byte Data /A P
|     | From Master to Slave |     | A = Acknowledge (SDA Low) |     |     | S = Start |     |     |     |     |     |     |     |
| --- | -------------------- | --- | ------------------------- | --- | --- | --------- | --- | --- | --- | --- | --- | --- | --- |
From Slave to Master /A = Not Acknowledge (SDA High) P = Stop
Figure 18: Single Word Read
|                  |     |     |     |     |     |                     |     |     |     |     |     |     | 36  |
| ---------------- | --- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     |     |     | MonolithicPower.com |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REGISTER MAP (6)
Register
| Register Name  |     | OTP (7)  | R/W  | Description  |
| -------------- | --- | -------- | ---- | ------------ |
Address
| REG05h(6)  | 0x05  | Yes  | R/W  Sets the device address.  |     |
| ---------- | ----- | ---- | ------------------------------ | --- |
REG06h  0x06  Yes  R/W  Sets the minimum input voltage limit in charge mode.
| REG07h  | 0x07  | Yes  | R/W  Sets the minimum system voltage.  |     |
| ------- | ----- | ---- | -------------------------------------- | --- |
REG08h  0x08  Yes  R/W  Sets the input current limit in charge mode.
REG09h  0x09  No  R/W  Sets the output voltage in source mode.
REG0Ah  0x0A  No  R/W  Sets the output current limit in source mode.
Sets the battery low voltage threshold and enables battery
| REG0Bh  | 0x0B  | Yes  | R/W  |     |
| ------- | ----- | ---- | ---- | --- |
discharge current regulation in source mode.
| REG0Ch  | 0x0C  | No   | R/W  Sets the JEITA action.          |     |
| ------- | ----- | ---- | ------------------------------------ | --- |
| REG0Dh  | 0x0D  | Yes  | R/W  Sets temperature protections.   |     |
| REG0Eh  | 0x0E  | Yes  | R/W  Configures register 0.          |     |
| REG0Fh  | 0x0F  | Yes  | R/W  Configures register 1.          |     |
| REG10h  | 0x10  | Yes  | R/W  Configures register 2.          |     |
| REG11h  | 0x11  | Yes  | R/W  Configures register 3.          |     |
| REG12h  | 0x12  | Yes  | R/W  Configures register 4.          |     |
| REG14h  | 0x14  | Yes  | R/W  Sets the charge current         |     |
| REG15h  | 0x15  | Yes  | R/W  Sets the battery-full voltage.  |     |
| REG16h  | 0x16  | No   | R  Status and fault register 0.      |     |
| REG17h  | 0x17  | No   | R  Status and fault register 1.      |     |
| REG18h  | 0x18  | No   | R/W  INT mask setting register 0.    |     |
| REG19h  | 0x19  | No   | R/W  INT mask setting register 1.    |     |
REG22h  0x22  No  R  Returns the internal DAC output of the input current limit.
| REG23h  | 0x23  | No  | R  Returns the ADC input voltage result.  |     |
| ------- | ----- | --- | ----------------------------------------- | --- |
| REG24h  | 0x24  | No  | R  Returns the ADC input current result.  |     |
REG25h  0x25  No  R  Returns the ADC battery voltage per cell result.
| REG26h  | 0x26  | No  | R  Returns the ADC system voltage result.  |     |
| ------- | ----- | --- | ------------------------------------------ | --- |
REG27h  0x27  No  R  Returns the ADC battery charge current result.
REG28h  0x28  No  R  Returns the ADC NTC-sense voltage ratio result.
REG29h  0x29  No  R  Returns the ADC TS-sense voltage ratio result.
REG2Ah  0x2A  No  R  Returns the ADC junction temperature result.
REG2Bh  0x2B  No  R  Returns the ADC battery discharge current result.
REG2Ch  0x2C  No  R  Returns the ADC output voltage result in source mode.
REG2Dh  0x2D  No  R  Returns the ADC output current result in source mode.
Notes:
6)  The default device OTP address is 69h, and the universal address is 5Ch. See the Address section on page 35.
7)  OTP stands for one-time programmable (OTP) memory.

  37
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |
| ---------------- | --- | --- | ------------------- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |
| --- | --- | --- | --------------------------------- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REGISTER MAP (MP2760GVT-000A)
REG05h: Device Address Settings
Reset
| Bits  Name  | Default  | R/W  Description  | Comment  |     |     |
| ----------- | -------- | ----------------- | -------- | --- | --- |
by WTD
| [15:10]  RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| ------------------ | ------- | --------------- | ---------- | --- | --- |
When this bit is set to 0, the watchdog
0: Disabled
9  WD_SET  1  No  R/W  timer is disabled automatically when VIN
1: Enabled
is absent.
Default: 0 (Disabled (I2C))
|             |        | 0: Disabled (I2C)  | To be compliant with SMBus, a 25ms     |     |     |
| ----------- | ------ | ------------------ | -------------------------------------- | --- | --- |
| 8  TLOW_EN  | 0  No  | R                  | timer must release SCL and SDA (reset  |     |     |
1: Enabled (SMBus)
the communication) if the timer expires.
This bit can be configured via the OTP.
| 7  RESERVED  | 1  N   | R  Reserved.  | Reserved.  |     |     |
| ------------ | ------ | ------------- | ---------- | --- | --- |
| 6  ADDR[3]   | 1  No  | R             |            |     |     |
Default: 0b1101
| 5  ADDR[2]  | 1  No  | R    |     |     |     |
| ----------- | ------ | ---- | --- | --- | --- |
These bits determine the highest 4 bits
of the device’s address. These bits can
| 4  ADDR[1]  | 0  No  | R    |     |     |     |
| ----------- | ------ | ---- | --- | --- | --- |
be configurable via the OTP.
| 3  ADDR[0]       | 1  No   | R               |            |     |     |
| ---------------- | ------- | --------------- | ---------- | --- | --- |
| [2:1]  RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| 0  RESERVED      | 1  N/A  | N/A  Reserved.  | Reserved.  |     |     |
REG06h: Input Minimum Voltage Limit Settings
Reset
| Bits  Name  | Default  | R/W  Description  | Comment  |     |     |
| ----------- | -------- | ----------------- | -------- | --- | --- |
by WTD
| [15:8]  RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.       |     |     |
| ----------------- | ------- | --------------- | --------------- | --- | --- |
| 7  VIN_MIN[7]     | 0  Yes  | R/W  10240mV.   |                 |     |     |
| 6  VIN_MIN[6]     | 0  Yes  | R/W  5120mV.    |                 |     |     |
| 5  VIN_MIN[5]     | 1  Yes  | R/W  2560mV.    | Default: 4.56V  |     |     |
Range: Up to 20.4V
| 4  VIN_MIN[4]  | 1  Yes  | R/W  1280mV.  |              |                    |        |
| -------------- | ------- | ------------- | ------------ | ------------------ | ------ |
|                |         |               | These  bits  | set  the  minimum  | input  |
| 3  VIN_MIN[3]  | 1  Yes  | R/W  640mV.   |              |                    |        |
voltage limit. They can be configured
via the OTP.
| 2  VIN_MIN[2]  | 0  Yes  | R/W  320mV.  |     |     |     |
| -------------- | ------- | ------------ | --- | --- | --- |
| 1  VIN_MIN[1]  | 0  Yes  | R/W  160mV.  |     |     |     |
| 0  VIN_MIN[0]  | 1  Yes  | R/W  80mV.   |     |     |     |

  38
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG07h: System Minimum Voltage Settings
Reset by
| Bits  Name  | Default  | R/W  Description  | Comment  |     |     |
| ----------- | -------- | ----------------- | -------- | --- | --- |
WTD
| [15:9]  RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| ----------------- | ------- | --------------- | ---------- | --- | --- |
8  RESERVED  0  N/A  N/A  Internal use only.  Do not change this bit’s value.
7  RESERVED  0  N/A  N/A  Internal use only.  Do not change this bit’s value.
| 6  VSYS_MIN[6]  | 0  Yes  | R/W  12800mV.  |     |     |     |
| --------------- | ------- | -------------- | --- | --- | --- |
Default: 6.4V (for 2 cells)
| 5  VSYS_MIN[5]  | 1  Yes  | R/W  6400mV.  |     |     |     |
| --------------- | ------- | ------------- | --- | --- | --- |
Range: Up to 25.4V
| 4  VSYS_MIN[4]  | 0  Yes  | R/W  3200mV.  |     |     |     |
| --------------- | ------- | ------------- | --- | --- | --- |
These bits set the absolute minimum
system regulation voltage. They can
| 3  VSYS_MIN[3]  | 0  Yes  | R/W  1600mV.  |                 |                 |         |
| --------------- | ------- | ------------- | --------------- | --------------- | ------- |
|                 |         |               | be  configured  | via  the  OTP.  | It  is  |
2  VSYS_MIN[2]  0  Yes  R/W  800mV.  recommended to set these values to
a different value according to battery
| 1  VSYS_MIN[1]  | 0  Yes  | R/W  400mV.  |     |     |     |
| --------------- | ------- | ------------ | --- | --- | --- |
cell count.
| 0  VSYS_MIN[0]  | 0  Yes  | R/W  200mV.  |     |     |     |
| --------------- | ------- | ------------ | --- | --- | --- |
REG08h: Input Current Limit Settings
Reset by
| Bits  Name  | Default  | R/W  Description  | Comment  |     |     |
| ----------- | -------- | ----------------- | -------- | --- | --- |
WTD
| [15:7]  RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| ----------------- | ------- | --------------- | ---------- | --- | --- |
| 6  IIN_LIM[6]     | 0  Yes  | R/W  3200mA.    |            |     |     |
Default: 500mA
| 5  IIN_LIM[5]  | 0  Yes  | R/W  1600mA.  |     |     |     |
| -------------- | ------- | ------------- | --- | --- | --- |
Range: Up to 5A
| 4  IIN_LIM[4]  | 0  Yes  | R/W  800mA.  |     |     |     |
| -------------- | ------- | ------------ | --- | --- | --- |
These bits set the input current limit.
These bits can be configured via the
| 3  IIN_LIM[3]  | 1  Yes  | R/W  400mA.  |     |     |     |
| -------------- | ------- | ------------ | --- | --- | --- |
OTP. Note that when RS1 changes
2  IIN_LIM[2]  0  Yes  R/W  200mA.  to 5mΩ, the internal gain should also
be changed via REG10h, bit[8]. The
| 1  IIN_LIM[1]  | 1  Yes  | R/W  100mA.  |     |     |     |
| -------------- | ------- | ------------ | --- | --- | --- |
LSB is unchanged.
| 0  IIN_LIM[0]  | 0  Yes  | R/W  50mA.  |     |     |     |
| -------------- | ------- | ----------- | --- | --- | --- |
  39
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG09h: Output Voltage Settings in Source Mode
Reset by
| Bits  | Name  | Default  | R/W  Description  | Comment  |     |     |     |
| ----- | ----- | -------- | ----------------- | -------- | --- | --- | --- |
WTD
| [15:12]  | RESERVED    | 0  N/A  | R/W  Reserved.  | Reserved.                                   |     |     |     |
| -------- | ----------- | ------- | --------------- | ------------------------------------------- | --- | --- | --- |
|          |             |         | 0: 0V           | This bit sets the voltage offset in source  |     |     |     |
| 11       | VIN_SRC_OS  | 0  No   | R/W             |                                             |     |     |     |
1: 0.64V
mode.
0: Configured
This bit determines how the output voltage
via REG09h,
is configured in source mode. If this bet is
10  VIN_SRC_CFG  0  No  R/W  bits[9:0]  set  to  1,  REG09h,  bits[9:0]  should  be
|     |     |     | 1: Configured  | always set to 5V.  |     |     |     |
| --- | --- | --- | -------------- | ------------------ | --- | --- | --- |
via the FB pin
| 9   | VIN_SRC[9]  | 0  No  | R/W  10240mV.  |     |     |     |     |
| --- | ----------- | ------ | -------------- | --- | --- | --- | --- |
| 8   | VIN_SRC[8]  | 0  No  | R/W  5120mV.   |     |     |     |     |
| 7   | VIN_SRC[7]  | 1  No  | R/W  2560mV.   |     |     |     |     |
| 6   | VIN_SRC[6]  | 1  No  | R/W  1280mV.   |     |     |     |     |
Default: 4.98V
| 5   | VIN_SRC[5]  | 1  No  | R/W  640mV.  | Range: Up to 20.46V  |     |     |     |
| --- | ----------- | ------ | ------------ | -------------------- | --- | --- | --- |
4  VIN_SRC[4]  1  No  R/W  320mV.  These bits set the output voltage in source
mode.
| 3   | VIN_SRC[3]  | 1  No  | R/W  160mV.  |     |     |     |     |
| --- | ----------- | ------ | ------------ | --- | --- | --- | --- |
| 2   | VIN_SRC[2]  | 0  No  | R/W  80mV.   |     |     |     |     |
| 1   | VIN_SRC[1]  | 0  No  | R/W  40mV.   |     |     |     |     |
| 0   | VIN_SRC[0]  | 1  No  | R/W  20mV.   |     |     |     |     |
REG0Ah: Battery Impedance Compensation and Output Current Limit Settings
Reset by
| Bits  | Name  | Default  | R/W  Description  | Comment  |     |     |     |
| ----- | ----- | -------- | ----------------- | -------- | --- | --- | --- |
WTD
| [15:14]  | RESERVED  | 0  N/A  | N/A  Reserved.    | Reserved.         |     |     |     |
| -------- | --------- | ------- | ----------------- | ----------------- | --- | --- | --- |
| 13       | BATTR[2]  | 0  Yes  | R/W  200mΩ/cell.  | Default: 0Ω/cell  |     |     |     |
12  BATTR[1]  0  Yes  R/W  100mΩ/cell.  Range: 0Ω/cell to 350mΩ/cell
|     |           |         |                  | These  bits  | predict  the  | input’s  | battery  |
| --- | --------- | ------- | ---------------- | ------------ | ------------- | -------- | -------- |
| 11  | BATTR[0]  | 0  Yes  | R/W  50mΩ/cell.  |              |               |          |          |
internal impedance and cable impedance.
| 10  | VCLAMP[2]  | 0  Yes  | R/W  240mV/cell.  |     |     |     |     |
| --- | ---------- | ------- | ----------------- | --- | --- | --- | --- |
Default: 0mV/cell
9  VCLAMP[1]  0  Yes  R/W  120mV/cell.  Range: 0mV/cell to 420mV/cell
These bits set the maximum compensation
voltage, and should be added to original
| 8   | VCLAMP[0]  | 0  Yes  | R/W  60mV/cell.  |               |             |              |          |
| --- | ---------- | ------- | ---------------- | ------------- | ----------- | ------------ | -------- |
|     |            |         |                  | battery-full  | regulation  | voltage  if  | the  IR  |
compensation function is used.
| 7   | RESERVED    | 0  N/A  | NA  Reserved.  | Reserved.        |     |     |     |
| --- | ----------- | ------- | -------------- | ---------------- | --- | --- | --- |
| 6   | IIN_SRC[6]  | 0  Yes  | R/W  3200mA.   |                  |     |     |     |
| 5   | IIN_SRC[5]  | 1  Yes  | R/W  1600mA.   | Default: 2000mA  |     |     |     |
Range: Up to 6350mA
| 4   | IIN_SRC[4]  | 0  Yes  | R/W  800mA.  |     |     |     |     |
| --- | ----------- | ------- | ------------ | --- | --- | --- | --- |
These bits set the output current limit in
3  IIN_SRC[3]  1  Yes  R/W  400mA.  source  mode.  Note  that  when  RS1
changes to 5mΩ, the internal gain should
| 2   | IIN_SRC[2]  | 0  Yes  | R/W  200mA.  |     |     |     |     |
| --- | ----------- | ------- | ------------ | --- | --- | --- | --- |
be changed via REG10h, bit[8]. The LSB
| 1   | IIN_SRC[1]  | 0  Yes  | R/W  100mA.  |     |     |     |     |
| --- | ----------- | ------- | ------------ | --- | --- | --- | --- |
remains unchanged.
| 0                | IIN_SRC[0]  | 0  Yes  | R/W  50mA.          |     |     |     |     |
| ---------------- | ----------- | ------- | ------------------- | --- | --- | --- | --- |
|                  |             |         |                     |     |     |     | 40  |
| MP2760 Rev. 1.2  |             |         | MonolithicPower.com |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG0Bh: Battery Low Voltage Settings and Battery Discharge Current Regulation
Reset by
| Bits  | Name  | Default  | R/W  Description  | Comment  |     |     |
| ----- | ----- | -------- | ----------------- | -------- | --- | --- |
WTD
| [15:14]  | RESERVED  | N/A  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| -------- | --------- | --------- | --------------- | ---------- | --- | --- |
Default: 1 (Enabled)
0: Disabled
13  VBATT_LOW_EN  1  Yes  R/W  This bit enables the battery low voltage
1: Enabled
protection. This bit can be configured
via the OTP.
Default: 1 (3.0V/cell)
0: 2.5V/cell
12  VBATT_PRE  1  No  R/W  This bit sets the pre-charge to linear
1: 3.0V/cell
CC charge threshold.
Default: 0 (Only generate INT signal)
|     |     |     |     | This  bit     | determines  the  behavior  | for           |
| --- | --- | --- | --- | ------------- | -------------------------- | ------------- |
|     |     |     |     | battery  low  | voltage  protection        | when          |
|     |     |     |     | REG0Bh,       | bit[13]  is  set  to       | 1.  When      |
|     |     |     |     | VBATT   <     | VBATT_LOW ,  which         | is  set  via  |
0: Only generate
REG0Bh, bits[10:9], an INT signal is
INT signal
|     |              |         | 1: Generate INT   | asserted to inform the host. The DC/DC    |     |     |
| --- | ------------ | ------- | ----------------- | ----------------------------------------- | --- | --- |
| 11  | BATTLOW_ACT  | 0  Yes  | R/W               |                                           |     |     |
|     |              |         | signal and latch  | converter can also be latched off. This   |     |     |
|     |              |         | off the DC/DC     | bit can be configured via the OTP.        |     |     |
|     |              |         | converter         | Note that either charging the battery or  |     |     |
toggling the DSCHG_EN bit clears the
|     |     |     |     | DSCHG_FLT  | bit.  Then  source  | mode  |
| --- | --- | --- | --- | ---------- | ------------------- | ----- |
can be enabled again. When source
|     |     |     |     | mode  is  | disabled,  the  | BATTLOW  |
| --- | --- | --- | --- | --------- | --------------- | -------- |
comparator does not operate.
| 10  | VBATT_LOW[1]  | 0  No  | R/W            |                          |     |     |
| --- | ------------- | ------ | -------------- | ------------------------ | --- | --- |
|     |               |        | 00: 3.0V/cell  | Default: 00 (3.0V/cell)  |     |     |
01: 3.1V/cell
These bits set the low battery voltage
9  VBATT_LOW[0]  0  No  R/W  10: 3.2V/cell  threshold  for  battery  low  voltage
|     |     |     | 11: 3.3V/cell  | protection.   |     |     |
| --- | --- | --- | -------------- | ------------- | --- | --- |
Default: 0 (Disabled)
0: Disabled
| 8   | IBATT_DSCHG EN  | 0  No  | R/W         |            |                   |            |
| --- | --------------- | ------ | ----------- | ---------- | ----------------- | ---------- |
|     |                 |        | 1: Enabled  | This  bit  | enables  battery  | discharge  |
current regulation in source mode.
| 7   | IBATT_DSCHG[7]  | 1  No  | R/W  6400mA.  |     |     |     |
| --- | --------------- | ------ | ------------- | --- | --- | --- |
| 6   | IBATT_DSCHG[6]  | 0  No  | R/W  3200mA.  |     |     |     |
| 5   | IBATT_DSCHG[5]  | 0  No  | R/W  1600mA.  |     |     |     |
Default: 6.4A
| 4   | IBATT_DSCHG[4]  | 0  No  | R/W  800mA.  | Range: Up to 12.75A  |     |     |
| --- | --------------- | ------ | ------------ | -------------------- | --- | --- |
3  IBATT_DSCHG[3]  0  No  R/W  400mA.  These  bits  set  the  battery  discharge
current in source mode.
| 2   | IBATT_DSCHG[2]  | 0  No  | R/W  200mA.  |     |     |     |
| --- | --------------- | ------ | ------------ | --- | --- | --- |
| 1   | IBATT_DSCHG[1]  | 0  No  | R/W  100mA.  |     |     |     |
| 0   | IBATT_DSCHG[0]  | 0  No  | R/W  50mA.   |     |     |     |
  41
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG0Ch: JEITA Action Settings
Reset by
| Bit  | Name  | Default  | R/W  Description  | Comment  |     |
| ---- | ----- | -------- | ----------------- | -------- | --- |
WTD
| 15  | RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.  |     |
| --- | --------- | ------- | --------------- | ---------- | --- |
00: No action
| 14  | WARM_ACT[1]  | 0  Yes  | R/W                        |                                    |     |
| --- | ------------ | ------- | -------------------------- | ---------------------------------- | --- |
|     |              |         | 01: Only reduce VBATT_REG  | These bits determine the device’s  |     |
|     |              |         | 10: Only reduce ICC        | behavior if NTC warm protection    |     |
|     |              |         | 11: Reduce both VBATT_REG  | occurs.                            |     |
| 13  | WARM_ACT[0]  | 1  Yes  | R/W                        |                                    |     |
and ICC
00: No action
| 12  | COOL_ACT[1]  | 1  Yes  | R/W                        |                                    |                            |
| --- | ------------ | ------- | -------------------------- | ---------------------------------- | -------------------------- |
|     |              |         | 01: Only reduce VBATT_REG  | These bits determine the device’s  |                            |
|     |              |         | 10: Only reduce ICC        | behavior                           | if  NTC  cool  protection  |
11  COOL_ACT[0]  0  Yes  R/W  11: Reduce both VBATT_REG  occurs.
and ICC
| 10  | JEITA_VSET[4]  | 1  Yes  | R/W  320mV/cell.  |     |     |
| --- | -------------- | ------- | ----------------- | --- | --- |
Default: 320mV/cell
9  JEITA_VSET[3]  0  Yes  R/W  160mV/cell.  Range: Up to 620mV/cell
These bits set the decrease value
| 8   | JEITA_VSET[2]  | 0  Yes  | R/W  80mV/cell.  |     |     |
| --- | -------------- | ------- | ---------------- | --- | --- |
for the battery-full voltage if NTC
7  JEITA_VSET[1]  0  Yes  R/W  40mV/cell.  cool  or  warm  protection  occur.
The battery-full voltage can be set
| 6   | JEITA_VSET[0]  | 0  Yes  | R/W  20mV/cell.  | via REG15h.  |     |
| --- | -------------- | ------- | ---------------- | ------------ | --- |
Default: 01 (1/4 times)
| 5   | JEITA_ISET[1]  | 0  Yes  | R/W  |     |     |
| --- | -------------- | ------- | ---- | --- | --- |
00: 1/2 times
These bits set the scaling value of
01: 1/4 times
|     |     |     |                | the  constant  | current  charge         |
| --- | --- | --- | -------------- | -------------- | ----------------------- |
|     |     |     | 10: 1/8 times  | current.       | The  constant  current  |
4  JEITA_ISET[0]  1  Yes  R/W  11: 1/16 times  charge  current  can  be  set  via
REG14h.
| [3:0]  | RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.  |     |
| ------ | --------- | ------- | --------------- | ---------- | --- |
  42
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |
| ---------------- | --- | --- | ------------------- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG0Dh: Temperature Protection Settings
Reset
| Bits  Name  | Default  | R/W  Description  |     | Comment  |     |     |     |     |
| ----------- | -------- | ----------------- | --- | -------- | --- | --- | --- | --- |
by WTD
Default: 1 (Enabled)
0: Disabled
| 15  TS_EN  | 1  No  | R/W         |     |                                                  |     |     |     |     |
| ---------- | ------ | ----------- | --- | ------------------------------------------------ | --- | --- | --- | --- |
|            |        | 1: Enabled  |     | This bit enables the external temperature sense  |     |     |     |     |
function.
Default: 1 (BATFET)
TS_  0: Input connector
| 14  | 1  Yes  | R/W  |     |     |     |     |     |     |
| --- | ------- | ---- | --- | --- | --- | --- | --- | --- |
OPTION  1: BATFET  This  bit  determines  where  the  temperature  is
sensed. This bit can be configured via the OTP.
|     |     | 0: Only deliver INT  |     | Default: 1 (Deliver INT signal and take TS action)  |     |     |     |     |
| --- | --- | -------------------- | --- | --------------------------------------------------- | --- | --- | --- | --- |
signal after
|     |     |              |     | This  bit    | determines  | the    | behavior  | if  TS  over- |
| --- | --- | ------------ | --- | ------------ | ----------- | ------ | --------- | ------------- |
|     |     | reaching TS  |     | temperature  | protection  | (OTP)  | occurs.   | An  INT       |
13  TS_ACT  1  Yes  R/W  threshold   signal  is  asserted  after  TS  OTP,  and  charge
|     |     | 1: Deliver INT      |     | current                                          | or  input  | current  | regulation  | can  be  |
| --- | --- | ------------------- | --- | ------------------------------------------------ | ---------- | -------- | ----------- | -------- |
|     |     | signal and take TS  |     | implemented. This bit can be configured via the  |            |          |             |          |
|     |     | action              |     | OTP.                                             |            |          |             |          |
000: 9% (100°C)
| 12  VTS_HOT[2]  | 1  No  | R/W  001: 10% (95°C)  |                 |                              |                   |                |                    |                            |
| --------------- | ------ | --------------------- | --------------- | ---------------------------- | ----------------- | -------------- | ------------------ | -------------------------- |
|                 |        | 010: 11.3% (90°C)     |                 | Default: 100 (14.3% (80°C))  |                   |                |                    |                            |
|                 |        | 0 1 1 :   1 2 .       | 7 %   ( 8 5 ° C | )   T h e s e   b            | i ts   c o n fi g | u r e  t h e   | TS   O T P   t h   | r e s h o ld   a s   a     |
| 11  VTS_HOT[1]  | 0  No  | R/W                   |                 |                              |                   |                |                    |                            |
|                 |        | 1 0 0 :   1 4 .       | 3 %   ( 8 0 ° C | )    pe r c e n t a          | g e   o f  V      | .  A s s u     | m e  t ha t  t h e |   t h e r m is t o r  i s  |
N T C
|     |     | 101: 16.1% (75°C)  |     | 103AT, with a 10kΩ pull-up resistor.  |     |     |     |     |
| --- | --- | ------------------ | --- | ------------------------------------- | --- | --- | --- | --- |
110: 18.2% (70°C)
| 10  VTS_HOT[0]  | 0  No  | R/W  |     |     |     |     |     |     |
| --------------- | ------ | ---- | --- | --- | --- | --- | --- | --- |
111: 20.6% (65°C)
|            |        | 0: Disabled  |     | Default: 1 (Enabled)  |     |     |     |     |
| ---------- | ------ | ------------ | --- | --------------------- | --- | --- | --- | --- |
| 9  NTC_EN  | 1  No  | R/W          |     |                       |     |     |     |     |
1: Enabled
This bit enables NTC protection.
0: Only deliver INT
Default: 1 (Deliver INT and take JEITA action)
signal after
|             |         | reaching NTC        |     | This bit determines the behavior if NTC protection  |     |     |     |     |
| ----------- | ------- | ------------------- | --- | --------------------------------------------------- | --- | --- | --- | --- |
| 8  NTC_ACT  | 1  Yes  | R/W                 |     |                                                     |     |     |     |     |
|             |         | threshold           |     | occurs. An INT signal is asserted, and additional   |     |     |     |     |
|             |         | 1: Deliver INT and  |     | actions can be taken. This bit can be configured    |     |     |     |     |
|             |         | take JEITA action   |     | via the OTP.                                        |     |     |     |     |
7  VHOT[1]  1  No  R/W  00: 29.1% (50°C)  Default: 10 (23.0% (60°C))
01: 25.9% (55°C)
These bits set the NTC hot temperature threshold
10: 23.0% (60°C)
|             |        |                        |     | (as  a  percentage  |     | of  VNTC).  | Assume  | that  the  |
| ----------- | ------ | ---------------------- | --- | ------------------- | --- | ----------- | ------- | ---------- |
| 6  VHOT[0]  | 0  No  | R/W  11: 20.4% (65°C)  |     |                     |     |             |         |            |
thermistor is 103AT.
|              |        | 00: 36.5% (40°C)  |     | Default: 01 (32.6% (45°C))  |     |     |     |     |
| ------------ | ------ | ----------------- | --- | --------------------------- | --- | --- | --- | --- |
| 5  VWARM[1]  | 0  No  | R/W               |     |                             |     |     |     |     |
01: 32.6% (45°C)
|     |     |                   |     | These  bits                                       | set  | the  NTC  | warm  | temperature  |
| --- | --- | ----------------- | --- | ------------------------------------------------- | ---- | --------- | ----- | ------------ |
|     |     | 10: 29.1% (50°C)  |     | threshold (as a percentage of VNTC). Assume that  |      |           |       |              |
4  VWARM[0]  1  No  R/W  11: 25.9% (55°C)  the thermistor is 103AT.
3  VCOOL[1]  1  No  R/W  00: 74.2% (0°C)  Default: 10 (64.8% (10°C))
01: 69.6% (5°C)
|     |     |     |     | These  | bits  set  | the  NTC  | cool  | temperature  |
| --- | --- | --- | --- | ------ | ---------- | --------- | ----- | ------------ |
10: 64.8% (10°C)
|              |        |                   |     | threshold             | (as  a  | percentage  | of  VNTC).  | that  the  |
| ------------ | ------ | ----------------- | --- | --------------------- | ------- | ----------- | ----------- | ---------- |
| 2  VCOOL[0]  | 0  No  | R/W               |     |                       |         |             |             |            |
|              |        | 11: 59.9% (15°C)  |     | thermistor is 103AT.  |         |             |             |            |
1  VCOLD[1]  0  No  R/W  00: 78.4% (-5°C)  Default: 01 (74.2% (0°C))
01: 74.2% (0°C)
|     |     |     |     | These  | bits  set  | the  NTC  | cold  | temperature  |
| --- | --- | --- | --- | ------ | ---------- | --------- | ----- | ------------ |
10: 69.6% (5°C)
threshold (as a percentage of VNTC). Assume that
| 0  VCOLD[0]  | 1  No  | R/W  11: 64.8% (10°C)  |     |     |     |     |     |     |
| ------------ | ------ | ---------------------- | --- | --- | --- | --- | --- | --- |
the thermistor is 103AT.
|                  |     |                     |     |     |     |     |     | 43  |
| ---------------- | --- | ------------------- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG0Eh: Configuration Register 0
Reset
| Bits  Name  | Default  | R/W  Description  | Comment  |     |     |
| ----------- | -------- | ----------------- | -------- | --- | --- |
by WTD
| [15:9]  RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| ----------------- | ------- | --------------- | ---------- | --- | --- |
This bit enables the ADC when it is set
|     |     |     | to  one-shot  | conversion  | mode  via  |
| --- | --- | --- | ------------- | ----------- | ---------- |
REG0Eh, bit[7]. In this mode, the bit
|               |        |                  | returns     | to  0  after  | conversion  is  |
| ------------- | ------ | ---------------- | ----------- | ------------- | --------------- |
|               |        | 0: Disable ADC   | complete.   |               |                 |
| 8  ADC_START  | 0  No  | R/W              |             |               |                 |
1: Enable ADC
When the DC/DC converter is enabled,
this bit is always 1 to enable the ADC.
|     |     |     | This      | bit  is  read-only  | when              |
| --- | --- | --- | --------- | ------------------- | ----------------- |
|     |     |     | ADC_CONV  | =  1.  The          | bit  stays  high  |
during ADC conversion.
0: One-shot conversion
|              |        |                     | This  bit  | determines  the  | behavior  for  |
| ------------ | ------ | ------------------- | ---------- | ---------------- | -------------- |
| 7  ADC_CONV  | 0  No  | R/W  1: Continuous  |            |                  |                |
ADC conversion.
conversion
000: 500kHz
| 6  SW_FREQ[2]  | 0  Yes  | R/W  001: 600kHz  |     |     |     |
| -------------- | ------- | ----------------- | --- | --- | --- |
Default: 001 (600kHz)
010: 700kHz
|                |         | 011: 800kHz  | These                               | bits  set  the         | buck-boost  |
| -------------- | ------- | ------------ | ----------------------------------- | ---------------------- | ----------- |
| 5  SW_FREQ[1]  | 0  Yes  | R/W          |                                     |                        |             |
|                |         | 100: 750kHz  | converter’s                         | switching  frequency.  | This        |
|                |         | 101: 900kHz  | bit can be configured via the OTP.  |                        |             |
110: 1000kHz
| 4  SW_FREQ[0]  | 1  Yes  | R/W  |     |     |     |
| -------------- | ------- | ---- | --- | --- | --- |
111: 1200kHz
[3:0]  RESERVED  0  N/A  N/A  Internal use only.  Do not change this bit’s value.
  44
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG0Fh: Configuration Register 1
Reset
| Bits  Name  | Default  | R/W  Description  |     | Comment  |
| ----------- | -------- | ----------------- | --- | -------- |
by WTD
Default: 1 (Enabled)
0: Disabled
15  TJ_REG_EN  1  Yes  R/W  Enables  junction  over-temperature
1: Enabled
regulation. Can be configured via the
OTP.
000: 80°C
| 14  TJ_REG[2]  | 1  Yes  | R/W  001: 90°C  |     |     |
| -------------- | ------- | --------------- | --- | --- |
010: 95°C
Default: 111 (120°C)
011: 100°C
13  TJ_REG[1]  1  Yes  R/W  100: 105°C  These bits set the junction temperature
|     |     | 101: 110°C  | regulation point.   |     |
| --- | --- | ----------- | ------------------- | --- |
110: 115°C
| 12  TJ_REG[0]  | 1  Yes  | R/W  |     |     |
| -------------- | ------- | ---- | --- | --- |
111: 120°C
| 11  ITC[3]  | 0  Yes  | R/W  400mA.  | Default: 100mA      |     |
| ----------- | ------- | ------------ | ------------------- | --- |
| 10  ITC[2]  | 0  Yes  | R/W  200mA.  | Range: Up to 750mA  |     |
9  ITC[1]  1  Yes  R/W  100mA.  These  bits  set  the  trickle-charge
current. They can be configured via the
| 8  ITC[0]   | 0  Yes  | R/W  50mA.   | OTP.  |     |
| ----------- | ------- | ------------ | ----- | --- |
| 7  IPRE[7]  | 0  Yes  | R/W  800mA.  |       |     |
Default: 400mA
| 6  IPRE[6]  | 1  Yes  | R/W  400mA.  | Range: Up to 1.5A  |     |
| ----------- | ------- | ------------ | ------------------ | --- |
5  IPRE[5]  0  Yes  R/W  200mA.  These bits set the pre-charge current.
They can be configured via the OTP.
| 4  IPRE[4]   | 0  Yes  | R/W  100mA.  |     |     |
| ------------ | ------- | ------------ | --- | --- |
| 3  ITERM[3]  | 0  Yes  | R/W  400mA.  |     |     |
Default: 200mA
| 2  ITERM[2]  | 1  Yes  | R/W  200mA.  | Range: Up to 750mA   |     |
| ------------ | ------- | ------------ | -------------------- | --- |
1  ITERM[1]  0  Yes  R/W  100mA.  These bits set the termination current.
They can be configured via the OTP.
| 0  ITERM[0]  | 0  Yes  | R/W  50mA.  |     |     |
| ------------ | ------- | ----------- | --- | --- |
  45
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |
| ---------------- | --- | ------------------- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |
| --- | --- | --------------------------------- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG10h: Configuration Register 2
Reset
| Bits  Name  | Default  | R/W  | Description  |     |     | Comment  |     |     |
| ----------- | -------- | ---- | ------------ | --- | --- | -------- | --- | --- |
by WTD
| 15  RESERVED  | 0  NA  | N/A  | Reserved.  | Reserved.  |     |     |     |     |
| ------------- | ------ | ---- | ---------- | ---------- | --- | --- | --- | --- |
Default: 0 (Do not force ACGATE on)
0: Do not force
ACGATE_  ACGATE on  This  bit  controls  ACGATE.  It  can  force
| 14  | 0  No  | R/W  |     |     |     |     |     |     |
| --- | ------ | ---- | --- | --- | --- | --- | --- | --- |
CTRL  1: Force ACGATE  ACGATE to turn on the external MOSFET
|     |     |     | on  | when  it  | is  set  | to  1.  The  | ACGATE  | state  |
| --- | --- | --- | --- | --------- | -------- | ------------ | ------- | ------ |
depends on the ADP voltage.
Default: 0 (Do not force BGATE off)
0: Do not force
This bit controls BGATE. It can force BGATE
BGATE_
13  0  No  R/W  BGATE off  to turn off the external MOSFET when it is
CTRL
|     |     |     | 1: Force BGATE off  | set to 1. The BGATE state depends on the  |     |     |     |     |
| --- | --- | --- | ------------------- | ----------------------------------------- | --- | --- | --- | --- |
BGATE control logic in NVDC mode.
0: TS/IMON acts as
Default: 0 (TS/IMON acts as TS)
TS
| 12  TS/IMON  | 0  Yes  | R/W  |                     |                                          |             |      |          |            |
| ------------ | ------- | ---- | ------------------- | ---------------------------------------- | ----------- | ---- | -------- | ---------- |
|              |         |      | 1: TS/IMON acts as  | This  bit                                | configures  | the  | TS/IMON  | function.  |
|              |         |      | IMON                | This bit can be configured via the OTP.  |             |      |          |            |
Default: 1 (-200mV/cell)
|            |         |      | 0: -100mV/cell  | This  bit                                    | sets  | the  automatic  |     | recharge  |
| ---------- | ------- | ---- | --------------- | -------------------------------------------- | ----- | --------------- | --- | --------- |
| 11  VRECH  | 1  Yes  | R/W  |                 |                                              |       |                 |     |           |
|            |         |      | 1: -200mV/cell  | threshold when compared to the battery-full  |       |                 |     |           |
voltage. This bit can be configured via the
OTP.
10  BAT_NUM[1]   0  Yes  R/W  00: 1-cell  Default: 01 (2-cell)
01: 2-cell
|                 |         |      | 10: 3-cell  | This bit sets the battery cells in series. This  |     |     |     |     |
| --------------- | ------- | ---- | ----------- | ------------------------------------------------ | --- | --- | --- | --- |
| 9  BAT_NUM[0]   | 1  Yes  | R/W  |             |                                                  |     |     |     |     |
|                 |         |      | 11: 4-cell  | bit can be configured via the OTP.               |     |     |     |     |
This bit sets the input current sense gain.
|     |     |     |     | The  gain  | should  | be  set  | according  | to  the  |
| --- | --- | --- | --- | ---------- | ------- | -------- | ---------- | -------- |
0: 10mΩ
8  IN_RSNS  0  Yes  R/W  external sense resistor (RS1). A 10mΩ sense
1: 5mΩ
FET is assumed to be the default. This bit
can be configured via the OTP.
This bit sets the battery current sense gain.
|     |     |     |     | The  gain  | should  | be  set  | according  | to  the  |
| --- | --- | --- | --- | ---------- | ------- | -------- | ---------- | -------- |
IBATT_  0: 10mΩ
| 7   | 0  Yes  | R/W  |     | external sense resistor (RS2). A 10mΩ sense  |     |     |     |     |
| --- | ------- | ---- | --- | -------------------------------------------- | --- | --- | --- | --- |
RSNS  1: 5mΩ
FET is assumed to be the default. This bit
can be configured via the OTP.
Default: 1 (Enabled)
| ACGATE_  |        |      | 0: Disabled   |     |     |     |     |     |
| -------- | ------ | ---- | ------------- | --- | --- | --- | --- | --- |
| 6        | 1  No  | R/W  |               |     |     |     |     |     |
EN  1: Enabled  This  bit  enables  the  ACGATE  driver.  It’s
enabled by default.
5  RESERVED  1  N/A  R/W  Internal use only.  Do not change this bit’s value.
| 4  VTRACK[4]  | 1  Yes  | R/W  | 80mV/cell.  |     |     |     |     |     |
| ------------- | ------- | ---- | ----------- | --- | --- | --- | --- | --- |
Default: 100mV/cell
Range: Up to 155mV/cell
| 3  VTRACK[3]  | 0  Yes  | R/W  | 40mV/cell.  |     |     |     |     |     |
| ------------- | ------- | ---- | ----------- | --- | --- | --- | --- | --- |
These bits set the track voltage in NVDC
| 2  VTRACK[2]  | 1  Yes  | R/W  | 20mV/cell.  |          |                   |          |                 |      |
| ------------- | ------- | ---- | ----------- | -------- | ----------------- | -------- | --------------- | ---- |
|               |         |      |             | power    | path  management  |          | control.        | The  |
| 1  VTRACK[1]  | 0  Yes  | R/W  | 10mV/cell.  |          |                   |          | (VSYS_MIN_REG)  |      |
|               |         |      |             | minimum  | system            | voltage  |                 | is   |
regulated at VSYS_MIN + (VTRACK x BAT_NUM).
| 0  VTRACK[0]  | 0  Yes  | R/W  | 5mV/cell.  |     |     |     |     |     |
| ------------- | ------- | ---- | ---------- | --- | --- | --- | --- | --- |
These bits can be configured via the OTP.
|                  |     |     |                     |     |     |     |     | 46  |
| ---------------- | --- | --- | ------------------- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG11h: Configuration Register 3
Reset
| Bits  Name  | Default  | R/W  Description  | Comment  |     |     |
| ----------- | -------- | ----------------- | -------- | --- | --- |
by WTD
| 15  RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| ------------- | ------- | --------------- | ---------- | --- | --- |
Default: 11 (110%)
| 14  VSYS_OV[1]  | 1  No  | R/W  |     |     |     |
| --------------- | ------ | ---- | --- | --- | --- |
00: 106%
|     |     |     | These  bits  | set  the  system  | (SYS)  over- |
| --- | --- | --- | ------------ | ----------------- | ------------ |
01: 120%
voltage (OV) threshold (as a percentage of
10: 115%
the system regulation voltage). This value
| 13  VSYS_OV[0]  | 1  No  | R/W  11: 110%  |     |     |     |
| --------------- | ------ | -------------- | --- | --- | --- |
is also used as the output OV threshold in
source mode.
These bits sets the system under-voltage
12  VSYS_UV[1]  0  No  R/W  00: 75%  threshold which is as percentage of system
|     |     | 01: 80%  | regulation voltage. It has a 75% default.  |     |     |
| --- | --- | -------- | ------------------------------------------ | --- | --- |
|     |     | 10: 85%  |                                            |     |     |
11  VSYS_UV[0]  0  No  R/W  11: 30%  This is also reused for output under-
voltage threshold in source mode
Default: 0 (1µs)
0: 1µs
| 10  VIN_OVP_DGL  | 0  No  | R/W      |            |                      |                   |
| ---------------- | ------ | -------- | ---------- | -------------------- | ----------------- |
|                  |        | 1: 15ms  | This  bit  | sets  the  deglitch  | time  for  input  |
over-voltage protection (OVP).
Default: 00 (3.2V)
| 9  VIN_UVLO[1]  | 0  Yes  | R/W  00: 3.2V   |     |     |     |
| --------------- | ------- | --------------- | --- | --- | --- |
01: 6.4V
|     |     |     | These  bits  | sets  the  input  | under-voltage  |
| --- | --- | --- | ------------ | ----------------- | -------------- |
10: 12V
protection (UVP) threshold. These bits can
| 8  VIN_UVLO[0]  | 0  Yes  | R/W  11: 16.8V  |     |     |     |
| --------------- | ------- | --------------- | --- | --- | --- |
be configured via the OTP.
Default: 11 (22.4V)
| 7  VIN_OVP[1]  | 1  Yes  | R/W  00: 7.2V   |     |     |     |
| -------------- | ------- | --------------- | --- | --- | --- |
01: 11.2V
These bits are used to set the input OVP
10: 17.6V
threshold. These bits can be configured via
| 6  VIN_OVP[0]  | 1  Yes  | R/W  11: 22.4V  |     |     |     |
| -------------- | ------- | --------------- | --- | --- | --- |
the OTP.
| SYSOVP_  |        | 0: Disabled  | Default: 1 (Enabled)  |     |     |
| -------- | ------ | ------------ | --------------------- | --- | --- |
| 5        | 1  No  | R/W          |                       |     |     |
EN  1: Enabled
This bit is enables SYS OVP.
4  RESERVED  0  N/A  NA  Internal use only.  Do not change this bit’s value.
Default: 1 (Enabled)
| BATTOVP_ |        | 0: Disabled  |                                       |     |     |
| -------- | ------ | ------------ | ------------------------------------- | --- | --- |
| 3        | 1  No  | R/W          |                                       |     |     |
| EN       |        | 1: Enabled   | This bit enables battery (BATT) OVP.  |     |     |
2  RESERVED  0  N/A  N/A  Internal use only.  Do not change this bit’s value.
1  RESERVED  0  N/A  N/A  Internal use only.  Do not change this bit’s value.
0  RESERVED  0  N/A  R/W  Internal use only.  Do not change this bit’s value.
  47
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG12h: Configuration Register 4
Reset
| Bits  Name  | Default  | R/W  Description  |     | Comment  |     |     |
| ----------- | -------- | ----------------- | --- | -------- | --- | --- |
by WTD
15  RESERVED  0  N/A  N/A  Internal use only.  Do not change this bit’s value.
14  RESERVED  0  N/A  N/A  Internal use only.  Do not change this bit’s value.
Default: 1 (Enabled)
This bit enables the charging safety
0: Disabled
13  TMR_EN  1  Yes  R/W  timer (both the linear charge timer and
1: Enabled
switching CC/CV charge timer).
|     |     |     |     | This  bit  can  | be  configured  | via  the  |
| --- | --- | --- | --- | --------------- | --------------- | --------- |
OTP.
00: 5 hours
| 12  CHG_TMR[1]  | 1  Yes  | R/W  |     | Default: 11 (20 hours)  |     |     |
| --------------- | ------- | ---- | --- | ----------------------- | --- | --- |
01: 8 hours
10: 12 hours
11  CHG_TMR[0]  1  Yes  R/W  These bits set the fast-charge timer.
11: 20 hours
0: The safety timer is not
doubled during input DPM
This bit sets the safety timer during
or thermal regulation.
10  TMR2X_EN  1  Yes  R/W  DPM and thermal regulation. It is set
|     |     | 1:  The  | safety  timer  | is  |     |     |
| --- | --- | -------- | -------------- | --- | --- | --- |
to 1 by default.
doubled during input DMP
and thermal regulation.
Default: 0 (Normal)
0: Normal
9  WTD_RST  0  Yes  R/W  This bit resets the I2C watchdog timer,
|     |     | 1: Reset  |     | and returns to 0 after the after timer is  |     |     |
| --- | --- | --------- | --- | ------------------------------------------ | --- | --- |
reset.
8  WTD[1]  0  Yes  R/W  00: Timer disabled  Default: 00 (Timer disabled)
01: 40s
This bit sets the I2C watchdog timer.
10: 80s
|            |         |           |     | This  bit  can  | be  configured  | via  the  |
| ---------- | ------- | --------- | --- | --------------- | --------------- | --------- |
| 7  WTD[0]  | 0  Yes  | R/W       |     |                 |                 |           |
|            |         | 11: 175s  |     | OTP.            |                 |           |
Default: 1 (Enabled)
0: Disabled
6  DC/DC_EN  1  Yes  R/W  This bit enables the DC/DC converter.
1: Enabled
|     |     |     |     | This  bit  can  | be  configured  | via  the  |
| --- | --- | --- | --- | --------------- | --------------- | --------- |
OTP.
Default: 1 (Enabled)
|              |         | 0: Disabled  |     | This  bit  enables  | the  BGATE  | driver.  |
| ------------ | ------- | ------------ | --- | ------------------- | ----------- | -------- |
| 5  BGATE_EN  | 1  Yes  | R/W          |     |                     |             |          |
|              |         | 1: Enabled   |     | When  disabled,     | the  BGATE  | output   |
stays in a Hi-Z state. This bit can be
configured via the OTP.
0: Disabled
4  TERM_EN  1  Yes  R/W  This bit enables charge termination.
1: Enabled
This bit is used to enable source mode
|            |         | 0: Disable source mode  |     | configuration. It is set to 0 by default.  |     |     |
| ---------- | ------- | ----------------------- | --- | ------------------------------------------ | --- | --- |
| 3  SRC_EN  | 0  Yes  | R/W                     |     |                                            |     |     |
|            |         | 1: Enable source mode   |     | SRC_EN will over-ride charge enable        |     |     |
function.
|     |     | 0:  Keep  | current  register  | Default:  | 0  (Keep  current  | register  |
| --- | --- | --------- | ------------------ | --------- | ------------------ | --------- |
setting
setting)
| 2  REG_RST       | 0  Yes  | R/W  1:  Reset      | to  the  default   |                                             |     |     |
| ---------------- | ------- | ------------------- | ------------------ | ------------------------------------------- | --- | --- |
|                  |         | register            | value  and  reset  | This bit resets the register. It resets to  |     |     |
|                  |         | the safety timer    |                    | 0 after the register is reset.              |     |     |
|                  |         |                     |                    |                                             |     | 48  |
| MP2760 Rev. 1.2  |         | MonolithicPower.com |                    |                                             |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
Default: 1 (Enabled)
0: Disabled
1  IINLIM_EN  1  Yes  R/W  This bit enables the input current limit
1: Enabled
loop (IIN_LIM). It is set to 1 by default.
Default: 1 (Charge enabled)
0: Charge disabled  This bit configures the charge mode.
0  CHG_EN  1  Yes  R/W  (only turn off BATFET)  SRC_EN  overrides  the  CHG_EN
|     |     | 1: Charge enabled  | enable  function.  | This  bit  can  | be  |
| --- | --- | ------------------ | ------------------ | --------------- | --- |
configured via the OTP.
REG14h: Charge Current Setting
Reset
| Bits  Name  | Default  | R/W  Description  | Comment  |     |     |
| ----------- | -------- | ----------------- | -------- | --- | --- |
by WTD
| [15:14]  RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.    |     |     |
| ------------------ | ------- | --------------- | ------------ | --- | --- |
| 13  ICC[7]         | 0  Yes  | R/W  6400mA.    |              |     |     |
| 12  ICC[6]         | 0  Yes  | R/W  3200mA.    |              |     |     |
| 11  ICC[5]         | 1  Yes  | R/W  1600mA.    | Default: 2A  |     |     |
Offset: 0A
| 10  ICC[4]  | 0  Yes  | R/W  800mA.  | Range: Up to 6A  |     |     |
| ----------- | ------- | ------------ | ---------------- | --- | --- |
9  ICC[3]  1  Yes  R/W  400mA.  These  bits  set  the  charge  current.
These bits can be configured via the
| 8  ICC[2]  | 0  Yes  | R/W  200mA.  |     |     |     |
| ---------- | ------- | ------------ | --- | --- | --- |
OTP.
| 7  ICC[1]        | 0  Yes  | R/W  100mA.     |            |     |     |
| ---------------- | ------- | --------------- | ---------- | --- | --- |
| 6  ICC[0]        | 0  Yes  | R/W  50mA.      |            |     |     |
| [5:0]  RESERVED  | 0  N/A  | N/A  Reserved.  | Reserved.  |     |     |
REG15h: Battery-Full Voltage Setting
Reset
| Bits  Name  | Default  | R/W  Description  | Comment  |     |     |
| ----------- | -------- | ----------------- | -------- | --- | --- |
by WTD
| 15  RESERVED       | 0  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| ------------------ | ------- | --------------- | ---------- | --- | --- |
| 14  VBATT_REG[10]  | 0  Yes  | R/W  10240mV.   |            |     |     |
| 13  VBATT_REG[9]   | 1  Yes  | R/W  5120mV.    |            |     |     |
| 12  VBATT_REG[8]   | 1  Yes  | R/W  2560mV.    |            |     |     |
| 11  VBATT_REG[7]   | 0  Yes  | R/W  1280mV.    |            |     |     |
Default: 8.4V
10  VBATT_REG[6]  1  Yes  R/W  640mV.  Range:  3.4V/cell  to  4.68V/cell  (for
different cell counts)
| 9  VBATT_REG[5]  | 0  Yes  | R/W  320mV.  |     |     |     |
| ---------------- | ------- | ------------ | --- | --- | --- |
These bits set the charge-full voltage.
8  VBATT_REG[4]  0  Yes  R/W  160mV.  These bits can be configured via the
OTP.
| 7  VBATT_REG[3]  | 1  Yes  | R/W  80mV.      |            |     |     |
| ---------------- | ------- | --------------- | ---------- | --- | --- |
| 6  VBATT_REG[2]  | 0  Yes  | R/W  40mV.      |            |     |     |
| 5  VBATT_REG[1]  | 0  Yes  | R/W  20mV.      |            |     |     |
| 4  VBATT_REG[0]  | 0  Yes  | R/W  10mV.      |            |     |     |
| [3:0]  RESERVED  | 0  N/A  | R/W  Reserved.  | Reserved.  |     |     |
  49
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG16h: Status and Fault Register 0
Reset
| Bits  Name  | Default  | R/W  Description  |     | Comment  |     |     |
| ----------- | -------- | ----------------- | --- | -------- | --- | --- |
by WTD
| 15  MD_STAT[1]  | 0  No  | R   |     | These  | bits  indicate  | the  DC/DC  |
| --------------- | ------ | --- | --- | ------ | --------------- | ----------- |
00/10: Standby
operation status. The device asserts
01/11: Operation mode
14  MD_STAT[0]  0  No  R  an INT signal when the state changes.
Default: 0 (VIN not power good)
|              |        | 0 :   V   n o | t  p o w e r   go od  | T h i s   b it |   in d ic a t e s    | th e   p o w e r  go o d  |
| ------------ | ------ | ------------- | --------------------- | -------------- | -------------------- | ------------------------- |
| 13  PG_STAT  | 0  No  | R  I N        |                       |                |                      |                           |
|              |        | 1 :   V   p o | w e r  g o o d        | st a t u s.    | T h e   d e v i c e  | a s se r ts   a n  IN T   |
I N
signal when this bit changes from 0 to
1.
SWITCH_
| 12  | 0  No  | R  00: Idle  |     | Default: 00 (Idle)  |     |     |
| --- | ------ | ------------ | --- | ------------------- | --- | --- |
STAT[1]
01: Buck
|          |        |                  |     | These             | bits  indicate  | the  DC/DC  |
| -------- | ------ | ---------------- | --- | ----------------- | --------------- | ----------- |
| SWITCH_  |        | 10: Buck-boost   |     |                   |                 |             |
| 11       | 0  No  | R                |     | operation mode.   |                 |             |
| STAT[0]  |        | 11: Boost        |     |                   |                 |             |
Default: 0 (Normal)
BATT_  0: Normal  This  bit  indicates  if  the  battery  is
| 10         | 0  No  | R                   |     |           |     |     |
| ---------- | ------ | ------------------- | --- | --------- | --- | --- |
| MISS_STAT  |        | 1: Battery missing  |     | missing.  |     |     |
It asserts INT when this bit changes
from 0 to 1.
| 9  RESERVED  | 0  No  | R  Reserved.  |     | Reserved.  |     |     |
| ------------ | ------ | ------------- | --- | ---------- | --- | --- |
CHG_
| 8   | 0  No  | R  000: No charging  |     |     |     |     |
| --- | ------ | -------------------- | --- | --- | --- | --- |
STAT[2]
|     |     | 001: Trickle charge  |     | Default: 000 (No charging)  |     |     |
| --- | --- | -------------------- | --- | --------------------------- | --- | --- |
CHG_  010: Pre-charge
| 7        | 0  No  | R               |     | These    | bits  indicate  | the  charging     |
| -------- | ------ | --------------- | --- | -------- | --------------- | ----------------- |
| STAT[1]  |        | 011: CC charge  |     |          |                 |                   |
|          |        |                 |     | status.  | The  device     | asserts  an  INT  |
100: CV charge
signal when the state changes.
CHG_  101: Charge termination
| 6   | 0  No  | R   |     |     |     |     |
| --- | ------ | --- | --- | --- | --- | --- |
STAT[0]
Default: 0 (Not in the input voltage limit
loop)
0: Not in the input voltage
VIN_MIN_
5  0  No  R  limit loop  This bit indicates whether the MP2760
STAT
|     |     | 1: In the input voltage limit  |     | stays in the input voltage loop. The  |     |     |
| --- | --- | ------------------------------ | --- | ------------------------------------- | --- | --- |
device asserts an INT signal when this
bit changes from 0 to 1.
Default: 0 (Not in the input current limit
|           |        | 0: Not in the input current  |     | loop)                                  |     |     |
| --------- | ------ | ---------------------------- | --- | -------------------------------------- | --- | --- |
| IIN_LIM_  |        | limit loop                   |     |                                        |     |     |
| 4         | 0  No  | R                            |     | This bit indicates whether the MP2760  |     |     |
STAT  1: In the input current limit
stays in the input current loop. The
loop
device asserts an INT signal when this
bit changes from 0 to 1.
| 3   RESERVED  | 0  No  | R  Reserved  |     | Reserved  |     |     |
| ------------- | ------ | ------------ | --- | --------- | --- | --- |
Default: 0 (Normal)
0: Normal operation
|          |        |                           |     | This  bit  | indicates           | whether  the  |
| -------- | ------ | ------------------------- | --- | ---------- | ------------------- | ------------- |
| BATFET_  |        | 1: A BATFET over-current  |     |            |                     |               |
| 2        | 0  No  | R                         |     | discharge  | current  threshold  | exceeds       |
OC  (OC) condition has
|     |     |     |     | the  current  | threshold.  | The  device  |
| --- | --- | --- | --- | ------------- | ----------- | ------------ |
occurred
|     |     |     |     | asserts  | an  INT  signal  | when  the  |
| --- | --- | --- | --- | -------- | ---------------- | ---------- |
BATFET OC happens.
  50
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |     |     |
| ---------------- | --- | ------------------- | --- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
|     |     | 0: Normal operation  |     | This bit indicates whether a TS related  |     |     |
| --- | --- | -------------------- | --- | ---------------------------------------- | --- | --- |
1  TS_FAULT  0  No  R  1: A TS hot condition has  fault happens. The device asserts an
|              |        | occurred      |     | INT signal when the TS hot happens .  |     |     |
| ------------ | ------ | ------------- | --- | ------------------------------------- | --- | --- |
| 0  RESERVED  | 0  No  | R  Reserved.  |     | Reserved.                             |     |     |
REG17h: Status and Fault Register 1
Reset by
| Bits  Name  | Default  | R/W  Description  |     | Comment  |     |     |
| ----------- | -------- | ----------------- | --- | -------- | --- | --- |
WTD
This bit indicates whether output over-
0: Normal operation
| VIN_    |        |                             |     | voltage                                | protection  (OVP)  | occurs  in  |
| ------- | ------ | --------------------------- | --- | -------------------------------------- | ------------------ | ----------- |
| 15      | 0  No  | R  1: Output OVP in source  |     |                                        |                    |             |
| SRC_OV  |        |                             |     | source mode. It asserts an INT signal  |                    |             |
mode
when output OVP occurs.
|     |     |     |     | This  bit  | indicates  whether  | output  |
| --- | --- | --- | --- | ---------- | ------------------- | ------- |
0: Normal operation
VIN_  under-voltage protection (UVP) occurs
| 14      | 0  No  | R  1: Output UVP in source  |     |             |                     |          |
| ------- | ------ | --------------------------- | --- | ----------- | ------------------- | -------- |
| SRC_UV  |        |                             |     | in  source  | mode.  It  asserts  | an  INT  |
mode
signal when the output UVP occurs.
|     |     | 0: Normal operation  |     | This bit indicates whether input OVP  |     |     |
| --- | --- | -------------------- | --- | ------------------------------------- | --- | --- |
VIN_
13  0  No  R  1:  Input  OVP  in  charge  occurs in charging mode. It asserts an
CHG_OV
|     |     | mode  |     | INT signal when input OVP occurs.   |     |     |
| --- | --- | ----- | --- | ----------------------------------- | --- | --- |
This bit indicates whether ADP OVP
0: Normal operation
12  VADP_OV  0  No  R  occurs in charging mode. It asserts an
1: VADP OVP
INT signal when VADP OVP occurs.
This bit indicates whether system OVP
0: Normal operation
11  VSYS_OV  0  No  R  occurs in charging mode. It asserts an
1: SYS OV
INT signal when SYS OVP occurs.
This bit indicates whether system UVP
0: Normal operation
10  VSYS_UV  0  No  R  occurs in charging mode. It asserts an
1: SYS UV
INT signal when the SYS UV occurs.
| 9  RESERVED  | 0  No  | R  Reserved.  |     | Reserved.  |     |     |
| ------------ | ------ | ------------- | --- | ---------- | --- | --- |
This bit indicates whether battery OVP
0: Normal operation
8  VBATT_OV  0  No  R  occurs in charging mode. It asserts an
1: Battery OVP
INT signal when battery OVP occurs.
This bit indicates whether there is a low
0: Normal operation
| VBATT_  |        |                              |     | battery  | voltage  in  source  | mode.  It  |
| ------- | ------ | ---------------------------- | --- | -------- | -------------------- | ---------- |
| 7       | 0  No  | R  1: Discharge stop due to  |     |          |                      |            |
| LOW     |        |                              |     | asserts  | an  INT  signal      | when       |
BATT_LOW
BATT_LOW occurs.
0: Normal operation
|             |        |        |           | This  bit  | indicates  whether  | the  |
| ----------- | ------ | ------ | --------- | ---------- | ------------------- | ---- |
| 6  WTD_EXP  | 0  No  | R  1:  | Watchdog  | timer      |                     |      |
watchdog timer expires.
expiration
|     |     | 0: Normal operation  |     | This bit indicates whether the charge  |     |     |
| --- | --- | -------------------- | --- | -------------------------------------- | --- | --- |
CHG_TMR_
5  0  No  R  1:  Charge  Safety  timer  safety timer has expired. It asserts an
EXP
|                  |     | expiration          |     | INT signal when the timer expires.  |     |     |
| ---------------- | --- | ------------------- | --- | ----------------------------------- | --- | --- |
|                  |     |                     |     |                                     |     | 51  |
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |                                     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
|     |     |     |     | This  bit  | indicates  | if  thermal  |
| --- | --- | --- | --- | ---------- | ---------- | ------------ |
THERM_  0: Normal operation  shutdown  occurs.  It  asserts  an
| 4     | 0  No  | R                    |     |              |            |          |
| ----- | ------ | -------------------- | --- | ------------ | ---------- | -------- |
| SHDN  |        | 1: Thermal Shutdown  |     | INT  signal  | when  the  | thermal  |
shutdown happens.
| 3  RESERVED  | 0  N/A  | R/W  Reserved.  |         | Reserved.  |     |     |
| ------------ | ------- | --------------- | ------- | ---------- | --- | --- |
| NTC_         |         | Charge mode:    | Source  |            |     |     |
| 2            | 0  No   | R               |         |            |     |     |
| FAULT[2]     |         | 000: Normal     | mode:   |            |     |     |
NTC_  001: NTC cold  000: Normal  These bits indicate if an NTC fault
| 1   | 0  No  | R   |     |     |     |     |
| --- | ------ | --- | --- | --- | --- | --- |
FAULT[1]  010: NTC cool  001: NTC  occurs  in  charging  mode.  It
|     |     | 011: NTC  | cold      | asserts an INT signal when fault  |     |     |
| --- | --- | --------- | --------- | --------------------------------- | --- | --- |
|     |     | warm      | 100: NTC  |                                   |     |     |
happens.
| NTC_      |        | 100: NTC hot    | hot       |     |     |     |
| --------- | ------ | --------------- | --------- | --- | --- | --- |
| 0         | 0  No  | R               |           |     |     |     |
| FAULT[0]  |        | 111: NTC float  | 111: NTC  |     |     |     |
float
REG18h: INT Mask Setting Register 0
Reset by
| Bits  Name  | Default  | R/W  Description  |     | Comment  |     |     |
| ----------- | -------- | ----------------- | --- | -------- | --- | --- |
WTD
| 15  RESERVED  | 0  Yes  | R/W  Reserved.  |     |     |     |     |
| ------------- | ------- | --------------- | --- | --- | --- | --- |
VSYS_  0: Masked
| 14  | 0  Yes  | R/W  |     |     |     |     |
| --- | ------- | ---- | --- | --- | --- | --- |
FAULT  1: Not masked
| VIN_SRC_  |         | 0: Masked  |     |     |     |     |
| --------- | ------- | ---------- | --- | --- | --- | --- |
| 13        | 0  Yes  | R/W        |     |     |     |     |
FAULT  1: Not masked
| VIN_CHG   |         | 0: Masked      |     |     |     |     |
| --------- | ------- | -------------- | --- | --- | --- | --- |
| 12        | 0  Yes  | R/W            |     |     |     |     |
| OV_FAULT  |         | 1: Not masked  |     |     |     |     |
0: Masked
| 11  PG_STAT  | 0  Yes  | R/W  |     |     |     |     |
| ------------ | ------- | ---- | --- | --- | --- | --- |
1: Not masked
| BATT_OV_ |         | 0: Masked  |     |     |     |     |
| -------- | ------- | ---------- | --- | --- | --- | --- |
| 10       | 0  Yes  | R/W        |     |     |     |     |
FAULT  1: Not masked
0: Masked
| 9  BFET_OC  | 0  Yes  | R/W  |     |     |     |     |
| ----------- | ------- | ---- | --- | --- | --- | --- |
1: Not masked
WTD_  0: Masked
| 8   | 0  Yes  | R/W  |     |     |     |     |
| --- | ------- | ---- | --- | --- | --- | --- |
FAULT  1: Not masked
For any fault that is masked, INT
BATT_  will not assert if the fault occurs.
0: Masked
| 7  LOW_  | 0  Yes  | R/W  |     | However, the fault bit is set.  |     |     |
| -------- | ------- | ---- | --- | ------------------------------- | --- | --- |
1: Not masked
FAULT
BATT_  0: Masked
| 6          | 0  Yes  | R/W            |     |     |     |     |
| ---------- | ------- | -------------- | --- | --- | --- | --- |
| MISS_STAT  |         | 1: Not masked  |     |     |     |     |
| THERM_     |         | 0: Masked      |     |     |     |     |
| 5          | 0  Yes  | R/W            |     |     |     |     |
SHDN  1: Not masked
0: Masked
| 4  TS_FAULT  | 0  Yes  | R/W  |     |     |     |     |
| ------------ | ------- | ---- | --- | --- | --- | --- |
1: Not masked
NTC_  0: Masked
| 3   | 0  Yes  | R/W  |     |     |     |     |
| --- | ------- | ---- | --- | --- | --- | --- |
FAULT  1: Not masked
| CHG_TMR_  |         | 0: Masked  |     |     |     |     |
| --------- | ------- | ---------- | --- | --- | --- | --- |
| 2         | 0  Yes  | R/W        |     |     |     |     |
FAULT  1: Not masked
0: Masked
| 1  MD_STAT  | 0  Yes  | R/W  |     |     |     |     |
| ----------- | ------- | ---- | --- | --- | --- | --- |
1: Not masked
0: Masked
| 0  CHG_STAT  | 0  Yes  | R/W  |     |     |     |     |
| ------------ | ------- | ---- | --- | --- | --- | --- |
1: Not masked
|                  |     |                     |     |     |     | 52  |
| ---------------- | --- | ------------------- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG19h: INT Mask Setting Register 1
Reset by
| Bits  | Name  | Default  | R/W  | Description  |     | Comment  |
| ----- | ----- | -------- | ---- | ------------ | --- | -------- |
WTD
| [15:2]  | RESERVED  | 0  N/A  | N/A  Reserved.  |     | Reserved.                      |     |
| ------- | --------- | ------- | --------------- | --- | ------------------------------ | --- |
|         |           |         |                 |     |                                |     |
|         | VIN_MIN_  |         | 0: Masked       |     |                                |     |
| 1       |           | 0  Yes  | R/W             |     |                                |     |
|         | STAT      |         | 1: Not masked   |     | For any fault that is masked,  |     |
the INT will not assert if the
|     | IIN_LIM_  |         | 0: Masked      |     | fault              | occurs.  However,  the  |
| --- | --------- | ------- | -------------- | --- | ------------------ | ----------------------- |
| 0   |           | 0  Yes  | R/W            |     |                    |                         |
|     | STAT      |         | 1: Not masked  |     | fault bit is set.  |                         |
REG22h: Internal DAC Output of the Input Current Limit
Reset
| Bits  | Name  | Default  | R/W  | Description  |     | Comment  |
| ----- | ----- | -------- | ---- | ------------ | --- | -------- |
by WTD
| [15:7]  | RESERVED    | 0  N/A  | NA  Reserved.  |     | Reserved.  |     |
| ------- | ----------- | ------- | -------------- | --- | ---------- | --- |
| 6       | IIN_DPM[6]  | 0  No   | R  3200mA.     |     |            |     |
| 5       | IIN_DPM[5]  | 0  No   | R  1600mA.     |     |            |     |
Default: 500mA
| 4   | IIN_DPM[4]  | 0  No  | R  800mA.  |     |     |     |
| --- | ----------- | ------ | ---------- | --- | --- | --- |
3  IIN_DPM[3]  0  No  R  400mA.  These bits  only  indicate  the
real input current limit value,
| 2   | IIN_DPM[2]  | 0  No  | R  200mA.  |     |     |     |
| --- | ----------- | ------ | ---------- | --- | --- | --- |
which is read-only.
| 1   | IIN_DPM[1]  | 0  No  | R  100mA.  |     |     |     |
| --- | ----------- | ------ | ---------- | --- | --- | --- |
| 0   | IIN_DPM[0]  | 0  No  | R  50mA.   |     |     |     |
REG23h: ADC Result of the Input Voltage
Reset by
| Bits  | Name  | Default  | R/W  Description  |     | Comment  |     |
| ----- | ----- | -------- | ----------------- | --- | -------- | --- |
WTD
| [15:10]  | Reserved    | N/A  N/A  | N/A  Reserved.  |     | Reserved.  |     |
| -------- | ----------- | --------- | --------------- | --- | ---------- | --- |
| 9        | VIN_ADC[9]  | N/A  N/A  | R  10240mV.     |     |            |     |
| 8        | VIN_ADC[8]  | N/A  N/A  | R  5120mV.      |     |            |     |
| 7        | VIN_ADC[7]  | N/A  N/A  | R  2560mV.      |     |            |     |
| 6        | VIN_ADC[6]  | N/A  N/A  | R  1280mV.      |     |            |     |
5  VIN_ADC[5]  N/A  N/A  R  640mV.  These bits indicate the result
of the ADC conversion for the
| 4   | VIN_ADC[4]  | N/A  N/A  | R  320mV.  |     |     |     |
| --- | ----------- | --------- | ---------- | --- | --- | --- |
input voltage.
| 3   | VIN_ADC[3]  | N/A  N/A  | R  160mV.  |     |     |     |
| --- | ----------- | --------- | ---------- | --- | --- | --- |
| 2   | VIN_ADC[2]  | N/A  N/A  | R  80mV.   |     |     |     |
| 1   | VIN_ADC[1]  | N/A  N/A  | R  40mV.   |     |     |     |
| 0   | VIN_ADC[0]  | N/A  N/A  | R  20mV.   |     |     |     |
  53
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG24h: ADC Result of the Input Current
Reset by
| Bits  | Name  | Default  | R/W  Description  | Comment  |     |     |
| ----- | ----- | -------- | ----------------- | -------- | --- | --- |
WTD
| [15:10]  | RESERVED    | N/A  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| -------- | ----------- | --------- | --------------- | ---------- | --- | --- |
| 9        | IIN_ADC[9]  | N/A  N/A  | R  3200mA.      |            |     |     |
| 8        | IIN_ADC[8]  | N/A  N/A  | R  1600mA.      |            |     |     |
| 7        | IIN_ADC[7]  | N/A  N/A  | R  800mA.       |            |     |     |
| 6        | IIN_ADC[6]  | N/A  N/A  | R  400mA.       |            |     |     |
5  IIN_ADC[5]  N/A  N/A  R  200mA.  These bits indicate the result of the
|     |             |           |            | ADC  conversion  | for  the  | input  |
| --- | ----------- | --------- | ---------- | ---------------- | --------- | ------ |
| 4   | IIN_ADC[4]  | N/A  N/A  | R  100mA.  |                  |           |        |
current.
| 3   | IIN_ADC[3]  | N/A  N/A  | R  50mA.    |     |     |     |
| --- | ----------- | --------- | ----------- | --- | --- | --- |
| 2   | IIN_ADC[2]  | N/A  N/A  | R  25mA.    |     |     |     |
| 1   | IIN_ADC[1]  | N/A  N/A  | R  12.5mA.  |     |     |     |
| 0   | IIN_ADC[0]  | N/A  N/A  | R  6.25mA.  |     |     |     |
REG25h: ADC Result of the Battery Voltage per Cell
Reset by
| Bits  | Name  | Default  | R/W  Description  | Comment  |     |     |
| ----- | ----- | -------- | ----------------- | -------- | --- | --- |
WTD
| [15:10]  | RESERVED      | N/A  N/A  | N/A  Reserved.   | Reserved.    |                |      |
| -------- | ------------- | --------- | ---------------- | ------------ | -------------- | ---- |
| 9        | VBATT_ADC[9]  | N/A  N/A  | R  2560mV/cell.  |              |                |      |
| 8        | VBATT_ADC[8]  | N/A  N/A  | R  1280mV/cell.  |              |                |      |
| 7        | VBATT_ADC[7]  | N/A  N/A  | R  640mV/cell.   |              |                |      |
| 6        | VBATT_ADC[6]  | N/A  N/A  | R  320mV/cell.   |              |                |      |
|          |               |           |                  | These  bits  | indicate  the  | ADC  |
conversion of the battery voltage per
| 5   | VBATT_ADC[5]  | N/A  N/A  | R  160mV/cell.  |     |     |     |
| --- | ------------- | --------- | --------------- | --- | --- | --- |
cell. The real battery voltage should
4  VBATT_ADC[4]  N/A  N/A  R  80mV/cell.  be  the  value  read  times  cell
numbers.
| 3   | VBATT_ADC[3]  | N/A  N/A  | R  40mV/cell.  |     |     |     |
| --- | ------------- | --------- | -------------- | --- | --- | --- |
| 2   | VBATT_ADC[2]  | N/A  N/A  | R  20mV/cell.  |     |     |     |
| 1   | VBATT_ADC[1]  | N/A  N/A  | R  10mV/cell.  |     |     |     |
| 0   | VBATT_ADC[0]  | N/A  N/A  | R  5mV/cell.   |     |     |     |
  54
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG26h: ADC Result of the System Voltage
Reset by
| Bits  | Name  | Default  | R/W  | Description  | Comment  |     |     |
| ----- | ----- | -------- | ---- | ------------ | -------- | --- | --- |
WTD
| [15:10]  | RESERVED     | N/A  | N/A  N/A  | Reserved.  | Reserved.  |     |     |
| -------- | ------------ | ---- | --------- | ---------- | ---------- | --- | --- |
| 9        | VSYS_ADC[9]  | N/A  | N/A  R    | 10240mV.   |            |     |     |
| 8        | VSYS_ADC[8]  | N/A  | N/A  R    | 5120mV.    |            |     |     |
| 7        | VSYS_ADC[7]  | N/A  | N/A  R    | 2560mV.    |            |     |     |
| 6        | VSYS_ADC[6]  | N/A  | N/A  R    | 1280mV.    |            |     |     |
5  VSYS_ADC[5]  N/A  N/A  R  640mV.  These bits indicate the result of the
|     |              |      |         |         | ADC  conversion  | for  | the  system  |
| --- | ------------ | ---- | ------- | ------- | ---------------- | ---- | ------------ |
| 4   | VSYS_ADC[4]  | N/A  | N/A  R  | 320mV.  |                  |      |              |
voltage.
| 3   | VSYS_ADC[3]  | N/A  | N/A  R  | 160mV.  |     |     |     |
| --- | ------------ | ---- | ------- | ------- | --- | --- | --- |
| 2   | VSYS_ADC[2]  | N/A  | N/A  R  | 80mV.   |     |     |     |
| 1   | VSYS_ADC[1]  | N/A  | N/A  R  | 40mV.   |     |     |     |
| 0   | VSYS_ADC[0]  | N/A  | N/A  R  | 20mV.   |     |     |     |
REG27h: ADC Result of the Battery Charge Current
Reset by
| Bits  | Name  | Default  | R/W  | Description  | Comment  |     |     |
| ----- | ----- | -------- | ---- | ------------ | -------- | --- | --- |
WTD
| [15:10]  | RESERVED      | N/A  | N/A  N/A  | Reserved.  | Reserved.  |     |     |
| -------- | ------------- | ---- | --------- | ---------- | ---------- | --- | --- |
| 9        | IBATT_ADC[9]  | N/A  | N/A  R    | 6400mA.    |            |     |     |
| 8        | IBATT_ADC[8]  | N/A  | N/A  R    | 3200mA.    |            |     |     |
| 7        | IBATT_ADC[7]  | N/A  | N/A  R    | 1600mA.    |            |     |     |
| 6        | IBATT_ADC[6]  | N/A  | N/A  R    | 800mA.     |            |     |     |
These bits indicate the result of
| 5                | IBATT_ADC[5]  | N/A  | N/A  R              | 400mA.   |                   |             |           |
| ---------------- | ------------- | ---- | ------------------- | -------- | ----------------- | ----------- | --------- |
|                  |               |      |                     |          | the  ADC          | conversion  | for  the  |
| 4                | IBATT_ADC[4]  | N/A  | N/A  R              | 200mA.   | charge current.   |             |           |
| 3                | IBATT_ADC[3]  | N/A  | N/A  R              | 100mA.   |                   |             |           |
| 2                | IBATT_ADC[2]  | N/A  | N/A  R              | 50mA.    |                   |             |           |
| 1                | IBATT_ADC[1]  | N/A  | N/A  R              | 25mA.    |                   |             |           |
| 0                | IBATT_ADC[0]  | N/A  | N/A  R              | 12.5mA.  |                   |             |           |
|                  |               |      |                     |          |                   |             | 55        |
| MP2760 Rev. 1.2  |               |      | MonolithicPower.com |          |                   |             |           |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG28h: ADC Result of the NTC-Sense Voltage Ratio
Reset by
| Bits  | Name  | Default  | R/W  | Description  | Comment  |     |     |
| ----- | ----- | -------- | ---- | ------------ | -------- | --- | --- |
WTD
| [15:10]  | RESERVED    | N/A  | N/A  N/A  | Reserved.  | Reserved.    |                |          |
| -------- | ----------- | ---- | --------- | ---------- | ------------ | -------------- | -------- |
| 9        | NTC_ADC[9]  | N/A  | N/A  R    | 512/1024.  |              |                |          |
| 8        | NTC_ADC[8]  | N/A  | N/A  R    | 256/1024.  |              |                |          |
| 7        | NTC_ADC[7]  | N/A  | N/A  R    | 128/1024.  |              |                |          |
|          |             |      |           |            | These  bits  | indicate  the  | ADC      |
| 6        | NTC_ADC[6]  | N/A  | N/A  R    | 64/1024.   |              |                |          |
|          |             |      |           |            | conversion   | of  NTC        | voltage  |
5  NTC_ADC[5]  N/A  N/A  R  32/1024.  percentage  of  VNTC.  The  real
|     |             |      |         |           | battery       | temperature               | can  be  |
| --- | ----------- | ---- | ------- | --------- | ------------- | ------------------------- | -------- |
| 4   | NTC_ADC[4]  | N/A  | N/A  R  | 16/1024.  |               |                           |          |
|     |             |      |         |           | recalculated  | according                 | to       |
|     |             |      |         |           | external      | divider  and  thermistor  |          |
| 3   | NTC_ADC[3]  | N/A  | N/A  R  | 8/1024.   |               |                           |          |
datasheet.
| 2   | NTC_ADC[2]  | N/A  | N/A  R  | 4/1024.  |     |     |     |
| --- | ----------- | ---- | ------- | -------- | --- | --- | --- |
| 1   | NTC_ADC[1]  | N/A  | N/A  R  | 2/1024.  |     |     |     |
| 0   | NTC_ADC[0]  | N/A  | N/A  R  | 1/1024.  |     |     |     |
REG29h: ADC Result of the TS-Sense Voltage Ratio
Reset by
| Bits  | Name  | Default  | R/W  | Description  | Comment  |     |     |
| ----- | ----- | -------- | ---- | ------------ | -------- | --- | --- |
WTD
| [15:10]          | RESERVED   | N/A  | N/A  N/A            | Reserved.  | Reserved.            |                |          |
| ---------------- | ---------- | ---- | ------------------- | ---------- | -------------------- | -------------- | -------- |
| 9                | TS_ADC[9]  | N/A  | N/A  R              | 512/1024.  |                      |                |          |
| 8                | TS_ADC[8]  | N/A  | N/A  R              | 256/1024.  |                      |                |          |
| 7                | TS_ADC[7]  | N/A  | N/A  R              | 128/1024.  |                      |                |          |
| 6                | TS_ADC[6]  | N/A  | N/A  R              | 64/1024.   |                      |                |          |
|                  |            |      |                     |            | These  bits          | indicate  the  | ADC      |
| 5                | TS_ADC[5]  | N/A  | N/A  R              | 32/1024.   |                      |                |          |
|                  |            |      |                     |            | conversion           | of  TS         | voltage  |
| 4                | TS_ADC[4]  | N/A  | N/A  R              | 16/1024.   | percentage of VNTC.  |                |          |
| 3                | TS_ADC[3]  | N/A  | N/A  R              | 8/1024.    |                      |                |          |
| 2                | TS_ADC[2]  | N/A  | N/A  R              | 4/1024.    |                      |                |          |
| 1                | TS_ADC[1]  | N/A  | N/A  R              | 2/1024.    |                      |                |          |
| 0                | TS_ADC[0]  | N/A  | N/A  R              | 1/1024.    |                      |                |          |
|                  |            |      |                     |            |                      |                | 56       |
| MP2760 Rev. 1.2  |            |      | MonolithicPower.com |            |                      |                |          |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG2Ah: ADC Result of the Junction Temperature
Reset by
| Bit  Name  | Default  | R/W  Description  | Comment  |     |     |
| ---------- | -------- | ----------------- | -------- | --- | --- |
WTD
| [15:10]  RESERVED  | N/A  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| ------------------ | --------- | --------------- | ---------- | --- | --- |
| 9  TJ_ADC[9]       | N/A  N/A  | R  512.         |            |     |     |
| 8  TJ_ADC[8]       | N/A  N/A  | R  256.         |            |     |     |
| 7  TJ_ADC[7]       | N/A  N/A  | R  128.         |            |     |     |
These bits indicate the result of
6  TJ_ADC[6]  N/A  N/A  R  64.  the  ADC  conversion  for  the
|               |           |         | j u n c ti o n |  t e m p e r a t u r e   | ( T ) .  T  c a n     |
| ------------- | --------- | ------- | -------------- | ------------------------ | --------------------- |
| 5  TJ_ADC[5]  | N/A  N/A  | R  32.  |                |                          | J J                   |
|               |           |         | b e   c a l cu | l a te d   w i t h   t h | e   f o l lo w in g   |
| 4  TJ_ADC[4]  | N/A  N/A  | R  16.  | equation:      |                          |                       |
TJ = 314 - 0.5703 x REG2Ah,
| 3  TJ_ADC[3]  | N/A  N/A  | R  8.  |     |     |     |
| ------------- | --------- | ------ | --- | --- | --- |
bits[9:0]
| 2  TJ_ADC[2]  | N/A  N/A  | R  4.  |     |     |     |
| ------------- | --------- | ------ | --- | --- | --- |
| 1  TJ_ADC[1]  | N/A  N/A  | R  2.  |     |     |     |
| 0  TJ_ADC[0]  | N/A  N/A  | R  1.  |     |     |     |
REG2Bh: ADC Result of the Battery Discharge Current in Source Mode
Reset by
| Bit  Name  | Default  | R/W  Description  | Comment  |     |     |
| ---------- | -------- | ----------------- | -------- | --- | --- |
WTD
| [15:10]  RESERVED    | N/A  N/A  | N/A  Reserved.  | Reserved.  |     |     |
| -------------------- | --------- | --------------- | ---------- | --- | --- |
| 9  IBATT_DIS_ADC[9]  | N/A  N/A  | R  6400mA.      |            |     |     |
| 8  IBATT_DIS_ADC[8]  | N/A  N/A  | R  3200mA.      |            |     |     |
| 7  IBATT_DIS_ADC[7]  | N/A  N/A  | R  1600mA.      |            |     |     |
| 6  IBATT_DIS_ADC[6]  | N/A  N/A  | R  800mA.       |            |     |     |
These bits indicate the result of
| 5  IBATT_DIS_ADC[5]  | N/A  N/A  | R  400mA.  |           |             |           |
| -------------------- | --------- | ---------- | --------- | ----------- | --------- |
|                      |           |            | the  ADC  | conversion  | for  the  |
4  IBATT_DIS_ADC[4]  N/A  N/A  R  200mA.  battery discharge current.
| 3  IBATT_DIS_ADC[3]  | N/A  N/A  | R  100mA.   |     |     |     |
| -------------------- | --------- | ----------- | --- | --- | --- |
| 2  IBATT_DIS_ADC[2]  | N/A  N/A  | R  50mA.    |     |     |     |
| 1  IBATT_DIS_ADC[1]  | N/A  N/A  | R  25mA.    |     |     |     |
| 0  IBATT_DIS_ADC[0]  | N/A  N/A  | R  12.5mA.  |     |     |     |
  57
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |     |     |
| ---------------- | --- | ------------------- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REG2Ch: ADC Result of the Output Voltage in Source Mode
Reset by
| Bit  Name  | Default  | R/W  Description  | Comment  |
| ---------- | -------- | ----------------- | -------- |
WTD
| [15:10]  RESERVED  | N/A  N/A  | N/A  Reserved.  | Reserved.  |
| ------------------ | --------- | --------------- | ---------- |
| 9  VIN_SRC_ADC[9]  | N/A  N/A  | R  10240mV.     |            |
| 8  VIN_SRC_ADC[8]  | N/A  N/A  | R  5120mV.      |            |
| 7  VIN_SRC_ADC[7]  | N/A  N/A  | R  2560mV.      |            |
| 6  VIN_SRC_ADC[6]  | N/A  N/A  | R  1280mV.      |            |
5  VIN_SRC_ADC[5]  N/A  N/A  R  640mV.  These  bits  indicate  the  ADC
conversion of the output voltage
| 4  VIN_SRC_ADC[4]  | N/A  N/A  | R  320mV.  |     |
| ------------------ | --------- | ---------- | --- |
at IN pin in source mode
| 3  VIN_SRC_ADC[3]  | N/A  N/A  | R  160mV.  |     |
| ------------------ | --------- | ---------- | --- |
| 2  VIN_SRC_ADC[2]  | N/A  N/A  | R  80mV.   |     |
| 1  VIN_SRC_ADC[1]  | N/A  N/A  | R  40mV.   |     |
| 0  VIN_SRC_ADC[0]  | N/A  N/A  | R  20mV.   |     |
REG2Dh: ADC Result of the Output Current in Source Mode
Reset by
| Bit  Name  | Default  | R/W  Description  | Comment  |
| ---------- | -------- | ----------------- | -------- |
WTD
| [15:8]  RESERVED   | N/A  N/A  | N/A  Reserved.  | Reserved.  |
| ------------------ | --------- | --------------- | ---------- |
| 9  IIN_SRC_ADC[9]  | N/A  N/A  | R  3200mA.      |            |
| 8  IIN_SRC_ADC[8]  | N/A  N/A  | R  1600mA.      |            |
| 7  IIN_SRC_ADC[7]  | N/A  N/A  | R  800mA.       |            |
| 6  IIN_SRC_ADC[6]  | N/A  N/A  | R  400mA.       |            |
These bits indicate the result of
| 5  IIN_SRC_ADC[5]  | N/A  N/A  | R  200mA.  |     |
| ------------------ | --------- | ---------- | --- |
the  ADC  conversion  for  the
4  IIN_SRC_ADC[4]  N/A  N/A  R  100mA.  output current in source mode.
| 3  IIN_SRC_ADC[3]  | N/A  N/A  | R  50mA.    |     |
| ------------------ | --------- | ----------- | --- |
| 2  IIN_SRC_ADC[2]  | N/A  N/A  | R  25mA.    |     |
| 1  IIN_SRC_ADC[1]  | N/A  N/A  | R  12.5mA.  |     |
| 0  IIN_SRC_ADC[0]  | N/A  N/A  | R  6.25mA.  |     |

  58
| MP2760 Rev. 1.2  |     | MonolithicPower.com |     |
| ---------------- | --- | ------------------- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     | © 2023 MPS. All Rights Reserved.  |     |     |
| --- | --------------------------------- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
| APPLICATION INFORMATION  |     |     |     |     |     |     |     |     |     |     |     |     |     |     |
| ------------------------ | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
Selecting the Input Capacitor  The inductor ripple current (I ) depends on
RIPPLE
|      |        |            |     |          |      |          |     | the  input  | voltage  |     | (V ),  | the  output  |     | system  |
| ---- | ------ | ---------- | --- | -------- | ---- | -------- | --- | ----------- | -------- | --- | ------ | ------------ | --- | ------- |
| The  | input  | capacitor  |     | absorbs  | the  | maximum  |     |             |          |     | IN     |              |     |         |
ripple current from the PWM converter. In buck  voltage  (V ),  the  switching  frequency  (f )
|     |     |     |     |     |     |     |     |     | SYS |     |     |     |     | SW  |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
and the inductance (L).
mode, the input current is discontinuous. The
input  RMS  ripple  current  (I CIN_RMS )  can  be  The  inductance  (L)  in  buck  mode  can  be
calculated with Equation (3):
calculated with Equation (6):
|     |     |     |     | V   | x ( V − | V   | )   |     |     |     |       |       |     |     |
| --- | --- | --- | --- | --- | ------- | --- | --- | --- | --- | --- | ----- | ----- | --- | --- |
|     |     |     |     |     |         |     |     |     |     | V   | x ( V | - V ) |     |     |
IC = IS x S Y S IN S Y S       (3)  L = S Y S INx S Y Sx                 (6)
|     | IN  | _ R M S | Y S |     | V   |     |     |     |     | IR     |             | V fS |     |     |
| --- | --- | ------- | --- | --- | --- | --- | --- | --- | --- | ------ | ----------- | ---- | --- | --- |
|     |     |         |     |     |     |     |     |     |     | IP P L | E _ B U C K | IN W |     |     |
IN
Table 5 lists how to select the inductance based
The worst-case RMS ripple current occurs at
50%  duty  cycle.  The  SYS  voltage  (V )  is  on different voltages in buck mode.
SYS
about 8V while the battery is configured for 2
Table 5: Inductor Values in Buck Mode
cells, so the worst-case condition occurs when
|     |     |     |     |     |     |     |     | Specs  |     | Inductance Selection  |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | ------ | --- | --------------------- | --- | --- | --- | --- |
input is between 15V and 20V.
Conditions
|     |     |     |     |     |     |     |     | V IN   |     |     |     | L MIN   | L   | I SAT   |
| --- | --- | --- | --- | --- | --- | --- | --- | ------ | --- | --- | --- | ------- | --- | ------- |
Low-ESR ceramic capacitors with X7R or X5R
I  = 6A,
|              |     |      |              |     |     |          |        | 9V   | SYS |     | 0.5μH  | 1.5μH  |     | >7.0A  |
| ------------ | --- | ---- | ------------ | --- | --- | -------- | ------ | ---- | --- | --- | ------ | ------ | --- | ------ |
| dielectrics  |     | are  | recommended  |     | to  | be  the  | input  |      |     |     |        |        |     |        |
|              |     |      |              |     |     |          |        | 12V  | I   |  =  | 1.5μH  | 1.5μH  |     | >9.0A  |
RIPPLE_BUCK
| decoupling capacitor,                            |     |     |     | and  | their voltage  |     | rating  |      |                 |     |           |        |     |        |
| ------------------------------------------------ | --- | --- | --- | ---- | -------------- | --- | ------- | ---- | --------------- | --- | --------- | ------ | --- | ------ |
|                                                  |     |     |     |      |                |     |         | 15V  | 50% x I         |     | ,  2.1μH  | 2.5μH  |     | >8.5A  |
| must exceed the normal input voltage level. For  |     |     |     |      |                |     |         |      |                 | SYS |           |        |     |        |
|                                                  |     |     |     |      |                |     |         | 20V  | f SW  = 600kHz  |     | 2.7μH     | 2.5μH  |     | >9.2A  |
example, if there is a 20V input voltage, it is
recommended to use a capacitor with a voltage
The required inductance (L) in boost mode can
rating  that  is  at  least  25V.  These  capacitors  be estimated with Equation (7):
should be placed as close as possible to the IN
|     |     |     |     |     |     |     |     |     |     | V x | ( V − | V ) |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ----- | --- | --- | --- |
and PGND pins. For input current limits up to          INx S YIR S IN                 (7)
L =
| 3A, it is recommended to use one 1μF capacitor  |     |     |     |     |     |     |     |     |     | V fS  | x      |                 |     |     |
| ----------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ----- | ------ | --------------- | --- | --- |
|                                                 |     |     |     |     |     |     |     |     |     | S Y S | W IP P | L E _ B O O S T |     |     |
and five 10μF capacitors.
Table 6 lists how to select the inductance based
VCC Decoupling Capacitor
on different voltages in boost mode.
| VCC  | is  | an  internal  | LDO  |     | output.  | An  | external  |     |     |     |     |     |     |     |
| ---- | --- | ------------- | ---- | --- | -------- | --- | --------- | --- | --- | --- | --- | --- | --- | --- |
Table 6: Inductor Values in Boost Mode
| 4.7μF                    | decoupling  |      | capacitor   |     | must  | be         | placed  |        |             |                       |     |     |     |     |
| ------------------------ | ----------- | ---- | ----------- | --- | ----- | ---------- | ------- | ------ | ----------- | --------------------- | --- | --- | --- | --- |
|                          |             |      |             |     |       |            |         | Specs  |             | Inductance Selection  |     |     |     |     |
| between                  |             | VCC  | and  AGND,  |     | and   | as  close  | as      |        |             |                       |     |     |     |     |
| possible to these pins.  |             |      |             |     |       |            |         | V      | Conditions  |                       |     | L   | L   | I   |
|                          |             |      |             |     |       |            |         | IN     |             |                       |     | MIN |     | SAT |
I SYS  = 6A,
Selecting the Inductor
|     |     |     |     |     |     |     |     |     | I RIPPLE_BOOST |     |  =  |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | -------------- | --- | --- | --- | --- | --- |
The MP2760 can operate in buck more or boost  5V  1.1μH  1.5μH  >8A
|     |     |     |     |     |     |     |     |     | 50% x I |     | ,   |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | ------- | --- | --- | --- | --- | --- |
SYS
mode, so the inductor current is equal to either
f  = 600kHz
| the charging current (I |     |     |     | ) or the input current  |     |     |     |     | SW  |     |     |     |     |     |
| ----------------------- | --- | --- | --- | ----------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
CHG
(I IN ).  The  inductor  saturation  current  should  If  V   is  about  8V  while  the  battery  is
SYS
exceed the larger value between I  and I ,  configured  for  2  cells,  a  1.5μH  inductor  with
|     |     |     |     |     |     | IN  | CHG |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
plus  half  of  the  ripple  current.  The  inductor  a >7.5A saturation current is recommended for
| current ripple for buck mode (I |     |     |     |     |     |     | ) and  | most specifications.  |     |     |     |     |     |     |
| ------------------------------- | --- | --- | --- | --- | --- | --- | ------ | --------------------- | --- | --- | --- | --- | --- | --- |
RIPPLE_BUCK
| boost  | mode  | (I  |     | )   | can  | be  calculated  |     |     |     |     |     |     |     |     |
| ------ | ----- | --- | --- | --- | ---- | --------------- | --- | --- | --- | --- | --- | --- | --- | --- |
RIPPLE_BOOST For applications that can support a higher ripple
with Equation (4) and Equation (5), respectively:
current, a lower-value inductor can be used to
|     |     |             | V     | x(V  | −V     | )                |     | reduce PCB size.  |     |     |     |     |     |     |
| --- | --- | ----------- | ----- | ---- | ------ | ---------------- | --- | ----------------- | --- | --- | --- | --- | --- | --- |
|     | I   |             | = SYS |      | IN SYS |             (4)  |     |                   |     |     |     |     |     |     |
|     |     | RIPPLE_BUCK |       | V xf | xL     |                  |     |                   |     |     |     |     |     |     |
Selecting the Output Capacitor
|     |     |              |     | IN  | SW    |                      |     |                                |               |         |       |                |             |      |
| --- | --- | ------------ | --- | --- | ----- | -------------------- | --- | ------------------------------ | ------------- | ------- | ----- | -------------- | ----------- | ---- |
|     |     |              |     |     |       |                      |     | The output system capacitor (C |               |         |       | ) should have  |             |      |
|     |     |              | V   | x(V | −V    | )                    |     |                                |               |         |       | SYS            |             |      |
|     |     |              |     | IN  | SYS   | IN              (5)  |     |                                |               |         |       |                |             |      |
|     | I   |              | =   |     |       |                      |     | a  ripple                      | current       | rating  | that  | can            | absorb      | the  |
|     |     | RIPPLE_BOOST |     | V   | xf xL |                      |     |                                |               |         |       |                |             |      |
|     |     |              |     |     |       |                      |     | output                         | AC  current,  |         | as    | well  as       | sufficient  |      |
|     |     |              |     | SYS | SW    |                      |     |                                |               |         |       |                |             |      |

|                  |     |     |     |     |     |     |                     |     |     |     |     |     |     | 59  |
| ---------------- | --- | --- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     |     |     |     | MonolithicPower.com |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
capacitance  to  maintain  the  small  output  The  battery  current  loop  limits  the  battery’s
voltage ripple. In the boost mode, the output  charge  current  and  discharge  current.  The
current  is  discontinuous  and  dominates  the  battery  current  is  sensed  through  SRP  and
| output RMS ripple current (I |     |     |     |     | CSYS_BOOST | ), which  |     | SRN.   |     |     |     |     |     |     |     |
| ---------------------------- | --- | --- | --- | --- | ---------- | --------- | --- | ------ | --- | --- | --- | --- | --- | --- | --- |
can be calculated with Equation (8)
NTC Sense Resistor Divider
V  ( V − V ) In  real  applications,  an  external  negative
|     | IC    |             | = IS | x   | IN S Y S | IN      (8)  |     |              |     |              |      |          |             |        |      |
| --- | ----- | ----------- | ---- | --- | -------- | ------------ | --- | ------------ | --- | ------------ | ---- | -------- | ----------- | ------ | ---- |
|     |       |             |      |     |          |              |     | temperature  |     | coefficient  |      | (NTC)    | thermistor  |        | is   |
|     | S Y S | _ B O O S T | Y S  |     | V        |              |     |              |     |              |      |          |             |        |      |
|     |       |             |      |     | IN       |              |     | placed       |     | close  to    | the  | battery  | to          | sense  | the  |
battery’s temperature. The MP2760 measures
| The  | worst-case  |     | output  |     | RMS  ripple  | current  |     |     |     |     |     |     |     |     |     |
| ---- | ----------- | --- | ------- | --- | ------------ | -------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
occurs  at  the  lowest  V   input  voltage.  The  the  battery  temperature  by  monitoring  the
BUS
voltage ratio between the NTC and VNTC pins
SYS voltage is approximately 8V for the 2-cell
battery configuration, so the worst case is the  (see Figure 10 on page 32). Every temperature
|     |     |     |     |     |     |     |     | corresponds  |     | to  | a  voltage  |     | ratio.  The  | MP2760  |     |
| --- | --- | --- | --- | --- | --- | --- | --- | ------------ | --- | --- | ----------- | --- | ------------ | ------- | --- |
5V source mode condition. Low-ESR ceramic
capacitors, such as X7R or X5R, are preferred  has  four  temperature  thresholds  to  satisfy
JEITA requirements.
for the output decoupling capacitor, and should
be placed close to the SYS and PGND pins of
For a given NTC thermistor, the NTC hot and
| the IC.   |     |     |     |     |     |     |     | cold temperature points can be calculated with  |     |     |     |     |     |     |     |
| --------- | --- | --- | --- | --- | --- | --- | --- | ----------------------------------------------- | --- | --- | --- | --- | --- | --- | --- |
Equation (9) and Equation (10), respectively:
| The     | voltage  | rating       |     | of  the  | capacitor  | must    | be  |     |     |     |     |           |     |     |     |
| ------- | -------- | ------------ | --- | -------- | ---------- | ------- | --- | --- | --- | --- | --- | --------- | --- | --- | --- |
| exceed  |          | the  normal  |     | battery  | voltage    | level.  | A   |     |     |     |     |           |     |     |     |
|         |          |              |     |          |            |         |     |     |     | R   | + R |           | V   |     |     |
|         |          |              |     |          |            |         |     |     |     | T 2 | N T | C _ H O T |     |     |     |
capacitor with a 16V or greater voltage rating is  = H O T         (9)
| recommended for 2-cell battery configurations.  |     |     |     |     |     |     |     |     |     | R + R | + R |         | V     |         |     |
| ----------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ----- | --- | ------- | ----- | ------- | --- |
|                                                 |     |     |     |     |     |     |     |     |     | T 1   | T 2 | N T C _ | H O T | V N T C |     |
For a 6A charging current, it is recommended to
|              |      |      |            |     |      |       |       |     |     | R +   | R       |           |       |                    |     |
| ------------ | ---- | ---- | ---------- | --- | ---- | ----- | ----- | --- | --- | ----- | ------- | --------- | ----- | ------------------ | --- |
| use          | one  | 1μF  | capacitor  |     | and  | four  | 22μF  |     |     |       |         |           | V     |                    |     |
|              |      |      |            |     |      |       |       |     |     | T 2   | N T C _ | C O L D   | = C   | O L D        (10)  |     |
| capacitors.  |      |      |            |     |      |       |       |     |     | R + R | + R     |           | V     |                    |     |
|              |      |      |            |     |      |       |       |     |     | T 1 T | 2 N     | T C _ C O | L D V | N T C              |     |
Current Sense
|     |     |     |     |     |     |     |     | Where R |     |     |  is the thermistor value at the  |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | ------- | --- | --- | -------------------------------- | --- | --- | --- | --- |
NTC_HOT
The  MP2760  has  current  loops  to  limit  the  expected hot temperature protection point, and
current and improve the current accuracy and
|     |     |     |     |     |     |     |     | R   |     |   is  the  | thermistor  |     | value  | at  | the  |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ---------- | ----------- | --- | ------ | --- | ---- |
NTC_COLD
loop stability. An external current-sense resistor
|     |     |     |     |     |     |     |     | expected  |     | cold  | temperature  |     | protection  |     | point.  |
| --- | --- | --- | --- | --- | --- | --- | --- | --------- | --- | ----- | ------------ | --- | ----------- | --- | ------- |
is required to sense the average current (see
|     |     |     |     |     |     |     |     | V   |  / V |  and V |      |  / V |  are 23.6% and  |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | ---- | ------ | ---- | ---- | --------------- | --- | --- |
|     |     |     |     |     |     |     |     | HOT |      | VNTC   | COLD |      | VNTC            |     |     |
Figure 19).
74.5%, respectively.
|     |     |     |     |     |     |     |     | By default, V |     |     |  / V | , V  |  / V | , V  |  /   |
| --- | --- | --- | --- | --- | --- | --- | --- | ------------- | --- | --- | ---- | ---- | ---- | ---- | ---- |
|     |     |     |     |     |     |     |     |               |     | HOT | VNTC | WARM |      | VNTC | COOL |
R S x :
|     |     |     |     |           |     |     |     | V                                |   and  | V         |   /  V |      | are  23.6%,  |     | 65.2%,  |
| --- | --- | --- | --- | --------- | --- | --- | --- | -------------------------------- | ------ | --------- | ------ | ---- | ------------ | --- | ------- |
|     |     |     |     | 1 0 m Ω   |     |     |     | VNTC                             |        | COLD      |        | VNTC |              |     |         |
|     |     |     | 2 Ω |           | 2 Ω |     |     | 33.2%, and 74.5%, respectively.  |        |           |        |      |              |     |         |
|     |     |     |     | 1 0 0 n F |     |     |     | Consider                         |        | a  103AT  |        | NTC  | thermistor   | on  | the     |
battery pack, where the thermistor parameters
|     |     |     |       |     |       |     |     | are R    |      |  = 10kΩ, _factor = 3435K. If R |     |          |      |           |  =  |
| --- | --- | --- | ----- | --- | ----- | --- | --- | -------- | ---- | ------------------------------- | --- | -------- | ---- | --------- | --- |
|     |     |     | x x P |     | x x N |     |     |          | 25°C |                                 |     |          |      |           | T1  |
|     |     |     |       |     |       |     |     | 9.845kΩ  |      | and                             | R   | =  60Ω,  | the  | expected  |     |
T2
|     |     |     | M   | P 2 7 6 | 0   |     |     | temperature thresholds (T |     |                |     |     |  = 60°C, T      |     |  =   |
| --- | --- | --- | --- | ------- | --- | --- | --- | ------------------------- | --- | -------------- | --- | --- | --------------- | --- | ---- |
|     |     |     |     |         |     |     |     |                           |     |                |     | HOT |                 |     | WARM |
|     |     |     |     |         |     |     |     | 45°C, T                   |     |  = 10°C, and T |     |     |  = 0°C) can be  |     |      |
|     |     |     |     |         |     |     |     |                           |     | COOL           |     |     | COLD            |     |      |
|     |     |     |     |         |     |     |     | determined.               |     |                |     |     |                 |     |      |
Figure 19: Input Current-Sensing Circuit
|     |     |     |     |     |     |     |     | For simplification, a 10kΩ R |     |     |     |     |  can be used, and  |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | ---------------------------- | --- | --- | --- | --- | ------------------ | --- | --- |
T1
The input current loop limits the current drawn
R  can be replaced with a wire.
| from the USB port. The input current is sensed  |     |     |     |     |     |     |     | T2  |     |     |     |     |     |     |     |
| ----------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
through IAP and IAN.
|                  |     |     |     |     |     |     |                     |     |     |     |     |     |     |     | 60  |
| ---------------- | --- | --- | --- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     |     |     |     | MonolithicPower.com |     |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
PCB Layout Guidelines
| Efficient  PCB  | layout  |     | is  critical  | for  | specified  |     |     |
| --------------- | ------- | --- | ------------- | ---- | ---------- | --- | --- |
noise, efficiency, and stability requirements. A
| 4-layer  layout  | is  | recommended.  |     | For  | the  | best  |     |
| ---------------- | --- | ------------- | --- | ---- | ---- | ----- | --- |
performance, refer to Figure 20 and follow the
guidelines below:
1.  Place the SYS output capacitors as close to
SYS and PGND as possible. Place a small
(such as 0603) 1μF capacitor closer to SYS  C S Y S
| and  PGND                                  |     | than  | the  | 22μF  | capacitors.  |       | C IN |
| ------------------------------------------ | --- | ----- | ---- | ----- | ------------ | ----- | ---- |
| Ground connections must be tied to the IC  |     |       |      |       |              | R S 1 |      |
ground with a short copper trace connection
or PGND plane.
2.  Place the input capacitors as close to IN
and PGND as possible. Place a small (such  C B A T T
| as  0603)  | 1μF   | capacitor  |        | closer  | to  IN       | and  | C V C C |
| ---------- | ----- | ---------- | ------ | ------- | ------------ | ---- | ------- |
| PGND       | than  | the        | other  | 10μF    | capacitors.  |      |         |
Ground connections must be tied to the IC

ground with a short copper trace connection
or PGND plane.  Figure 20: Recommended PCB Layout
| 3.  The  connection  |     | from  | SYS/IN  |     | to  the  | 1μF  |     |
| -------------------- | --- | ----- | ------- | --- | -------- | ---- | --- |
must be routed on the same layer with the
IC, the returning back to PGND also has to
be on the same layer with the IC. Keep the
whole routing loop as small as possible.
| 4.  Connect  | AGND       |     | to   | PGND  | to            | each  |     |
| ------------ | ---------- | --- | ---- | ----- | ------------- | ----- | --- |
| decoupling   | capacitor  |     | via  | a     | single-point  |       |     |
connection.
5.  Place the VCC decoupling capacitor and the
| bootstrap  | capacitors  |              | next  | to  | the  IC  | and  |     |
| ---------- | ----------- | ------------ | ----- | --- | -------- | ---- | --- |
| make       | trace       | connections  |       | as  | short    | as   |     |
possible.
| 6.  A  Kelvin  | connection  |     | is  | required  | for  | the  |     |
| -------------- | ----------- | --- | --- | --------- | ---- | ---- | --- |
current-sense resistor.
| 7.  Route current  |     | sense wires  |     | (IAP and IAN,  |     |     |     |
| ------------------ | --- | ------------ | --- | -------------- | --- | --- | --- |
SRP and SRN) away from switching nodes
such as SW1 and SW2.
  61
| MP2760 Rev. 1.2  |     |     |     |     |     | MonolithicPower.com |     |
| ---------------- | --- | --- | --- | --- | --- | ------------------- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |
| --- | --- | --- | --- | --- | --------------------------------- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL APPLICATION CIRCUITS
|     |     |     |      | C 5 L 1 | C 6 |     |     |     |
| --- | --- | --- | ---- | ------- | --- | --- | --- | --- |
|     |     |     |      | B S     | S B |     |     |     |
|     |     |     | IA P | S W     | W S |     |     |     |
|     |     |     |      | T 1     | 2 T |     |     |     |
|     |     |     |      | 1       | 2   |     |     |     |
IA N
T o  S y s te m
|     |     | R S 1 |     |     |     | S Y S |     |     |
| --- | --- | ----- | --- | --- | --- | ----- | --- | --- |
IN
C 2 C 7 C 8 C 9
|     | C 1 4 C 1 2 C 1 3 | C 1 C 1 1 |     |     |     |           |     |     |
| --- | ----------------- | --------- | --- | --- | --- | --------- | --- | --- |
|     |                   |           |     |     |     | B G A T E |     |     |
|     |                   |           |     | Q 1 | Q 3 |           |     |     |
R B
B A T F E T
|     |     |     | A C G A T E |     |     | S R P |       |     |
| --- | --- | --- | ----------- | --- | --- | ----- | ----- | --- |
|     |     |     | A D P       |     |     |       | R S 2 |     |
|     |     |     |             | Q 2 | Q 4 |       |       |     |
S R N
R 2
F B
|     |     |     |     |         |     | B A T T |     |     |
| --- | --- | --- | --- | ------- | --- | ------- | --- | --- |
|     |     |     |     | M P 2 7 | 6 0 |         |     |     |
R 1
|     |     |     | A D D R |     |     |         | C 3 C 1 0   |     |
| --- | --- | --- | ------- | --- | --- | ------- | ----------- | --- |
|     |     |     |         |     |     | N T C   |             |     |
|     |     |     |         |     |     |         | R T 1 R T 2 |     |
|     |     |     | A C O K |     |     | V N T C |             |     |
S D A
|     | P D  C o n tr | o lle r |     |     |     | T S |     |     |
| --- | ------------- | ------- | --- | --- | --- | --- | --- | --- |
S C L
V C C
|     |     |     | IN T | P G N D | A G N D |     |       |     |
| --- | --- | --- | ---- | ------- | ------- | --- | ----- | --- |
|     |     |     |      |         |         |     | C 4   |     |
|     |     |     |      |         |         |     | N T C |     |

 Figure 21: Typical Application Circuit
Table 7: Key BOM for Figure 21
| Qty  | Ref  | Value  | Description  |     |     |     | Package  | Manufacturer  |
| ---- | ---- | ------ | ------------ | --- | --- | --- | -------- | ------------- |
C1, C11, C12,
| 5   |     | 10μF  | Ceramic capacitor, 25V, X7S  |     |     |     | 0805  | Any  |
| --- | --- | ----- | ---------------------------- | --- | --- | --- | ----- | ---- |
C13, C14
C2, C3, C7,
| 6   |     | 22μF  | Ceramic capacitor, 25V, X5R or X7R  |     |     |     | 0805  | Any  |
| --- | --- | ----- | ----------------------------------- | --- | --- | --- | ----- | ---- |
C8, C9, C10
| 1   | C4  | 4.7μF  | Ceramic capacitor, 10V, X5R or X7R  |     |     |     | 0603  | Any  |
| --- | --- | ------ | ----------------------------------- | --- | --- | --- | ----- | ---- |
2  C5, C6  100nF  Ceramic capacitor, 25V, X5R or X7R  0603  Any
1  L1  1.5μH  Inductor, 1.5μH, low DCR, I SAT  >14A  SMD  Any
| 2   | RS1, RS2  | 10mΩ      | Film resistor, 1%              |     |     |     | 2512       | Any     |
| --- | --------- | --------- | ------------------------------ | --- | --- | --- | ---------- | ------- |
|     |           | SISA14DN- | N-Channel MOSFET, 30V, 5.1mΩ;  |     |     |     | Power PAK  |         |
| 1   | BATFET    |           |                                |     |     |     |            | Vishay  |
|     |           | T1-GE3    | 20A                            |     |     |     | 1212-8     |         |
| 1   | RB        | 5MΩ       | Film resistor, 5%              |     |     |     | 0603       | Any     |

  62
| MP2760 Rev. 1.2  |     |     |     | MonolithicPower.com |     |     |     |     |
| ---------------- | --- | --- | --- | ------------------- | --- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
TYPICAL APPLICATION CIRCUITS (continued)
|     |     |     |         | C5  | C6  |     |     |
| --- | --- | --- | ------- | --- | --- | --- | --- |
|     |     |     | IAP S B | S S | S B |     |     |
|     |     |     | T       | W W | T   |     |     |
|     |     |     | 1       | 1 2 | 2   |     |     |
AFET1 AFET2
IAN
|     |     | RS1 |     |     |     |     | To System |
| --- | --- | --- | --- | --- | --- | --- | --------- |
SYS
IN
C2 C7C8 C9
|     |     | C12 C13 C1 C11 |     |     |       |     |     |
| --- | --- | -------------- | --- | --- | ----- | --- | --- |
| C14 | RA  |                |     |     | BGATE |     |     |
|     |     |                |     | Q1  | Q3    |     |     |
RB
BATFET
|     |     |     | ACGATE |     | SRP |     |     |
| --- | --- | --- | ------ | --- | --- | --- | --- |
|     |     |     | ADP    |     |     |     | RS2 |
|     |     |     |        | Q2  | Q4  |     |     |
|     |     | R2  |        |     | SRN |     |     |
FB
BATT
|     |     | R1  |     | MP2760 |     |     |     |
| --- | --- | --- | --- | ------ | --- | --- | --- |
ADDR
C3 C10
NTC
RT1 RT2
ACOK
VNTC
SDA
TS
PD Controller
SCL
VCC
|     |     |     | INT |     |     | C4  |     |
| --- | --- | --- | --- | --- | --- | --- | --- |
AGND
PGND
NTC

 Figure 22: Typical Application Circuit with Input Disconnect Control
Table 8: Key BOM for Figure 22
| Qty  | Ref  | Value  | Description  |     |     | Package  | Manufacturer  |
| ---- | ---- | ------ | ------------ | --- | --- | -------- | ------------- |
C1, C11, C12,
| 5   |     | 10μF  | Ceramic capacitor, 25V, X7S  |     |     | 0805  | Any  |
| --- | --- | ----- | ---------------------------- | --- | --- | ----- | ---- |
C13, C14
C2, C3, C7,
| 6   |     | 22μF  | Ceramic capacitor, 25V, X5R or X7R  |     |     | 0805  | Any  |
| --- | --- | ----- | ----------------------------------- | --- | --- | ----- | ---- |
C8, C9, C10
| 1   | C4  | 4.7μF  | Ceramic capacitor, 10V, X5R or X7R  |     |     | 0603  | Any  |
| --- | --- | ------ | ----------------------------------- | --- | --- | ----- | ---- |
2  C5, C6  100nF  Ceramic capacitor, 25V, X5R or X7R  0603  Any
| 1   | L1  | 1.5μH  | Inductor, 1.5μH, low DCR, I |     |  >14A  | SMD  | Any  |
| --- | --- | ------ | --------------------------- | --- | ------ | ---- | ---- |
SAT
| 2   | RS1, RS2  | 10mΩ  | Film resistor, 1%  |     |     | 2512  | Any  |
| --- | --------- | ----- | ------------------ | --- | --- | ----- | ---- |
| 2   | RA, RB    | 5MΩ   | Film resistor, 5%  |     |     | 0603  | Any  |
AFET1,
|     |         | SISA14DN- | N-channel MOSFET, 30V, 5.1mΩ,  |     |     | Power PAK  |         |
| --- | ------- | --------- | ------------------------------ | --- | --- | ---------- | ------- |
| 3   | AFET2,  |           |                                |     |     |            | Vishay  |
|     |         | T1-GE3    | 20A                            |     |     | 1212-8     |         |
BATFET
  63
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |     |     |
| ---------------- | --- | --- | ------------------- | --- | --- | --- | --- |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
PACKAGE INFORMATION
TQFN-30 (4mmx5mm)
P IN  1  ID
M A R K IN G
P IN  1  ID
IN D E X  A R E A
|     | T O P  V I E W |     | B O | T T O M  V I E W |     |
| --- | -------------- | --- | --- | ---------------- | --- |
S ID E  V IE W
N12M34 O T E :
|             |                  |                  | ) A L L  D IM  | E N S IO N S  A R      | E  IN  M IL L IME E T.0 E8 R  S . |
| ----------- | ---------------- | ---------------- | -------------- | ---------------------- | --------------------------------- |
|             |                  |                  | ) LIL E A D  C | O P L A N A R IT Y     |  S H A L L  B  0                  |
|             |                  |                  | L IM E T       | E R S  M A X .         |                                   |
|             |                  |                  | ) J E D E C    |  R E F E R E N C E  IS |  M O -2 2 0 .                     |
|             |                  |                  | ) D R A W IN   | G  IS  N O T  T O      |  S C A L E .                      |
| R E C O M M | E N D E D  L A N | D  P A T T E R N |                |                        |                                   |

  64
MP2760 Rev. 1.2  MonolithicPower.com
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
  © 2023 MPS. All Rights Reserved.

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
CARRIER INFORMATION

|     |     | P in 1 |     | 1       | 1       | 1                        | 1       |     |
| --- | --- | ------ | --- | ------- | ------- | ------------------------ | ------- | --- |
|     |     |        |     | A B C D | A B C D | A B C D                  | A B C D |     |
|     |     |        |     |         |         | F e e d  D ire c tio n   |         |     |

|              |              |     |           |     |           |           | Carrier  | Carrier  |
| ------------ | ------------ | --- | --------- | --- | --------- | --------- | -------- | -------- |
|              | Package      |     | Quantity  |     | Quantity  | Reel      |          |          |
| Part Number  |              |     |           |     |           |           | Tape     | Tape     |
|              | Description  |     | /Reel     |     | /Tube     | Diameter  |          |          |
|              |              |     |           |     |           |           | Width    | Pitch    |
TQFN-30
| MP2760GVT-xxxx-Z  |     |     | 5000  |     | N/A  | 13in  | 12mm  | 8mm  |
| ----------------- | --- | --- | ----- | --- | ---- | ----- | ----- | ---- |
(4mmx5mm)
|                  |     |     |                     |     |     |     |     | 65  |
| ---------------- | --- | --- | ------------------- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REVISION HISTORY
| Revision #  | Revision Date  | Description                                     |                  |     |                  |     |             |     |         | Pages Updated  |     |
| ----------- | -------------- | ----------------------------------------------- | ---------------- | --- | ---------------- | --- | ----------- | --- | ------- | -------------- | --- |
| 1.0         | 10/28/2021     | Initial Release                                 |                  |     |                  |     |             |     |         |                | -   |
|             |                | Updated the charged device model (CDM) to 750V  |                  |     |                  |     |             |     |         |                | 6   |
|             |                | Updated                                         | the  electrical  |     | characteristics  |     | conditions  |     | (V BATT |   =            |     |
7–15
3.7V/cell)
|     |     | Changed  | “Battery  | current  | in  | shipping  | mode”  |     | to  “Battery  |     |     |
| --- | --- | -------- | --------- | -------- | --- | --------- | ------ | --- | ------------- | --- | --- |
13
standby current”
|     |     | Updated the test conditions for the battery quiescent current  |             |     |         |                  |     |          |     |      | 14  |
| --- | --- | -------------------------------------------------------------- | ----------- | --- | ------- | ---------------- | --- | -------- | --- | ---- | --- |
|     |     | Updated                                                        | the  SMBus  |     | Timing  | Characteristics  |     | section  |     | and  |     |
15
deleted the repeated items
Change the axis-X of Efficiency vs. Charge current in charge
| 1.1  | 8/8/2022  |          |     |         |       |         |          |     |       |     |     |
| ---- | --------- | -------- | --- | ------- | ----- | ------- | -------- | --- | ----- | --- | --- |
|      |           | mode  (V |     | =  4V)  | from  | “INPUT  | VOLTAGE  |     | (V)”  | to  | 16  |
BATT
“CHARGE CURRENT (A)”
|     |     | Changed “OTG” to “SRC”                         |                                                     |     |     |     |     |     |     |     | 19–50  |
| --- | --- | ---------------------------------------------- | --------------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | ------ |
|     |     | Updated the REG06h, bit[7] name                |                                                     |     |     |     |     |     |     |     | 39     |
|     |     | Updated the REG0Ah comments                    |                                                     |     |     |     |     |     |     |     | 41     |
|     |     | Updated the REG12h, bit[6] comment             |                                                     |     |     |     |     |     |     |     | 49     |
|     |     | Changed REG16h, bits[15:14] = 00 to “Standby”  |                                                     |     |     |     |     |     |     |     | 51     |
|     |     | Updated the REG16h and REG17h comments         |                                                     |     |     |     |     |     |     |     | 51–53  |
|     |     | Updated table numbers                          |                                                     |     |     |     |     |     |     |     | 31–67  |
|     |     | Updated V                                      | OUT  in source mode to IN output voltage in source  |     |     |     |     |     |     |     |        |
1, 6, 12, 34
|     |     | mode (V | )   |     |     |     |     |     |     |     |     |
| --- | --- | ------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
IN_SRC
|     |     | Updated I |  in source mode to IN output current in source  |     |     |     |     |     |     |     |            |
| --- | --- | --------- | ----------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | ---------- |
|     |     |           | OUT                                             |     |     |     |     |     |     |     | 1, 13, 34  |
|     |     | mode (I   | )                                               |     |     |     |     |     |     |     |            |
IN_SRC
Updated the configurable output voltage from 3V to 21V to
1, 26
4V to 21V
|     |     | Added                                                 | the  default  | codes  | for              | 1-cell  | to  | 4-cell     | applications  |     |     |
| --- | --- | ----------------------------------------------------- | ------------- | ------ | ---------------- | ------- | --- | ---------- | ------------- | --- | --- |
|     |     | (MP2760GVT-010A,                                      |               |        | MP2760GVT-000A,  |         |     | MP2760GVT- |               |     |     |
|     |     | 030A, and MP2760GVT-040A, respectively), removed the  |               |        |                  |         |     |            |               |     | 3   |
note regarding the former “-0000” default code, and made
formatting updates in the Ordering Information section
Updated the descriptions of the VCC, ADDR, BST2, BST1,
5–6
ACGATE, and FB pins in the Pin Functions section
|      |            | Updated the ADDR connection in Figure 2  |     |     |     |     |     |     |     |     | 25  |
| ---- | ---------- | ---------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1.2  | 6/15/2023  |                                          |     |     |     |     |     |     |     |     |     |
Added the HS-FET as well as a definition for the LS-FET to
30
the Cycle-by-Cycle MOSFET Current Limit section
Updated the condition for asserting an interrupt (INT) to “if
|     |     | the battery temperature is below V |              |             |     |      |  or above V |      | ” in the    |     |     |
| --- | --- | ---------------------------------- | ------------ | ----------- | --- | ---- | ----------- | ---- | ----------- | --- | --- |
|     |     |                                    |              |             |     | HOT  |             |      | COLD        |     |     |
|     |     | Battery                            | Temperature  | Monitoring  |     | via  | the         | NTC  | Thermistor  |     | 33  |
section; updated 0.1V/V and 0.1A/A to 0.1V/A in the IMON
Function section
|     |     | Updated  | the  quiescent  |     | current  | from  | 32µA  | to  | 33μA,  | and  |     |
| --- | --- | -------- | --------------- | --- | -------- | ----- | ----- | --- | ------ | ---- | --- |
34
made a minor copyedit in the Battery Standby Mode section
|     |     | Updated  | the  register  |          | reference  | from            | “REG18h~19h”  |     |       | to     |     |
| --- | --- | -------- | -------------- | -------- | ---------- | --------------- | ------------- | --- | ----- | ------ | --- |
|     |     | “REG18h  | and            | REG19h”  | in         | the  Interrupt  |               | to  | Host  | (INT)  |     |
section; updated the description (added references to the
35
OTP address, REG05h, bits[6:3], and the universal address,
|     |     | 5Ch),  updated  |     | Figure  | 14,  and  | removed  |     | Table  | 5   | in  the  |     |
| --- | --- | --------------- | --- | ------- | --------- | -------- | --- | ------ | --- | -------- | --- |
Address section (previously Address Pin section)
|                  |     |     |     |                     |     |     |     |     |     |     | 66  |
| ---------------- | --- | --- | --- | ------------------- | --- | --- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     |     | MonolithicPower.com |     |     |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.  |     |     |     |     |     |     |     |     |
| --- | --- | --- | --------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- |

MP2760 – BUCK-BOOST CHARGER WITH NVDC AND I2C FOR 1 TO 4 CELLS IN SERIES
REVISION HISTORY (continued)
| Revision #  | Revision Date  | Description                                |     |     |     |     | Pages Updated  |     |
| ----------- | -------------- | ------------------------------------------ | --- | --- | --- | --- | -------------- | --- |
|             |                | Moved Figure 16, Figure 17, and Figure 18  |     |     |     |     | 36             |     |
Corrected the numbering of Note 6 and Note 7 (previously
37
Note 7 and Note 8) and updated Note 6
|     |     | Added             | the  default  | configuration  | for  2-cell       | applications  |     |     |
| --- | --- | ----------------- | ------------- | -------------- | ----------------- | ------------- | --- | --- |
|     |     | (MP2760GVT-000A)  |               | to  the        | section  header;  | updated       |     |     |
38
ADDR[3:0] (previously ADDR[6:3]), and reserved bit[7] and
bits[2:0] in REG05h
    Updated the numbering of Table 5 and Table 6 (previously
59
Table 6 and Table 7, respectively)
|     |     | Updated the V                                          | HOT |  / V VNTC  value from 25% to 23.6%, and  |     |     |     |     |
| --- | --- | ------------------------------------------------------ | --- | ---------------------------------------- | --- | --- | --- | --- |
|     |     | updated the 103AT thermistor example in the NTC Sense  |     |                                          |     |     | 60  |     |
Resistor Divider section
|     |     | Removed  | R3  and  | updated  the  | numbering  | of  Table  | 7   |     |
| --- | --- | -------- | -------- | ------------- | ---------- | ---------- | --- | --- |
62
(previously Table 8)
|     |     | Updated the numbering of Table 8 (previously Table 9)  |     |     |     |     | 63  |     |
| --- | --- | ------------------------------------------------------ | --- | --- | --- | --- | --- | --- |

Notice: The information in this document is subject to change without notice. Please contact MPS for current specifications.
Users should warrant and guarantee that third-party Intellectual Property rights are not infringed upon when integrating MPS
products into any application. MPS will not assume any legal responsibility for any said applications.
|                  |     |     |                     |     |     |     |     | 67  |
| ---------------- | --- | --- | ------------------- | --- | --- | --- | --- | --- |
| MP2760 Rev. 1.2  |     |     | MonolithicPower.com |     |     |     |     |     |
6/15/2023  MPS Proprietary Information. Patent Protected. Unauthorized Photocopy and Duplication Prohibited.
|     |     |     | © 2023 MPS. All Rights Reserved.   |     |     |     |     |     |
| --- | --- | --- | ---------------------------------- | --- | --- | --- | --- | --- |