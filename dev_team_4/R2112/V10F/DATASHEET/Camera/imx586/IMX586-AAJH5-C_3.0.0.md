# IMX586-AAJH5-C_3.0.0

- 源文件: `IMX586-AAJH5-C_3.0.0.pdf`
- 转换方式: `pdftotext -layout`

## 第 1 页

Diagonal 8.000 mm (Type 1/2.0) 48Mega-Pixel CMOS Image Sensor with Square Pixel
for Color Cameras

                                                              IMX586-AAJH5-C
General description and application

        IMX586 is a diagonal 8.000 mm (Type 1/2.0) 48 Mega-pixel CMOS active pixel type stacked image sensor with a
        square pixel array. It adopts Sony's back-illuminated and stacked CMOS image sensor to achieve high speed image
        capturing by column parallel A/D converter circuits and high sensitivity and low noise image (comparing with
        conventional CMOS image sensor) through the backside illuminated imaging pixel structure. R, G, and B pigment
        primary color mosaic filter is employed. It operates with five power supply voltages: analog 2.9 V and 1.8V, digital 1.1
        V, PLL-PHY 1.1V and 1.8 V for input/output interface and achieves low power consumption.
        In addition, this product is designed for use in cellular phone and tablet PC. When using this for another application,
        Sony Semiconductor Solutions Corporation does not guarantee the quality and reliability of product. Therefore, don’t
        use this for applications other than cellular phone and tablet PC. Consult your Sony Semiconductor Solutions
        Corporation sales representative if you have any questions.

Functions and Features

        ◆ Back-illuminated and stacked CMOS image sensor
        ◆ Quad Bayer Coding color filter arrangement
        ◆ Phase Detection Auto Focus (PDAF)
        ◆ High Frame Rate 30fps@Full resolution (QBC Re-mosaic) / 30fps@QBC-HDR / 120fps@2x2 Adjacent Pixel
          Binning (16:9) / 240fps@2x2 Adjacent Pixel Binning V2H2(16:9)
        ◆ High signal to noise ratio(SNR)
        ◆ Dual sensor synchronization operation
        ◆ Built-in 2D Dynamic Defect Pixel Correction
        ◆ Lens Shading Correction (LSC)
        ◆ Built-in temperature sensor
        ◆ Output video format of RAW10/8, COMP8
        ◆ QBC Re-mosaic function
        ◆ QBC HDR function
        ◆ Two PLLs for independent clock generation for pixel control and data output interface
        ◆ CSI-2 serial data output
           MIPI D-PHY 2lane/4lane, Max. 2.5Gbps/lane, D-PHY spec. ver. 1.2 compliant
           MIPI C-PHY 1/2/3trio, Max 2.5Gsps/Trio, C-PHY spec ver. 1.0 compliant
        ◆ 2-wire serial communication (Supports I2C "Fast mode" and "Fast-mode Plus")
        ◆ 28K bit of OTP ROM for users

Sony Semiconductor Solutions Corporation reserves the right to change products and specifications without prior notice.
This information does not convey any license by any implication or otherwise under any patents or other right.
Application circuits shown, if any, are typical examples illustrating the operation of the devices. Sony Semiconductor Solutions
Corporation cannot assume responsibility for any problems arising out of the use of these circuits.

                                                        1                                                                          E18Y10B9Z
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 2 页

IMX586-AAJH5-C

Device Structure

      ◆ CMOS image sensor
      ◆ Image size                       : Diagonal 8.000 mm (Type 1/2.0)
      ◆ Total number of pixels           : 8032 (H) × 6248 (V) approx. 50.18 M pixels
      ◆ Number of effective pixels       : 8032 (H) × 6088 (V) approx. 48.89 M pixels
      ◆ Number of active pixels          : 8000 (H) × 6000 (V) approx. 48.00 M pixels
      ◆ Chip size                        : 7.504 mm (H) × 5.659 mm (V)
      ◆ Unit cell size                   : 0.80 μm (H) × 0.80 μm (V)
      ◆ Substrate material               : Silicon

Absolute Maximum Ratings

                                 Item                        Symbol           Ratings      Unit       notes
       Supply voltage (analog1)                        VANA1                -0.3 to +4.2    V
       Supply voltage (analog2)                        VANA2               -0.3 to +2.52    V
       Supply voltage (digital1, digital2(PLL-PHY))    VDIG1,2             -0.3 to +1.54    V       refer to
       Supply voltage (interface)                      VIF                 -0.3 to +2.52    V       VSS level

       Input voltage (digital)                         VI                  -0.3 to +2.52    V
       Output voltage (digital)                        VO                  -0.3 to +2.52    V
       Guaranteed Operating temperature                TOPR                  -20 to +70    ˚C
       Guaranteed storage temperature                  TSTG                  -30 to +80    ˚C
       Guaranteed performance temperature              TSPEC                 -20 to +60    ˚C

Recommended Operating Voltage

                                 Item                        Symbol           Ratings      Unit       notes
       Supply voltage (analog1)                        VANA1                 2.9 ± 0.1      V
       Supply voltage (analog2)                        VANA2                 1.8 ± 0.1      V       refer to
       Supply voltage (digital1, digital2(PLL-PHY))    VDIG1,2               1.1 ± 0.1      V       VSS level

       Supply voltage (interface)                      VIF                   1.8 ± 0.1      V

                                                        2
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 3 页

IMX586-AAJH5-C

USE RESTRICTION NOTICE

      This USE RESTRICTION NOTICE ("Notice") is for customers who are considering or currently using the
      image sensor products ("Products") set forth in this specifications book. Sony Semiconductor Solutions
      Corporation ("SSS") may, at any time, modify this Notice which will be available to you in the latest
      specifications book for the Products. You should abide by the latest version of this Notice. If a SSS
      subsidiary or distributor has its own use restriction notice on the Products, such a use restriction notice will
      additionally apply between you and the subsidiary or distributor. You should consult a sales representative of
      the subsidiary or distributor of SSS on such a use restriction notice when you consider using the Products.

      Use Restrictions
       The Products are intended for incorporation into such general electronic equipment as office products,
        communication products, measurement products, and home electronics products in accordance with
        the terms and conditions set forth in this specifications book and otherwise notified by SSS from time
        to time.
       You should not use the Products for critical applications which may pose a life- or injury-threatening
        risk or are highly likely to cause significant property damage in the event of failure of the Products. You
        should consult your sales representative beforehand when you consider using the Products for such
        critical applications. In addition, you should not use the Products in weapon or military equipment.
       SSS disclaims and does not assume any liability and damages arising out of misuse, improper use,
        modification, use of the Products for the above-mentioned critical applications, weapon and military
        equipment, or any deviation from the requirements set forth in this specifications book.

      Design for Safety
       SSS is making continuous efforts to further improve the quality and reliability of the Products; however,
        failure of a certain percentage of the Products is inevitable. Therefore, you should take sufficient care
        to ensure the safe design of your products such as component redundancy, anti-conflagration features,
        and features to prevent mis-operation in order to avoid accidents resulting in injury or death, fire or
        other social damage as a result of such failure.

      Export Control
       If the Products are controlled items under the export control laws or regulations of various countries,
        approval may be required for the export of the Products under the said laws or regulations.
        You should be responsible for compliance with the said laws or regulations.

      No License Implied
       The technical information shown in this specifications book is for your reference purposes only. The
        availability of this specifications book shall not be construed as giving any indication that SSS and its
        licensors will license any intellectual property rights in such information by any implication or otherwise.
        SSS will not assume responsibility for any problems in connection with your use of such information or
        for any infringement of third-party rights due to the same. It is therefore your sole legal and financial
        responsibility to resolve any such problems and infringement.

      Governing Law
       This Notice shall be governed by and construed in accordance with the laws of Japan, without reference
        to principles of conflict of laws or choice of laws. All controversies and disputes arising out of or relating
        to this Notice shall be submitted to the exclusive jurisdiction of the Tokyo District Court in Japan as the
        court of first instance.

      Other Applicable Terms and Conditions
       The terms and conditions in the SSS additional specifications, which will be made available to you when
        you order the Products, shall also be applicable to your use of the Products as well as to this
        specifications book. You should review those terms and conditions when you consider purchasing
        and/or using the Products.

                                                                                                             General-0.0.9

                                                        3
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 4 页

IMX586-AAJH5-C

Contents

General description and application ....................................................................................................................................... 1
Functions and Features.......................................................................................................................................................... 1
Device Structure ..................................................................................................................................................................... 2
Absolute Maximum Ratings .................................................................................................................................................... 2
Recommended Operating Voltage ......................................................................................................................................... 2
USE RESTRICTION NOTICE ................................................................................................................................................ 3
1.         Chip Center and Optical Center ................................................................................................................................. 7
2.         Pin Coordinates ......................................................................................................................................................... 8
3.         Pin Description........................................................................................................................................................... 9
4.         Input / Output Equivalent Circuit ...............................................................................................................................11
5.         Peripheral Circuit Diagram ....................................................................................................................................... 12
6.         Functional Description ............................................................................................................................................. 14
     6-1       System Outline .................................................................................................................................................... 14
     6-2       Control register setting by the serial communication ........................................................................................... 15
       6-2-1        2-wire Serial Communication Operation Specifications .................................................................................. 15
       6-2-2        Communication Protocol ................................................................................................................................. 16
     6-3       Clock generation and PLL ................................................................................................................................... 17
       6-3-1        Clock System Diagram ................................................................................................................................... 17
     6-4       Description of operation clocks ............................................................................................................................ 18
       6-4-1        INCK ............................................................................................................................................................... 18
       6-4-2        IVTCK, IOPCK(PLL output)............................................................................................................................. 18
       6-4-3        IVTPXCK Clock............................................................................................................................................... 18
       6-4-4        IOPSYCK Clock .............................................................................................................................................. 18
     6-5       Image Readout Operation ................................................................................................................................... 19
       6-5-1        Physical alignment of imaging pixel array ....................................................................................................... 19
       6-5-2        Color coding and order of reading image date ................................................................................................ 19
     6-6       Output Image Format........................................................................................................................................... 20
       6-6-1        Embedded Data Line control .......................................................................................................................... 21
       6-6-2        Image size of mode......................................................................................................................................... 21
       6-6-3        Available operation mode ............................................................................................................................... 22
       6-6-4        Image area control capabilities ....................................................................................................................... 23
     6-7       Gain setting ......................................................................................................................................................... 26
     6-8       Image compensation function .............................................................................................................................. 26
       6-8-1        Defect Pixel Correction ................................................................................................................................... 26
       6-8-2        Lens Shading Correction (LSC) ...................................................................................................................... 26
     6-9       Miscellaneous functions....................................................................................................................................... 27
       6-9-1        Phase Detection Auto Focus(PDAF) ............................................................................................................... 27
       6-9-2        2x1OCL Pixel Correction................................................................................................................................. 27

                                                        4
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 5 页

IMX586-AAJH5-C

       6-9-3        Thermal Meter ................................................................................................................................................ 27
       6-9-4        Test pattern output .......................................................................................................................................... 27
       6-9-5        Long Exposure Setting.................................................................................................................................... 27
       6-9-6        OTP (One Time Programmable Read Only Memory) ..................................................................................... 27
       6-9-7        Dual sensor synchronization operation ........................................................................................................... 27
       6-9-8        Flash light control sequence ........................................................................................................................... 27
       6-9-9        Monitor terminal settings ................................................................................................................................. 27
     6-10      Image signal interface.......................................................................................................................................... 28
       6-10-1       MIPI transmitter............................................................................................................................................... 28
7.          How to operate IMX586 ........................................................................................................................................... 29
     7-1       Power on Reset ................................................................................................................................................... 29
     7-2       Power on sequence ............................................................................................................................................. 29
       7-2-1        Power on slew rate ......................................................................................................................................... 29
       7-2-2        Startup sequence with 2-wire serial communication ....................................................................................... 30
     7-3       Power down sequence ........................................................................................................................................ 32
       7-3-1        Power down sequence with 2-wire serial communication ............................................................................... 32
     7-4       Register Map ....................................................................................................................................................... 33
8.          Electrical Characteristics.......................................................................................................................................... 34
     8-1       DC characteristics ............................................................................................................................................... 34
     8-2       AC Characteristics ............................................................................................................................................... 35
       8-2-1        Master Clock Waveform Diagram ................................................................................................................... 35
       8-2-2        PLL block characteristics ................................................................................................................................ 35
       8-2-3        Definition of settling time of PLL block ............................................................................................................ 37
       8-2-4        2-wire serial communication block characteristics .......................................................................................... 37
       8-2-5        Current consumption and standby current ...................................................................................................... 39
9.          Spectral Sensitivity Characteristic............................................................................................................................ 40
10.         Image Sensor Characteristics .................................................................................................................................. 41
     10-1      Image Sensor Characteristics.............................................................................................................................. 41
     10-2      Zone Definition used for specifying image sensor characteristics ....................................................................... 41
11.         Measurement Method for Image Sensor Characteristics ......................................................................................... 42
     11-1      Measurement conditions...................................................................................................................................... 42
     11-2      Pixel position of This Image Sensor and Readout ............................................................................................... 42
     11-3      Definition of Standard Imaging Conditions........................................................................................................... 42
       11-3-1       Standard imaging condition I .......................................................................................................................... 42
       11-3-2       Standard imaging condition II ......................................................................................................................... 42
     11-4      Measurement method .......................................................................................................................................... 43
       11-4-1       Sensitivity........................................................................................................................................................ 43
       11-4-2       Sensitivity ratio ................................................................................................................................................ 43
       11-4-3       Saturation signal ............................................................................................................................................. 43
       11-4-4       Video signal shading ....................................................................................................................................... 43

                                                        5
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 6 页

IMX586-AAJH5-C

      11-4-5     Dark signal ...................................................................................................................................................... 43
12.      Spot Pixel Specification ........................................................................................................................................... 44
  12-1      Notice on White Pixels Specifications .................................................................................................................. 45
  12-2      Measurement Method for Spot Pixels .................................................................................................................. 46
  12-3      Spot Pixel Pattern Specifications ......................................................................................................................... 46
      12-3-1     Black or white pixels at high light .................................................................................................................... 46
      12-3-2     White pixels in the dark ................................................................................................................................... 46
13.      CRA Characteristics of Recommended Lens ........................................................................................................... 47
14.      Notes on Handling ................................................................................................................................................... 48
15.      Notes on Handling (Additional items concerning bare chip mounting of stacked-type CMOS image sensors) ........ 49
16.      Open Source Software License ............................................................................................................................... 50

                                                        6
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 7 页

IMX586-AAJH5-C

1.            Chip Center and Optical Center

                                                                                            (3690.0, 2767.5)
                        Pad(No.1)                                                     Pad(No.95)

                                                                   (3200.0, 2316.8)

                                                          Chip
                                                         center
                                                         (0 . 0)

                                    Optical center
                                     (0, -83.2)
     5659µm

                                                                                                               Scribe 62µm

                                 (-3200.0, -2483.2)

                        Pad(No.47)                     7504µm                    Scribe 62µm

                   (-3690.0, -2767.5)                                                     Pad(No.48)

*1 Actual size of a chip will be smaller than indicated when dicing (scribe) is taken into account.
*2 Some PADs are located in image circle.

                               Figure 1   Chip Center and Optical Center (x and y coordinates in μm)

                                                        7
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 8 页

IMX586-AAJH5-C

2.   Pin Coordinates

      Table 1   Pin Coordinates (Unit: μm)
        No.      Symbol             X              Y            No.    Symbol      X               Y
         1      VDDHSN1          -3633.25       2515.50         51    TESTOUT   3633.25         -2229.30
         2       VSSHSN1         -3633.25       2407.50         52    TENABLE   3633.25         -2121.30
         3      VDDMCM1          -3633.25       2299.50         53    SLASEL    3633.25         -2013.30
         4       VSSLCB1         -3633.25       2191.50         54     GPO      3633.25         -1905.30
         5       VSSLCN1         -3633.25       2083.50         55    VSSLCB3   3633.25         -1781.55
         6       VDDLCN1         -3633.25       1975.50         56    VSSLCN3   3633.25         -1673.55
         7       VSSLSC1         -3633.25       1867.50         57    VDDLCN3   3633.25         -1565.55
         8       VDDLSC1         -3633.25       1759.50         58    VDDMIO1   3633.25         -1457.55
         9       VSSLPL1         -3633.25       1651.50         59    VDDLSC6   3633.25         -1349.55
        10       VDDLPL1         -3633.25       1543.50         60    VSSLSC6   3633.25         -1241.55
        11       VSSSUB          -3633.25       1435.50         61    VDDLSC7   3633.25         -1133.55
        12       VSSLSC2         -3633.25       1327.50         62    VSSLSC7   3633.25         -1025.55
        13       VDDLSC2         -3633.25       1219.50         63    VDDMIO2   3633.25         -917.55
        14       VSSLSC3         -3633.25       1111.50         64     INCK     3633.25         -809.55
        15       VDDLSC3         -3633.25       1003.50         65      SCL     3633.25         -701.55
        16       VSSLPL2         -3633.25       895.50          66      SDA     3633.25         -593.55
        17       VDDLPL2         -3633.25       787.50          67     SWDIO    3633.25         -485.55
        18        ZTRM           -3633.25       679.50          68    SWTCK     3633.25         -377.55
        19       VDDLIF1         -3633.25       571.50          69    VSSHSN4   3633.25         -269.55
        20       VSSLIF1         -3633.25       463.50          70    VDDHSN4   3633.25         -161.55
        21        D3P0A          -3633.25       355.50          71    VDDMCM4   3633.25          -53.55
        22        D3N0B          -3633.25       247.50          72    VDDHDA    3633.25          54.45
        23        D1P0C          -3633.25       139.50          73    VDDHAN    3633.25         162.45
        24        D1N1A          -3633.25        31.50          74    VSSHAN    3633.25         270.45
        25        CKP1B          -3633.25        -76.50         75    TVMON     3633.25         378.45
        26        CKN1C          -3633.25       -184.50         76    VSSHCP    3633.25         486.45
        27       VSSLIF2         -3633.25       -292.50         77    VDDHCP    3633.25         594.45
        28       VDDLIF2         -3633.25       -400.50         78      VPI     3633.25         702.45
        29       VSSLSC4         -3633.25       -508.50         79      VRL     3633.25         810.45
        30       VDDLSC4         -3633.25       -616.50         80     VRLRD    3633.25         918.45
        31        D2P2A          -3633.25       -724.50         81    VDDLSC8   3633.25         1026.45
        32        D2N2B          -3633.25       -832.50         82    VSSLSC8   3633.25         1134.45
        33        D4P2C          -3633.25       -940.50         83    VDDLSC9   3633.25         1242.45
        34         D4N           -3633.25       -1048.50        84    VSSLSC9   3633.25         1350.45
        35       VSSLIF3         -3633.25       -1156.50        85    VDDMIO3   3633.25         1458.45
        36       VDDLIF3         -3633.25       -1264.50        86    VDDLCN4   3633.25         1566.45
        37       VDDMIF          -3633.25       -1372.50        87    VSSLCN4   3633.25         1674.45
        38       VSSMIF          -3633.25       -1480.50        88    VSSLCB4   3633.25         1782.45
        39       VSSLSC5         -3633.25       -1588.50        89      XVS     3633.25         1905.30
        40       VDDLSC5         -3633.25       -1696.50        90    FSTROBE   3633.25         2013.30
        41       VDDLCN2         -3633.25       -1804.50        91     POREN    3633.25         2121.30
        42       VSSLCN2         -3633.25       -1912.50        92     XCLR     3633.25         2229.30
        43       VSSLCB2         -3633.25       -2020.50        93    VDDMCM5   3633.25         2337.30
        44      VDDMCM2          -3633.25       -2128.50        94    VSSHSN5   3633.25         2445.30
        45       VSSHSN2         -3633.25       -2236.50        95    VDDHSN5   3633.25         2553.30
        46      VDDHSN2          -3633.25       -2344.50
        47       VDDSUB          -3633.25       -2452.50
        48      VDDHSN3           3633.25       -2553.30
        49      VSSHSN3           3633.25       -2445.30
        50      VDDMCM3           3633.25       -2337.30

                                                        8
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 9 页

IMX586-AAJH5-C

3.   Pin Description

      Table 2   Pin Description
        No.       Symbol           I/O     A/D       Description                        Remarks
         1       VDDHSN1          Power     A     VANA1 power supply
         2        VSSHSN1         GND       A         VANA GND
         3       VDDMCM1          Power     A     VANA2 power supply
         4        VSSLCB1         GND       D        VDIG1 GND
         5        VSSLCN1         GND       D        VDIG1 GND
         6        VDDLCN1         Power     D     VDIG1 power supply
         7        VSSLSC1         GND       D        VDIG1 GND
         8        VDDLSC1         Power     D     VDIG1 power supply
         9        VSSLPL1         GND       D        VDIG2 GND
        10        VDDLPL1         Power     D     VDIG2 power supply
        11        VSSSUB          GND       D        VDIG1 GND
        12        VSSLSC2         GND       D        VDIG1 GND
        13        VDDLSC2         Power     D     VDIG1 power supply
        14        VSSLSC3         GND       D        VDIG1 GND
        15        VDDLSC3         Power     D     VDIG1 power supply
        16        VSSLPL2         GND       D        VDIG2 GND
        17        VDDLPL2         Power     D     VDIG2 power supply
        18         ZTRM             I       A        Analog input      NC
        19        VDDLIF1         Power     D     VDIG2 power supply
        20        VSSLIF1         GND       D        VDIG2 GND
        21         D3P0A           O        D        Digital output    MIPI output (D-PHY:DATA3+/C-PHY:Trio0A)
        22         D3N0B           O        D        Digital output    MIPI output (D-PHY:DATA3-/C-PHY:Trio0B)
        23         D1P0C           O        D        Digital output    MIPI output (D-PHY:DATA1+/C-PHY:Trio0C)
        24         D1N1A           O        D        Digital output    MIPI output (D-PHY:DATA1-/C-PHY:Trio1A)
        25         CKP1B           O        D        Digital output    MIPI output (D-PHY:CLK+/C-PHY:Trio1B)
        26         CKN1C           O        D        Digital output    MIPI output (D-PHY:CLK -/C-PHY:Trio1C)
        27        VSSLIF2         GND       D        VDIG2 GND
        28        VDDLIF2         Power     D     VDIG2 power supply
        29        VSSLSC4         GND       D        VDIG1 GND
        30        VDDLSC4         Power     D     VDIG1 power supply
        31         D2P2A           O        D        Digital output    MIPI output (D-PHY:DATA2+/C-PHY:Trio2A)
        32         D2N2B           O        D        Digital output    MIPI output (D-PHY:DATA2-/C-PHY:Trio2B)
        33         D4P2C           O        D        Digital output    MIPI output (D-PHY:DATA4+/C-PHY:Trio2C)
        34          D4N            O        D        Digital output    MIPI output
                                                                       (D-PHY:DATA4-/C-PHY:NC)
        35        VSSLIF3         GND       D        VDIG2 GND
        36        VDDLIF3         Power     D     VDIG2 power supply
        37        VDDMIF          Power     D      VIF power supply
        38        VSSMIF          GND       D        VDIG1 GND
        39        VSSLSC5         GND       D        VDIG1 GND
        40        VDDLSC5         Power     D     VDIG1 power supply
        41        VDDLCN2         Power     D     VDIG1 power supply
        42        VSSLCN2         GND       D        VDIG1 GND
        43        VSSLCB2         GND       D        VDIG1 GND
        44       VDDMCM2          Power     A     VANA2 power supply
        45        VSSHSN2         GND       A         VANA GND
        46       VDDHSN2          Power     A     VANA1 power supply

                                                        9
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 10 页

IMX586-AAJH5-C

        No.        Symbol         I/O      A/D       Description                           Remarks
        47        VDDSUB         Power      A     VANA1 power supply
        48       VDDHSN3         Power      A     VANA1 power supply
        49       VSSHSN3          GND       A         VANA GND
        50       VDDMCM3         Power      A     VANA2 power supply
        51        TESTOUT          O        D        Digital output    NC (for monitor signal output)
        52        TENABLE           I       D         Digital input    NC(pull-down internal)
        53        SLASEL            I       D         Digital input    I2C slave address select
                                                                       Pull down(pull-down internal)
        54          GPO            O        D        Digital output    NC (for monitor signal output)
        55        VSSLCB3         GND       D        VDIG1 GND
        56        VSSLCN3         GND       D        VDIG1 GND
        57       VDDLCN3         Power      D     VDIG1 power supply
        58        VDDMIO1        Power      D      VIF power supply
        59        VDDLSC6        Power      D     VDIG1 power supply
        60        VSSLSC6         GND       D        VDIG1 GND
        61        VDDLSC7        Power      D     VDIG1 power supply
        62        VSSLSC7         GND       D        VDIG1 GND
        63        VDDMIO2        Power      D      VIF power supply
        64          INCK            I       D         Digital input    Clock input
        65          SCL            I/O      D          Digital I/O     I2C pin
        66          SDA            I/O      D          Digital I/O     I2C pin
        67         SWDIO           I/O      D          Digital I/O     NC(pull-up internal)
        68        SWTCK             I       D         Digital input    NC(pull-down internal)
        69       VSSHSN4          GND       A         VANA GND
        70       VDDHSN4         Power      A     VANA1 power supply
        71       VDDMCM4         Power      A     VANA2 power supply
        72        VDDHDA         Power      A     VANA1 power supply
        73        VDDHAN         Power      A     VANA1 power supply
        74        VSSHAN          GND       A         VANA GND
        75        TVMON            O        A        Analog output     NC
        76        VSSHCP          GND       A         VANA GND
        77        VDDHCP         Power      A     VANA1 power supply
        78          VPI          Power      A        Analog input
        79          VRL          Minus      A        Analog input
        80         VRLRD         Minus      A        Analog input
        81        VDDLSC8        Power      D     VDIG1 power supply
        82        VSSLSC8         GND       D        VDIG1 GND
        83        VDDLSC9        Power      D     VDIG1 power supply
        84        VSSLSC9         GND       D        VDIG1 GND
        85        VDDMIO3        Power      D      VIF power supply
        86       VDDLCN4         Power      D     VDIG1 power supply
        87        VSSLCN4         GND       D        VDIG1 GND
        88        VSSLCB4         GND       D        VDIG1 GND
        89          XVS            I/O      D          Digital I/O     for dual sync(pull-up internal)
        90       FSTROBE           O        D        Digital output    Flash strobe
        91         POREN            I       D         Digital input    NC(pull-up internal)
        92         XCLR             I       D         Digital input    Chip clear(pull-down internal)
        93       VDDMCM5         Power      A     VANA2 power supply
        94       VSSHSN5          GND       A         VANA GND
        95       VDDHSN5         Power      A     VANA1 power supply

                                                        10
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 11 页

IMX586-AAJH5-C

4.   Input / Output Equivalent Circuit

           Symbol               Equivalent Circuit              Symbol             Equivalent Circuit

                                                VIF                                                VIF
        FSTROBE
        GPO                                     out           INCK                                 in
        TESTOUT
                                                DGND                                               DGND

                                                      VIF                                               VIF
        SCL                                                                              100 kΩ
                                                      inout   XVS                                       inout
        SDA
                                                      DGND                                              DGND

                                                     VIF

        SLASEL
                                                     in
        XCLR                         100 kΩ
                                                     DGND

      VIF : 1.8 V power supply
      DGND : VDIG1 GND

                                    Figure 2   Input / Output Equivalent Circuit

                                                        11
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 12 页

IMX586-AAJH5-C

5.     Peripheral Circuit Diagram
                                  4.7uF
                        4.7uF
             1.0uF

                                2.2uF
                     1.0uF

                                                 1 VDDHSN1                                                                   VDDHSN5 95
                                                 2 VSSHSN1                                                                   VSSHSN5 94
                                                 3 VDDMCM1                                                                   VDDMCM5 93
                                                 4 VSSLCB1                                                                       XCLR 92
                                                 5 VSSLCN1                                                                     POREN 91     NC

                                                 6 VDDLCN1                                                                   FSTROBE 90
                                                 7 VSSLSC1                                                                        XVS 89
                                                 8 VDDLSC1                                                                    VSSLCB4 88
                                                 9 VSSLPL1                                                                   VSSLCN4 87
                                                 10 VDDLPL1                                                                  VDDLCN4 86
                                                 11 VSSSUB                                                                   VDDMIO3 85
                                                 12 VSSLSC2                                                                   VSSLSC9 84

                                                 13 VDDLSC2                                                                  VDDLSC9 83

                                                 14 VSSLSC3                                                                   VSSLSC8 82
                                                 15 VDDLSC3                                                                  VDDLSC8 81
                                                 16 VSSLPL2                                                                    VRLRD 80          2.2uF
                                                 17 VDDLPL2                                                                       VRL 79         2.2uF
                                            NC   18 ZTRM                                                                          VPI 78         2.2uF
                                                 19 VDDLIF1                                                                   VDDHCP 77
     0.1uF                                       20 VSSLIF1                                                                   VSSHCP 76
                                                 21 D3P0A                                                                      TVMON 75     NC

                                                 22 D3N0B                                                                     VSSHAN 74
                                                 23 D1P0C                                                                     VDDHAN 73

                                                                                                IMX586
                                                 24 D1N1A                                                                     VDDHDA 72

                                                 25 CKP1B                                                                    VDDMCM4 71

                                                 26 CKN1C                                                                    VDDHSN4 70

                                                 27 VSSLIF2                                                                  VSSHSN4 69
                                                 28 VDDLIF2                                                                    SWTCK68      NC

                                                 29 VSSLSC4                                                                    SWDIO 67     NC

                                                 30 VDDLSC4                                                                       SDA 66
                                                 31 D2P2A                                                                         SCL 65

                                                 32 D2N2B                                                                        INCK 64
                                                 33 D4P2C                                                                    VDDMIO2 63
                                                 34 D4N                                                                       VSSLSC7 62
                                                 35 VSSLIF3                                                                  VDDLSC7 61

                                                 36 VDDLIF3                                                                   VSSLSC6 60
                                                 37 VDDMIF                                                                   VDDLSC6 59

                                                 38 VSSMIF                                                                   VDDMIO1 58
                                                 39 VSSLSC5                                                                  VDDLCN3 57
                                                 40 VDDLSC5                                                                  VSSLCN3 56

                                                 41 VDDLCN2                                                                  VSSLCB3 55

                                                 42 VSSLCN2                                                                      GPO 54

                                                 43 VSSLCB2                                                                    SL ASEL 53

                                                 44 VDDMCM2                                                                  TENABLE 52     NC

                                                 45 VSSHSN2                                                                  TESTOUT 51

                                                 46 VDDHSN2                                                                  VDDMCM3 50

                                                 47 VDDSUB                                                                   VSSHSN3 49
                                                                                                                             VDDHSN3 48

                                          VANA2 Power supply
                                          VANA1 Power supply
                                          VANA GND
                                          VIF Power supply
                                          VDIG1 Power Supply
                                          VDIG1 GND
                                          VDIG2(PLL-PHY) Power supply
                                          VDIG2(PLL-PHY) GND

 VDIG2 GND                       VANA GND
               VDIG1 GND

                                                                    Figure 3   Peripheral Circuit (Recommended schematics)

Note1: The capacitor of 0.1µF is located as close as possible near VDDLIF1/VSSLIF1 pins.

Note2: Sony recommends separating the PLL-PHY Power & PLL-PHY GND from Digital Power Supply and
 Digital GND to satisfy the high-speed specification which is required by CPHY and DPHY v1.2. If the
 PLL-PHY Power and PLL-PHY GND could not to separate from Digital Power Supply and Digital GND, power
 noise interference will be increase and there is possibility to worse the signal jitter.

Note3: I2C Slave Address can be changed by SLASEL pin.

                                                                                      Table 3    I2C Slave Address

                                                                    SLASEL                           I2C Slave Address
                                                                    L or NC                        0x34(write), 0x35(read)
                                                                       H                           0x20(write), 0x21(read)

Note4: In case of using MIPI C-PHY mode, D4N pin is no need to connect(NC). (Even in the case of CPHY,
        D4N pin is required a connection when you want to connect an evaluation board Sony Semiconductor
        Solutions Corporation for debug purpose.

                                                        12
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 13 页

IMX586-AAJH5-C

Note5: Relationships between functions and status of the terminals are shown in Table 4.
Table 4 Relationships between functions and status of the terminals

                                                                                 Status of the terminal
                   Function                         Relative pin
                                                                                in the schematic above
      OTP                                 VDDHSN                          use (VANA1)
      I2C Slave Address change            SLASEL                          use(optional)
      HWSTB Trigger                       XCLR                            use
      Dual Sensor Synchronization         XVS                             use(optional)
      Flash Strobe                        FSTROBE                         use(optional)
      Test monitor                        GPO, TESTOUT                    use(optional)

Note6: Back side or substrate of the sensor chip has a contact with Digital GND internally by following the
  above schematics. No other additional or intentional electrical contact is necessary.

Note7: The capacitor values and parts count used for decoupling of power supply lines in this diagram are
  determined only with Sony's testing environment. The capacitor values and/or parts count for power line
  decoupling may have to be reviewed and optimized by each manufacture depending on their design.

                                                        13
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 14 页

IMX586-AAJH5-C

6.   Functional Description

     6-1            System Outline
      IMX586 is a CMOS active pixel type image sensor which adopts Sony's back-illuminated and stacked CMOS image
      sensor to achieve high sensitivity, low noise, and high speed image capturing. It is embedded with backside
      illuminated imaging pixel, low noise analog amplifier, column parallel A/D converters which enables high speed
      capturing, digital amplifier, image binning circuit, timing control circuit for imaging size and frame rate, CSI2 image
      data high speed serial interface, PLL oscillator, and serial communication interface to control these functions.
      Several additional image processing functions and peripheral circuits are also included for easy system optimization
      by the users.
      A onetime programmable memory is embedded in the chip for storing the user data. It has 28 K-bit for user, 64 K-bit
      as a whole.

                                                                                                                  Flash
                                                                                                                                   FSTROBE
                                                                                                                  Strobe
                                                                          Timing generator                                         XVS
      Row decoder

                                                                                                                                   TESTOUT
                               Imaging                                                                                             GPO
                                Pixel
                                array                                                Test
                                                             OB     Reference
                                                                                    Pattern
                                                           clamp     Voltage
                                                                                   generator
                                                                                                   Image
                                                                                                  Process         Image
                                                                                                    block                          CSI2
                                                           Analog      AD              Digital                     data
                         Column analog block                                                                                       serial
                                                            gain    converter           gain                      trans-
                                                                                                                                   output
                                                                                                                  mitter
                          Column logic block

                                                                                   Serial
          Bias          PLL                                                                      Control/status     Micro
                                                                    OTP         communication
                                                                                                   registers      processor
                                                                                   block

                                                                                 SCL     SDA

                                               Figure 4   Overview of functional block diagram

                                                        14
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 15 页

IMX586-AAJH5-C

    6-2    Control register setting by the serial communication
      The IMX586 can use the 2-wire serial communication method for sensor control. These specifications are described
      for sensor control using the 2-wire serial communication as follows. See Application Notes for more details of each
      function beyond the following description.

                                                                          SCL

                                                 Master                                           IMX586
                                                                          SDA

                                                      Figure 5   2-wire serial communication

  6-2-1     2-wire Serial Communication Operation Specifications
          The 2-wire serial communication method conforms to the Camera Control Instance (CCI). CCI is an I2C fast-mode
          compatible interface, and the data transfer protocol is I2C standard. IMX586 supports two transfer speed mode
          (Fast-mode ≤400 kHz, Fast-mode Plus* ≤1 MHz).
          This 2-wire serial communication circuit can be used to access the control-registers and status-registers of
          IMX586.
          *only available with INCK ≥ 12.9 MHz

          Table 5            Description of 2-wire Serial Communication Pins

                                 pin name                                                    description

                                    SDA                    Serial data input/output pin

                                    SCL                    Serial clock input pin

          The control registers and status registers of IMX586 are mapped on the 16-bit address space and the register
          categories shown as below. Detail register information is shown in Register Map.

          Table 6            Specification of register address map for 2-wire serial communication

                                      address range                                              description
                                                                 Configuration register
                            0x0000 - 0x0fff
                                                                 Read Only and Read/Write Dynamic register
             I2C register

                                                                 Parameter limit register
                            0x1000 - 0x1fff
                                                                 Read only static register

                            0x2000 - 0x2fff                      Reserved

                            0x3000 - 0xffff                      Manufacture specific register

                                                        15
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 16 页

IMX586-AAJH5-C

  6-2-2      Communication Protocol
          2-wire serial communication supports a 16-bit register address and 8-bit data message type.

                          R/W
          Slave Address               Register Address           Register Address               Data

                                                                                                               A/A
   S                            A                         A                           A                              P
               [7:1]                       [15:8]                      [7:0]                    [7:0]

       From Master to Slave                                S = Start Condition               A = Acknowledge
                                                           (Sr = Repeated Start Condition)   A = Negative Acknowledge
       Direction dependent on operation                    P = Stop Condition
       From Slave to Master

                                          Figure 6   2-wire serial communication protocol

          IMX586 has a default slave address shown as below.
          The slave address is selectable by pin connection of SLASEL.
          When called by the selected slave address, serial communication interface is activated.
          Duplication of the address on the same bus must be prevented.
          *For other slave address options, refer to Application Note.

                                                              Slave Address (Read or Write)               SLASEL (pin53)
                                                                 * See Table 7 for R/W bit
                                    R/W

             Slave Address                                    MSB          LSB                                 L or NC
                  [7:1]                                       0 0 1 1 0 1 0 R/W

                                                              MSB          LSB                                       H
                                                              0 0 1 0 0 0 0 R/W
          R/W shows the direction of communication.
                                                      Figure 7    Slave address

          Table 7    R/W bit

                          R/W bit                                            direction of communication

                                0                                             Write (Master → Sensor)

                                1                                             Read (Sensor → Master)

                                                        16
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 17 页

IMX586-AAJH5-C

      6-3    Clock generation and PLL
       IMX586 equips embedded PLL to generate the necessary internal clocks and CSI2 transmission clocks. Set the
       related registers according to the operation condition. See Application Notes for more details of each function.

    6-3-1     Clock System Diagram
            IMX586 is equipped with two PLLs, One outputs IVTCK for image processing, the other is IOPSYCK for MIPI
            output.
            The IVTCK PLL can output at 1050 to 2160 MHz, and the IOPCK PLL can output at 1050 to
            2500MHz(C-PHY/DPHY), based on a clock input with the 6 to 27 MHz range.

            The IVTCK PLL could be configured with divider of up to 1/1 to 1/4 range, and multiply in the 104 to 360 range.

            The IOPCK PLL could be configured with divider of up to 1/1 to 1/15 range, and multiply in the 47 to

            2500(C-PHY/DPHY) range.

            This sensor normally recommend to make it operate in single PLL mode by driving just one PLL (IOPCK PLL),

            however can also operate in dual PLL mode by driving both PLLs from parameter setting flexibility point of view.

            In PLL single mode, IVT_PREPLLCK _DIV and IVT_PLL _MPY are applied to IOPCK PLL, and

            IOP_PREPLLCK _DIV and IOP_PLL _MPY are ignored.

.

                 block diagram                                                        Data Flow

                                                                                                                                                                                           MIPI C-PHY               T[1/2/3][Trio]

                           Charge                                                                                                                                                           serializer
                                                                ADC                                          PipeLine                                    FIFO                                                       D[1/2/3/4][P/N]
                           Pump                                                                                                                                                            MIPI D-PHY
                                                                                                                                                                                            serializer
                                                                                                                                                                                                                    CK[P/N]
                                                                                                                                               IVTPXCK
                                                                 ADCK(auto setting)

                                                                                                                                                         MDBCK
                                                                                                                IVTPXCK

                                                                                                                                                                 MDBCK2

                                                                                                                                                                                                          IOPSYCK
                           CPCK

                                                                                                                                                                                         MDBCK

                                                                                                                                                                                                 MDBCK2

                                                                                                                          DIVIDER
                                                                                                                                                                                                                                     ADCK

                  Clock tree                                                                                                                                                                 Div_CP                                  CPCK
                                                                                                                                                                                                                                     [Charge pump]
                                                                                                                                     Div_AD

                                                                                                                                                                                             Div_VT_
                                                                                                                                                                                                                                     HCLK
                                                                                                                                                                                              cont
                                                                                                                                                                                                                                     [OTP control]
                                                       PLL                                                                                                                                   [div：2]
                                                                                                     PLL_MULT_DRIV

                                        PreDiv_VT             MPY_IVT                             IVTCK                                        Div_IVT_px                                                                            IVTPXCK
               INCK                 IVT_PREPLLCK_DIV         IVT_PLL_MPY                                                    1
                                                                                                                                      IVT_SYCK_DIV  * IVT_PXCK_DIV                                                                   [Signal processing]
             exck_freq                                                                                                     SEL                                                                    CSI_SIG_MODE
                                                                                                                            0
                                                                                                                                                                                                                        3             MDBCK
                                                                                                                                                                             Div_MDB                                    SEL           [MIPI PHY]
                                       PreDiv_OP              MPY_IOP                             IOPCK                               Div_OP                              [div:8@DPHY]                                  2
                                    IVT_PREPLLCK_DIV         IVT_PLL_MPY                                                            IOP_SYCK_DIV                                                     Div_MDB2
                                                                                                                                                                          [div:7@CPHY]                                                MDBCK2
                                                                                                                                                                                                      [div : 2]                       [MIPI PHY]

                                                        Figure 8                           Clock System Diagram (PLL single mode)

                                                        17
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 18 页

IMX586-AAJH5-C

              block diagram                                                         Data Flow

                                                                                                                                                                                 MIPI C-PHY                T[1/2/3][Trio]
                                                                                                                                                                                  serializer
                        Charge                                                                                                                     FIFO                                                    D[1/2/3/4][P/N]
                                                              ADC                                          PipeLine                                                              MIPI D-PHY
                        Pump
                                                                                                                                                                                  serializer
                                                                                                                                                                                                           CK[P/N]

                                                                                                                                         IVTPXCK
                                                               ADCK(auto setting)

                                                                                                                                                    MDBCK
                                                                                                              IVTPXCK

                                                                                                                                                                                                 IOPSYCK
                                                                                                                                                                               MDBCK

                                                                                                                                                                                       MDBCK2
                                                                                                                                                            MDBCK2
                        CPCK

                                                                                                                                                                                                                             ADCK

                                                                                                                                                                                       Div_CP                                CPCK
               Clock tree
                                                                                                                                                                                                                             [Charge pump]
                                                                                                                               Div_AD

                                                                                                                                                                                       Div_VT_
                                                                                                                                                                                                                             HCLK
                                                                                                                                                                                        cont
                                                                                                                                                                                                                             [OTP control]
                                                                                                                                                                                       [div：2]
                                                    PLL                                           PLL_MULT_DRIV=1

                                                                                                                                          Div_IVT_px                                                                         IVTPXCK
                                     PreDiv_VT              MPY_IVT                             IVTCK                    1
            INCK                 IVT_PREPLLCK_DIV                                                                               IVT_SYCK_DIV   * IVT_PXCK_DIV                                                                [Signal processing]
                                                           IVT_PLL_MPY                                                  SEL                                                                     CSI_SIG_MODE
          exck_freq
                                                                                                                        0
                                                                                                                                                                                                                  3           MDBCK
                                                                                                                                                                        Div_MDB                                   SEL         [MIPI PHY]
                                                                                                                                Div_OP             IOPSYCK
                                    PreDiv_OP               MPY_IOP                             IOPCK                                                                [div:8@DPHY]                                 2
                                                                                                                              IOP_SYCK_DIV                                                      Div_MDB2                     MDBCK2
                                 IOP_PREPLLCK_DIV          IOP_PLL_MPY                                                                                               [div:7@CPHY]
                                                                                                                                                                                                 [div : 2]                    [MIPI PHY]

                                                          Figure 9                              Clock System Diagram (PLL dual mode)

    6-4      Description of operation clocks
      The followings are general descriptions for each clock. See Application Note for more detail.

  6-4-1       INCK
           INCK is an external input clock (6 to 27MHz). See “AC characteristics” for electrical requirements to INCK.

  6-4-2       IVTCK, IOPCK(PLL output)
           These clocks are the root of all the operation clocks in IMX586 and it designates the data rate.
           DCKP/DCKN; CSI2 interface clock is generated from IOPCK by dividing into 1/2 frequency since the interface is
           operated in double data rate format.

  6-4-3       IVTPXCK Clock
           The clock for internal image processing is used as the base of integration time, frame rate, and etc.

  6-4-4       IOPSYCK Clock
           The clock for internal image processing is designating the pixel rate and etc.

                                                        18
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 19 页

IMX586-AAJH5-C

    6-5    Image Readout Operation
      By setting the parameters of PLL, image size, start/end position of the imaging area, direction of reading image,
      binning, shutter mode, integration time, gain, and output format via 2-wire serial communication, IMX586 outputs the
      image data.

      See Application Notes for more details of each function.

  6-5-1     Physical alignment of imaging pixel array
          The figure below shows the physical alignment of the imaging pixel array with pin #1 located at the upper left
          corner.

                                                                                                             96 OPB dummy
                                                                                                            32 OPB effective
                                                                                                             32 OPB dummy
                                                                                                           48 Opened dummy

                                                                                                                            Active Pixel : 8000(H) X 6000(V) = 48 M
                                                                                                                            All Pixel : 8032(H) X 6248(V) = 50.18 M
                          Readout direction (default)

                                                                                                                                                                      16 Opened dummy
                                                        16 Opened dummy

                                                                              6248

                                                                                     6088

                                                                                             6000

                                                                                                                   8000 Active

                                                                                                                8032 All Opened

                                                                                                           40 Opened dummy

                                                                                                        Readout direction (default)

                                                                          Figure 10         physical alignment of the imaging pixel array

  6-5-2     Color coding and order of reading image data
          The original color filter arrangement of the sensor is shown in the figure below. Gr and Gb are the G signals shown
          at the same line as R signals and B signals respectively. The line with R & Gr signals and the line with Gb & B
          signals are output alternating one after the other.

                                                                                                    R      R Gr Gr R                  R
                                                                                                    R      R Gr Gr R                  R
                                                                                                    Gb Gb B                B Gb Gb
                                                                                                    Gb Gb B                B Gb Gb
                                                                                                    R      R Gr Gr R                  R
                                                                                                    R      R Gr Gr R                  R
                                                                                                    Default readout direction

                                                                          Figure 11         Color coding alignment (Quad Bayer Coding)

                                                        19
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 20 页

IMX586-AAJH5-C

    6-6    Output Image Format
      This is the output image diagram of full pixel output mode(after Re-mosaic), Image data is output from the upper left
      corner of the diagram.

          FS

                                                       Embedded data lines

                                                                                         2
               R   G   R   G                                                                             R   G   R   G
               G   B   G   B                                                                             G   B   G   B

                                                                                                                                            FRM_LENGTH_LINES
               R   G   R   G                                                                             R   G   R   G
               G   B   G   B                                                                             G   B   G   B

                           8

                                                                                                                              Long Packet

                                                                                          6000
                                                                                                                                  Line
          PH                                          Active pixel area                                                  PF     Blanking

                                                            8000

               R   G   R   G                                                                             R   G   R   G
               G   B   G   B                                                                             G   B   G   B
               R   G   R   G                                                                             R   G   R   G
               G   B   G   B                                                                             G   B   G   B

                                User define (PDAF) (Size is determined automatically by the system)
                               User define (AE HIST) (Size is determined automatically by the system)
                                User define (Flicker) (Size is determined automatically by the system)                             FE

                                                            Frame Blanking

                                            Figure 12       Full pixel output mode data structure

                                                        20
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 21 页

IMX586-AAJH5-C

  6-6-1        Embedded Data Lines control
          It is possible to output certain 2-wire serial register contents on the 2 lines just after the FS sync code of the frame.
          The corresponding registers are indicated by “EDL” column of the Register Map.
          An unfixed value is output when not outputting embedded data.

          See Application Notes for contents and output sequence of Embedded Data Lines.

  6-6-2        Image size of mode
      IMX586 can capture and output full size(after Re-mosaic), cropped/scaled image in combination with the normal
      mode. Examples are shown in the table below. Definitions of each parameter are shown in the below figure.

          FS

                                                        Embedded data lines

                                                                                          2
                R   G   R   G                                                                             R   G   R   G
                G   B   G   B                                                                             G   B   G   B

                                                                                                                                             FRM_LENGTH_LINES
                R   G   R   G                                                                             R   G   R   G
                G   B   G   B                                                                             G   B   G   B

                            8

                                                                                                                               Long Packet
                                                                                           6000
                                                                                                                                   Line
          PH                                           Active pixel area                                                  PF     Blanking

                                                             8000

                R   G   R   G                                                                             R   G   R   G
                G   B   G   B                                                                             G   B   G   B
                R   G   R   G                                                                             R   G   R   G
                G   B   G   B                                                                             G   B   G   B

                                 User define (PDAF) (Size is determined automatically by the system)
                                User define (AE HIST) (Size is determined automatically by the system)
                                 User define (Flicker) (Size is determined automatically by the system)                             FE

                                                             Frame Blanking

                                                 Figure 13       Image size parameter definition

                                                        21
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 22 页

IMX586-AAJH5-C

                                 Table 8    modes and image sizes

                                                                                Modes

                                                                                                   2x2 Adjacent    2x2 Adjacent
                                           2x2 Adjacent Pixel   2x2 Adjacent     2x2 Adjacent
                            Full-pixel                                                             Pixel Binning   Pixel Binning   QBC HDR
                                                Binning         Pixel Binning    Pixel Binning
                                                                                                      V2H2         V2H2(720p)

                                                                                                                   Vcrop(16:9)
           Cropping        Non(4:3)            Non(4:3)          Non(4:3)        Vcrop(16:9)       Vcrop(16:9)                     Non(4:3)
                                                                                                                    720 Crop

           Binning            Non                H/V                H/V              H/V               H/V             H/V           Non

           Scaling            Non                Non                Non              Non               Non             Non           Non

           H Pixels          8000                4000              4000             4000              2000            1296          4000*1

           V Pixels          6000                3000              3000             2256              1128             736          3000*1

          Frame Rate     30fps/19fps*2      100fps/71fps*2         60fps        120fps/94fps*2       240fps          480fps         30fps

            PDAF            Support          Not Support         Support         Not Support       Not Support     Not Support     Support

          Max Analog
                             24dB                36dB              36dB             36dB              36dB            30dB          24dB
             Gain

             FOV

            Output

           *1: QBC HDR image is made from 4 same color pixels with different exposure,
           so the resolution of QBC HDR capture image is half from that of normal capture image.
           *2: Notation is frame rate of C-PHY/D-PHY.

  6-6-3     Available operation mode
      IMX586 have four modes that All-pixel, 2x2 Adjacent Pixel Binning(H:1/2,V:1/2), 2x2 Adjacent Pixel Binning V2H2
      (H:1/4, V:1/4), and Quad Bayer Coding HDR(H:1/2,V:1/2).

                                                        22
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 23 页

IMX586-AAJH5-C

  6-6-4    Image area control capabilities

    As control function for image’s viewing area and /or image size, IMX586 has capability of vertical analog crop, digital

    crop, scaling and output crop. In IMX586, horizontal analog cropping is prohibited. The relation of image output size and

    the register is shown below.

                             Full size mode (QBC RAW)                                               Full size mode (QBC Re-mosaic)

               analog crop                                                              analog crop

                      (X_ADD_MIN, Y_ADD_MIN)                                                     (X_ADD_MIN, Y_ADD_MIN)

                      (X_ADD_STA, Y_ADD_STA)                                                     (X_ADD_STA, Y_ADD_STA)

                                                            (X_ADD_END, Y_ADD_END)                                                    (X_ADD_END, Y_ADD_END)

                                                            (X_ADD_MAX, Y_ADD_MAX)                                                    (X_ADD_MAX, Y_ADD_MAX)

                                       DIG_CROP_Y_OFFSET                                                          DIG_CROP_Y_OFFSET
            digital crop                                                             digital crop

                                               DIG_CROP_IMAGE_WIDTH                                                       DIG_CROP_IMAGE_WIDTH

                                           DIG_CROP_IMAGE_HEIGHT                                                      DIG_CROP_IMAGE_HEIGHT

                              DIG_CROP_X_OFFSET                                                          DIG_CROP_X_OFFSET

                                                                                       scaling

                                                                                                                                                 SCALE_MODE
                                                                                                                                                 SCALE_M

           output crop                            X_OUT_SIZE                         output crop                      X_OUT_SIZE

                                               Y_OUT_SIZE
                                                                                                                 Y_OUT_SIZE

            final image                                                              final image

                                       Figure 14            image area control capabilities for full size mode

                                                        23
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 24 页

IMX586-AAJH5-C

                  2x2 adjacent pixel binning mode                                                           QBC HDR mode
                2x2 adjacent pixel binning V2H2 mode

         analog crop                                                              analog crop

                    (X_ADD_MIN, Y_ADD_MIN)                                                   (X_ADD_MIN, Y_ADD_MIN)

                    (X_ADD_STA, Y_ADD_STA)                                                   (X_ADD_STA, Y_ADD_STA)

                                                        (X_ADD_END, Y_ADD_END)                                                   (X_ADD_END, Y_ADD_END)

                                                        (X_ADD_MAX, Y_ADD_MAX)                                                   (X_ADD_MAX, Y_ADD_MAX)

            binning                                                                QBC HDR
                                                                                   synthesis

                                    DIG_CROP_Y_OFFSET                                                        DIG_CROP_Y_OFFSET
        digital crop                                                             digital crop

                                        DIG_CROP_IMAGE_WIDTH                                                     DIG_CROP_IMAGE_WIDTH

                                       DIG_CROP_IMAGE_HEIGHT                                                    DIG_CROP_IMAGE_HEIGHT

                            DIG_CROP_X_OFFSET                                                        DIG_CROP_X_OFFSET

          scaling                                                                  scaling

                                                               SCALE_MODE                                                               SCALE_MODE
                                                               SCALE_M                                                                  SCALE_M

        output crop                                                              output crop                    X_OUT_SIZE
                                       X_OUT_SIZE

                                   Y_OUT_SIZE                                                               Y_OUT_SIZE

        final image                                                              final image

                          Figure 15          image area control capabilities for 2x2 adjacent pixel binning mode,

                                                2x2 adjacent pixel binning V2H2 mode and QBC HDR mode

                                                        24
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 25 页

IMX586-AAJH5-C

      Readout Start Position
         Default readout position of IMX586 starts from the lower left when PIN1 is placed at the upper left corner. Because
         the lens will invert the image both vertically and horizontally, the proper image can be archived when PIN1 is
         placed at the upper left corner.

                                     PIN 1

                                                           (7999,5999)

                                               (0,0)

                               Lens               IMX586 Chip

                                             Figure 16   Readout start position

         Vertical flip and horizontal mirror readout modes can be specified by the register below. And when readout start
         and end positions are matching the readout size, the same area is displayed when flipping/mirroring the image.
         When changing the readout direction, the color of first readout pixel (R/Gr/Gb/B) also changes with it.

              IMAGE_ORIENTATION = 0x01         IMAGE_ORIENTATION = 0x02       IMAGE_ORIENTATION = 0x03

                         Figure 17    Read out image for each combination of flip and mirror

                                                        25
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 26 页

IMX586-AAJH5-C

    6-7    Gain setting
      IMX586 can apply analog gain on photo-electron signal and digital gain on digital signal after ADC. Range of settable
      range is as follows.

          Table 9 Range of Gains

                                Min               Max.                                 Note

                                1dB               24dB                         Full-pixel, QBC HDR
                                                                          2x2 Adjacent Pixel Binning,
       Analog Gain              1dB               36dB
                                                                        2x2 Adjacent Pixel Binning V2H2
                                                                  2x2 Adjacent Pixel Binning V2H2 720p mode
                                1dB               30dB
                                                                           (High speed ADC mode)*
       Digital Gain             0dB               24dB                        Functionally Settable
          * See software reference manual for details.

    6-8    Image compensation function
       In IMX586 only defect pixel correction is available. Use-case may be chosen in terms of trade-off for power
      consumption and image quality for example.

   See Application Notes for more details of each function.

  6-8-1     Defect Pixel Correction
          The defect correction function includes static defect correction and dynamic defect correction.

          The static defect correction is to correct the defective pixels according to address data stored in OTP. There is
          only area for Sony Semiconductor Solutions Corporation's factory area.
          The dynamic defect correction eliminates any critical defects detected on RGB array by estimating from
          surrounding adjacent pixels value.

  6-8-2 Lens Shading Correction (LSC)
          Lens Shading Correction (LSC) is a function to compensate degraded illumination toward the edge of an image.

                                                        26
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 27 页

IMX586-AAJH5-C

    6-9    Miscellaneous functions
      IMX586 has the following additional functions to be used for various final products’ features.
      See Application Notes for more details of each function.

  6-9-1     Phase Detection Auto Focus(PDAF)
          Phase Detection Auto Focus (PDAF) function realizes the fast auto focus by using the Phase Difference based on
          the partially masked sensor pixels. Phase Difference is proportional to the lens defocus value, thus user can move
          the lens to In-Focus Position directly.

  6-9-2     2x1OCL Pixel Correction
          2x1OCL pixels have smaller signal value than normal green pixels because a part of the light is blocked off by
          their shield. 2x1OCL pixels are required to have some gain such that the signal level of each 2x1OCL pixel will be
          equivalent to a normal pixel. This is called “L/R Correction” (LRC).
          For more details, refer to the software reference manual.

  6-9-3     Thermal Meter
          This function is to measure the thermal data from internal sensor then average it. Measurement results could be
          read via I2C or EBD data.

  6-9-4     Test pattern output
          IMX586 can output the following test pattern by build-in pattern generator.
          Test patterns of Solid Color, 100% Color Bars, Fade to Gray Color Bars, PN9 are available.
          For Solid Color mode, each value of R, Gr, Gb and B is adjustable.

  6-9-5     Long Exposure Setting
          IMX586 can achieve a very long exposure time (up to 128 times of 1 vertical period) by simply expanding the
          vertical blanking time setting.

  6-9-6     OTP (One Time Programmable Read Only Memory)
          Total of 28 K bit of OTP is available for users.
          The area available for the user is total of 56 pages. Among these pages, 64 Byte (address 0 to 63) can be used at
          the user's discretion, but other pages are reserved as the area for LSC (Lens Shading Correction), QSC (Quad
          Bayer Coding Sensitivity Correction), LRC (L/R sensitivity Correction), model ID, unique CCI address and also
          partially write prohibited.
          See OTP manual for details.

  6-9-7     Dual sensor synchronization operation
          IMX586 supports synchronized shooting operation of two image sensors by implementing both slave and master
          mode for each sensor. To enable this feature, master/slave must be set for each sensor by software control
          method. XVS is dedicated output for the synchronization.

  6-9-8     Flash light control sequence
          IMX586 can internally generate the control pulse assuming to trigger the flash light emission and output from the
          external pins (FSTROBE).

  6-9-9     Monitor terminal settings
          IMX586 can output 3 internal signals (H Sync/V Sync/OIS pulse) via monitor terminals.
          The monitor terminals mean the following two terminals, such as GPO and TESTOUT.

                                                        27
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 28 页

IMX586-AAJH5-C

    6-10 Image signal interface
  6-10-1 MIPI transmitter
         IMX586 outputs image signal by CSI2 high speed serial interface consisted of one pair of clock line and four pairs
         of data line. See MIPI Alliance Standard for Camera Serial Interface2 (CSI-2) version 1.3 and MIPI Alliance
         Specification for D-PHY version 1.2 and C-PHY version 1.0 for details.

         Because signal is transmitted by differential pair, impedance (generally 100 Ω) between differential pair near the
         receiver side during HS mode is required. Otherwise, select receiver with build-in impedance between differential
         pair. Different delay time of differential pairs may reduce the input timing margin of ISP device, which leads to
         malfunction. Therefore, delay time within and among differential pairs must be as similar as possible in layout.

         As C-PHY signals are output over 3 lines as a single connection, the recommended signal impedance for a single
         line is 50 ohms. Make sure all 3 lines wired to the receiving device are the same length for the C-PHY output
         signals. If all lines are not the same length, the differences in wire length cause jitter at the receiving device, which
         reduces the timing margin.

         Refer to MIPI Alliance C-PHY Standard v1.0 for more detailed information on C-PHY standards.

                                                        28
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 29 页

IMX586-AAJH5-C

7.    How to operate IMX586

       7-1     Power on Reset
        IMX586 does not have the built in “Power On Reset” function.
        The XCLR pin is set to “LOW” and the power supplies are brought up. Then the XCLR pin should be set to “High”
        after INCK supplied.

       7-2     Power on sequence
     7-2-1     Power on slew rate
        Maximum slew rate (mV/us) is specified for each power supply to avoid oscillation during power on.

                         Power Off         Hardware
                                           Standby                                                      VANA1, 2
                                                                                                        VIF
             VANA1,2                                                                                    VDIG1, 2

              VIF                                                                                  Slew Rate

             VDIG1,2                                                         0V

             INCK

                                              Figure 18 Power on slew rate

             Table 10 Limitation on power-on slew rate

                                                         Slew Rate
              Power Supplies                                                                        Comment
                                            Min             Max              Unit
       VANA1,2, VIF, VDIG1,2                 -              100            mV/μs

                                                        29
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 30 页

IMX586-AAJH5-C

  7-2-2     Startup sequence with 2-wire serial communication
          Follow the power supply start up sequence as below.

                                                        Hardware
                                Power Off                                             Software Standby             Streaming (Active)
                                                        Standby

                 INCK
             (External)

            VANA1(2.9V)                 T1
            VANA2(1.8V)

               VIF(1.8V)               T2

           VDIG1,2(1.1V)               T3

                  XCLR                             T4
              (External)
                                                            T5
                                                                                                    T7                        T9
                                                                          T6                                           T8
                  CCI

                                                                                                           T100 T111

                  Trio0                                                             LP                     LP      LP          LP LP
                  A/B/C                                                             000                    100     111         001 000

                  Trio1                                                                                    LP       LP         LP LP
                                                                                    LP
                  A/B/C                                                                                    100      111        001 000
                                                                                    000

                  Trio2                                                                                    LP         LP       LP LP
                  A/B/C                                                             LP
                                                                                    000                    100        111      001 000

                                Figure 19          Startup sequence with 2-wire serial communication (C-PHY)
                                             * Presence of INCK during Power Off is acceptable despite of above chart.

                                                               Hardware
                                     Power Off                                       Software Standby     Streaming (Active)
                                                               Standby

                     INCK
                 (External)

                 VANA1(2.9V)                  T1
                 VANA2(1.8V)

                     VIF(1.8V)                T2

                                              T3
                VDIG1,2(1.1V)

                     XCLR                                 T4
                 (External)

                                                                    T5
                                                                                           T7                            T9
                          CCI                                                  T6                                T8

                                                                                                         T10 T11

                    CLK +/-                                                                              LP10 LP11

                  Data1 +/-                                                                              LP10 LP11

                  Data2 +/-                                                                              LP10 LP11

                  Data3 +/-                                                                              LP10 LP11

                  Data4 +/-                                                                              LP10 LP11

                                Figure 20          Startup sequence with 2-wire serial communication (D-PHY)
                                             * Presence of INCK during Power Off is acceptable despite of above chart.

                                                        30
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 31 页

IMX586-AAJH5-C

    Table 11     Startup sequence timing constraints (2-wire serial communication mode with external reset)

  Item                                         Label   Min.    Max.                          Unit     Comment

  VANA1,2 rising – VANA1,2 on                  T1                                              μs     Slew rate of VANA1, VANA2,
                                                       VANA1, VANA2, VDIG1, VDIG2                     VDIG1, VDIG2 and
  VDIG1,2 rising – VDIG1,2 on                  T2                                              μs
                                                       and VIF may rise in any order.                 VIF(0%-100%) :”refer to
  VIF rising – VIF on                          T3                                              μs     7-2-1 Power on slew rate”
  VANA1, VANA2, VDIG1, VDIG2 and VIF
                                               T4      0                                       μs     Later of T1, T2 and T3
  rising – INCK start
  VANA1, VANA2, VDIG1, VDIG2 and VIF
                                               T5      0                                       ms
  rising – XCLR rising
  XCLR rising till CCI Read Version ID
                                               T6      1                                       ms
  register wait time
  INCK rising till Send Streaming
  Command wait time
                                               T7      8                                       ms     VRL cap : 2.2μF
  (To complete reading all parameters
  from NVM)

                                                               5.0 ms + The delay of the              IVTPXCK = 216MHz
                                                               coarse integration time                INCK = 6MHz
  Start of first streaming from sending                        value + (Tline × 90[lines])
                                               T8
  streaming command                                            8.0 ms + The delay of the
                                                               coarse integration time                IVTPXCK = 62.5MHz
                                                               value + (Tline × 90[lines])            INCK = 6MHz

  Start of first streaming with stable frame
  from sending streaming command.              T9              T8 + 1Frame                   Frames

  DPHY power up                                T10     1       1.1                             ms

  DPHY init                                    T11     100     110                             μs

  CPHY power up                                T100    1       1.1                             ms

  CPHY init                                    T111    100     110                             μs
  Note : XCLR needs to be Low until all power supplies complete power-on

                                                        31
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 32 页

IMX586-AAJH5-C

    7-3    Power down sequence
  7-3-1    Power down sequence with 2-wire serial communication
          Follow the power down sequence below.

                                                                                                           Hardware
                                     Streaming (Active)                    Software Standby                                Power Off
                                                                                                           Standby
                     INCK
                 (External)

               VANA1(2.9V)                                                                                            T2
               VANA2(1.8V)

                 VIF(1.8V)                                                                                            T3

               VDIG1,2(1.1V)
                                                                                                                      T4

                     XCLR
                 (External)                                                                                  T1
                                          Entering SW-standby*

                      CCI

                      Trio0                                              LP111
                                                                                                            LP000
                      A/B/C

                      Trio1                                              LP111
                                                                                                            LP000
                      A/B/C

                      Trio2                                              LP111
                                                                                                            LP000
                      A/B/C

                      Figure 21        Power down sequence with 2-wire serial communication (C-PHY)

                                                                                                                           Hardware
                                           Streaming (Active)                           Software Standby                                    Power Off
                                                                                                                           Standby

                          INCK
                      (External)

                  VANA1(2.9V)                                                                                                          T2
                  VANA2(1.8V)

                      VIF(1.8V)                                                                                                        T3

                  VDIG1,2(1.1V)                                                                                                        T4

                          XCLR
                      (External)
                                                                                                                             T1

                                                  Entering SW-standby*
                               CCI

                        CLK +/-                                  LP11                                                      LP00

                      Data1 +/-                                                                                            LP00
                                                                 LP11

                      Data2 +/-                                                                                            LP00
                                                                 LP11

                                                                                                                           LP00
                       Data3 +/-                                 LP11

                                                                                                                           LP00
                       Data4 +/-                                 LP11

                      Figure 22        Power down sequence with 2-wire serial communication (D-PHY)

                                                        32
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 33 页

IMX586-AAJH5-C

    Table 12   Power down sequence timing constraints (2-wire serial communication mode with external reset)

                             Item                               Label      Min.      Max.   Unit       Comment
                                                                                                     Presence of
                                                                                                     INCK during
      XCLR Neg-edge – VANA1,2 (VDIG1,2 or VIF) fall              T1         0               μs       Power Off is
                                                                                                     acceptable.
                                                                         VANA1,2 and
      Sequence free of VANA1,2 falling and VDIG1,2 falling               VDIG1,2 and VIF
      and VIF falling                                        T2,T3, T4   may fall in any    µs
                                                                         order.

    7-4   Register Map

See Register Map.

                                                        33
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 34 页

IMX586-AAJH5-C

8.   Electrical Characteristics

       The Electrical Characteristics of the IMX586 is shown below

     8-1      DC characteristics
Table 13      DC Characteristics

           Item                     Pins              Symbol     Condition    Min.     Typ.     Max.      Unit
                      VDDSUB
                      VDDHSN1 - 5
                                                      VANA1                    2.8     2.9      3.0        V
                      VDDHAN
                      VDDHDA
                      VDDHCM1 - 5                     VANA2                    1.7     1.8      1.9        V
 Supply voltage       VDDLCN1 - 4
                                                       VDIG1                   1.0     1.1      1.2        V
                      VDDLSC1 - 9

                      VDDLIF1,2,3
                                                       VDIG2                   1.0     1.1      1.2        V
                      VDDLPL1,2

                      VDDMIO1,2,3                       VIF                    1.7     1.8      1.9        V

 Digital              SDA                               VIH                  0.7VIF             2.9        V

 input voltage        SCL                               VIL                   -0.3             0.3VIF      V
                      XCLR
                                                        VIH                  0.65VIF          VIF + 0.3    V
 Digital              INCK
 input voltage        SLASEL
                                                        VIL                   -0.3            0.35VIF      V
                      XVS

 Digital              SDA
                                                        VOL                                    0.2VIF      V
 output voltage

 Digital              GPO, FSTROBE, XVS                 VOH                  VIF-0.2                       V

 output voltage       TESTOUT                           VOL                                     0.2        V

                                                        34
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 35 页

IMX586-AAJH5-C

    8-2    AC Characteristics
  8-2-1     Master Clock Waveform Diagram
     8-2-1-1 INCK Square Waveform Input Specifications
             Input specifications are shown below when square-wave signal is input directly into the external pin INCK.

                                                 twh

       0.65VIF

          0.5VIF
                                                                                               twl

       0.35VIF

                                                                          tp

                                   Figure 23   Master Clock Square Waveform Input Diagram

          Table 14 Master Clock Square Waveform Input Characteristics

                           PARAMETER                           Symbol          Min.           Typ.          Max.    Unit
           INCK clock frequency                           fSCK                  6                            27     MHz
           INCK clock period                              tp                   37.0                         166.7   ns
           INCK low level width                           twl                  0.4tp                        0.6tp   ns
           INCK high level width                          twh                  0.4tp                        0.6tp   ns
           INCK jitter (Period jitter (peak-to-peak))     Tjitter                                           600     ps

     8-2-1-2 INCK Sine Waveform Input Specifications
              IMX586 does not support the “AC coupled connection”.
              Therefore, there is no description of AC characteristics

  8-2-2     PLL block characteristics
          Electrical characteristics of PLL block is shown below.

          Table 15   PLL block characteristics (VT system)

                            Item                       Min.             Typ.           Max.          Unit             Note

           Input frequency range                        6.0                            27.0          MHz
           Input frequency range of phase
           comparator                                   6.0                            12.0          MHz

           VCO frequency range                      1050                               2160          MHz
           Output frequency range                   1050                               2160          MHz
           Settling time                                                               1000          μs

                                                        35
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 36 页

IMX586-AAJH5-C

           Table 16   PLL block characteristics (OP system)

                          Item                Min.        Typ.   Max.   Unit              Note

          Input frequency range                6.0               27.0   MHz
          Input frequency range of phase
          comparator                           1.0               12.0   MHz

                                                                 2160   MHz    Single PLL
          VCO frequency range                 1050
                                                                 2500   MHz    Dual PLL
                                                                 2160   MHz    Single PLL
          Output frequency range              1050
                                                                 2500   MHz    Dual PLL
          Settling time                                          1000   μs

                                                        36
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 37 页

IMX586-AAJH5-C

  8-2-3     Definition of settling time of PLL block
          After start operation, the oscillation frequency of PLL output transits from 0 Hz to target frequency then gradually
          become stable. The duration for oscillation frequency becomes within 5 % of the target frequency is defined as
          “settling time”.

                         Frequency [Hz]
                                                                                                                     Target frequency

                                                                                                 Target frequency ±5 % or less

                              PLL output
                              frequency          Standby cancel

                                                                                                 Time [s]
                                           0
                                                                     Settling time
                                                                                                 Frequency stable

                                                         Figure 24         Definition of settling time

  8-2-4     2-wire serial communication block characteristics
          2-wire serial communication characteristics are shown below.

                                                                                          Repeated
                                Start                                                       Start                                   Stop
                               Condition                                                  Condition                               Condition
                              tBUF
                   SDA
                                                                                        tSUSTA
                                                        tSUDAT
                                                                          tHDDAT                    tHDSTA
                         tR          tF                      tHIGH                                                                      tSUSTO
                   SCL

                                      tHDSTA tLOW

                                     Figure 25            2-wire serial communication block specification

          Table 17    2-wire serial communication block specification

                                                                                                                                   Max.
            Parameter                      Symbol                    Conditions                       Min.                                              Unit
                                                                                                                          (Fast-mode Plus)

   Low level input voltage                 VIL                                                        -0.5                        0.3VIF                 V

   High level input voltage                VIH                                                       0.7VIF                         2.9                  V

                                           VOL1              VIF > 2 V, Sink 3 mA                       0                           0.4                  V
   Low level output voltage
                                           VOL2              VIF < 2 V, Sink 3 mA                       0                         0.2VIF                 V

                                                             Load 10 pF – 400 pF,
   Output fall time                        tof                                                                                   250 (120)              ns
                                                               0.7 VIF→0.3 VIF

   Input current                           II                     0.1 VIF→0.9 VIF                      -10                              10              μA

   SDA I/O capacitance                     CI/O                                                                                         10              pF

   SCL Input capacitance                   CI                                                                                           10              pF

                                                        37
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 38 页

IMX586-AAJH5-C

         Table 18    2-wire serial communication block AC specification
         Fast-mode

                               Parameter                               Symbol          Min.           Max.      Unit
          SCL clock frequency                                 fSCL                       0            400       kHz
          Rise time (SDA and SCL)                             tR                         -            300        ns
          Fall time (SDA and SCL)                             tF                         -            300        ns
          Hold time (start condition)                         tHDSTA                    0.6             -        µs
          Setup time (rep.-start condition)                   tSUSTA                    0.6             -        µs
          Setup time (stop condition)                         tSUSTO                    0.6             -        µs
          Data setup time                                     tSUDAT                    100             -        ns
          Data hold time                                      tHDDAT                     0             0.9       µs
          Bus free time between Stop and Start condition      tBUF                      1.3                      µs
          Low period of the SCL clock                         tLOW                      1.3                      µs
          High period of the SCL clock                        tHIGH                     0.6                      µs

         Fast-mode Plus (Note: Only available with INCK ≥ 12.9 MHz; See module design reference manual for detail.)

                               Parameter                               Symbol          Min.           Max.      Unit
          SCL clock frequency                                 fSCL                       0            1000      kHz
          Rise time (SDA and SCL)                             tR                         -            120        ns
          Fall time (SDA and SCL)                             tF                         -            120        ns
          Hold time (start condition)                         tHDSTA                   0.26             -        µs
          Setup time (rep.-start condition)                   tSUSTA                   0.26             -        µs
          Setup time (stop condition)                         tSUSTO                   0.26             -        µs
          Data setup time                                     tSUDAT                    50              -        ns
          Data hold time                                      tHDDAT                     0              -        µs
          Bus free time between Stop and Start condition      tBUF                      0.5                      µs
          Low period of the SCL clock                         tLOW                      0.5                      µs
          High period of the SCL clock                        tHIGH                    0.26                      µs

         Note : Fast-mode Plus supports only available with INCK ≥ 12.9MHz;
         See module design reference manual for detail.

                                                        38
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 39 页

IMX586-AAJH5-C

  8-2-5      Current consumption and standby current
          Table 19   Current consumption and standby current
          (VANA1 = 2.9V，VANA2 = 1.8V，VDIG1,2 = 1.1 V，VIF = 1.8 V，Tj = 60 ˚C)

                     Item            Symbol     Min.      Typ.       Max.      Unit            Remarks
           Current consumption
                                    IANA1                  54         68       mA
            (ANA1)
           Current consumption
                                    IANA2                  53         74       mA
            (ANA2)
                                                                                      Normal Full @30 frame/s,
           Current consumption                                                        MIPI = 2.376Gsps/trio,
                                    IDIG1                 420         715      mA
            (DIG1)                                                                    QBC Re-mosaic : ON,
                                                                                      DPC(Static, Dynamic) : ON
           Current consumption
                                    IDIG2                  53         90       mA
            (DIG2)
           Current consumption
                                    IIF                    3           5       mA
            (IF)
           Standby current
                                    ISTBANA1                          3.0      µA
            (ANA1)
           Standby current
                                    ISTBANA2                          1.0      µA
            (ANA2)                                                                    XCLR : Low fixed
                                                                                      INCK : stop
           Standby current
                                    ISTBDIG1                          92.0     µA     SLASEL : NC or Low fixed
            (DIG1)
                                                                                      XVS : NC or High fixed
           Standby current                                                            SWDIO : NC or High fixed
                                    ISTBDIG2                          23.0     µA
            (DIG2)

           Standby current (IF)     ISTBIF                            3.0      µA

                                                        39
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 40 页

IMX586-AAJH5-C

9.   Spectral Sensitivity Characteristic

      (Includes neither lens characteristics nor light source characteristics.)

                                 100%

                                 90%
                                                                   G
                                 80%                                                     R
                                 70%
          Relative Response[%]

                                 60%            B
                                 50%

                                 40%

                                 30%

                                 20%

                                 10%

                                  0%
                                        400   450          500         550              600       650     700
                                                                  Wavelength [nm]

                                               Figure 26   Spectral sensitivity characteristics

                                                        40
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 41 页

IMX586-AAJH5-C

10. Image Sensor Characteristics

    10-1 Image Sensor Characteristics
      Table 20   Image Sensor Characteristics
      (Full size@30 frame/s，VANA1= 2.9V， VANA2= 1.8V， VDIG1,2 = 1.1 V，VIF = 1.8 V，Tj = 60 ˚C)

                                                                                                                                                                                             Measur

             Item                                        Symbol                            Min.                Typ.           Max.                  Unit            Range                     ement                               Remarks

                                                                                                                                                                                             method

       Sensitivity                                       S                                  151                                                     LSB             Center                      1(*1)

                                                         RG                                0.51                0.57           0.63
       Sensitivity ratio                                                                                                                                            Center                      2(*1)
                                                         BG                                0.34                0.40           0.46

       Saturation signal                                 Vsat                              1023                                                     LSB             Zone1                       3(*1)                       Include OB level (*2)
       Video signal
                                                         SH                                                                     88                  %              Zone2D                       4(*1)                       Design assurance
       shading
                                                                                                                                                                                                                            When operation at
       Dark signal                                       Vdt                                                                   0.5                  LSB            Zone2D                       5(*1)
                                                                                                                                                                                                                            15 frame/s

      The data described at this image sensor characteristics are the measurement standard without base gain setting,
      and indicates the results evaluated with OB as a reference.
      Note 1) These refer to the descriptions of the Measurement Methods on “11-4 Measurement Methods”.
      Note 2) LSB is the abbreviation of Least Significant Bit. 10 bits = 1023 digital is the maximum output code for the
              output unit. The gain setting (base gain setting) in which the saturation signal output matches with 1023 LSB
              requires 1[dB] when the OB level is 64 LSB (standard recommended value).

    10-2 Zone Definition used for specifying image sensor characteristics

                                                                                                                           96 OPB dummy
                                                                                                                          32 OPB effective
                                                                                                                           32 OPB dummy
                                                                                                                         48 Opened dummy

                                                                                                                                                                                           (7999, 5999)

                                                                                                                                                           (7011, 5423)
                           Readout direction (default)

                                                             16 Opened dummy

                                                                                                                                                                                                          16 Opened dummy

                                                                                                                                             (4099, 3099)
                                                                                                                                                                             6000 Active

                                                                                                                                Center

                                                                                                               (3900, 2900)

                                                                                                  (988, 576)

                                                                                                               Zone 1

                                                                                                                                 8000 Active

                                                                               (0, 0)

                                                                                        Zone 2D

                                                                                                                         40 Opened dummy

                                                                                                                      Readout direction (default)

                                                                                                  Figure 27              Zone Definition Diagram

                                                        41
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 42 页

IMX586-AAJH5-C

11. Measurement Method for Image Sensor Characteristics

    11-1 Measurement conditions
      The device operation conditions are at the typical values of the bias and clock voltage.

      Table 21 Measurement Conditions

          Supply voltage          VANA1 2.9V, VANA2 1.8V, VDIG1, 2 1.1V, VIF 1.8V

               Clock                                   INCK 18 MHz

      In the following measurements, spot pixels are excluded and, unless otherwise specified, the optical black (OB) level
      is used as the reference for the signal output, which is taken as the value of the Gr, Gb, R and B digital signal outputs
      of the measurement system.

    11-2 Pixel position of This Image Sensor and Readout
      The primary color filters of this image sensor are arranged in the layout shown in the figure below. Gr and Gb denote
      the G signals on the same line as the R signal and the B signal, respectively. The R signal and Gr signal lines and the
      Gb signal and B signal lines are output successively.

                                                   R   R Gr Gr R         R
                                                   R   R Gr Gr R         R
                                                  Gb Gb B       B Gb Gb
                                                  Gb Gb B       B Gb Gb
                                                   R   R Gr Gr R         R
                                                   R   R Gr Gr R         R

                                              Figure 28    Coding alignment

    11-3 Definition of Standard Imaging Conditions
  11-3-1 Standard imaging condition I
         Use a pattern box (luminance: 706 cd/m2, color temperature of 3200 K halogen source) as a subject.
         (Pattern for evaluation is not applicable.) Use a testing standard lens with CM500S (t = 1.0 mm) as an IR cut
         filter and image at F2.8. The luminous intensity to the sensor receiving surface at this point is defined as the
         standard sensitivity testing luminous intensity.

  11-3-2 Standard imaging condition II
         A testing lens with CM500S (t = 1.0 mm) is used as an IR cut filter for light source with 3200 K color
         temperature. The luminous intensity to the sensor receiving surface is adjusted to the luminous intensity
         level shown in each measurement item by the light source output, lens aperture or storage time control by
         the electronic shutter.

                                                        42
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 43 页

IMX586-AAJH5-C

    11-4 Measurement method
  11-4-1 Sensitivity
         Set the measurement condition to the standard imaging condition I. After setting the electronic shutter mode with
         a shutter speed of 1/75 s, measure the Gr and Gb signal outputs (VGr, VGb) at the center of imaging area, and
         substitute the values into the following formula.

         S = (VGr + VGb) /2 × (75/120) [LSB]

  11-4-2 Sensitivity ratio
         Set the measurement condition to the standard imaging condition II. After adjusting so that the average
         value of the Gr and Gb signal output is 352 [LSB], measure the R signal output (VR [LSB]), the Gr and
         Gb signal outputs (VGr, VGb [LSB]) and the B signal output (VB [LSB]) at the imaging area Center in
         frame readout mode, and substitute the values into the following formulas.

         VG = (VGr + VGb) /2

         RG = VR/VG

         BG = VB/VG

  11-4-3 Saturation signal
         Set the measurement condition to the standard imaging condition II. After adjusting the luminous Intensity to 10
         times the intensity with the average value of the Gr, Gb signal outputs, 352 [LSB], measure the average value of
         the Gr, Gb, R and B signal outputs.

  11-4-4 Video signal shading
         Set the measurement condition to the standard imaging condition II. With the lens diaphragm at F2.8, adjust the
         luminous intensity so that the average value of the Gr and Gb signal outputs is 352 [LSB]. Then measure the
         maximum value (Gmax [LSB]) and minimum value (Gmin [LSB]) of the Gr and Gb signal outputs, and substitute
         the values into the following formula.

         SH = (Gmax –Gmin) /Gmax × 100 [%]

  11-4-5 Dark signal
         Measure the output difference between 1/15 [s] signal output (Va) and 1/15000 or less [s] signal output (Vb) at the
         device ambient temperature of 60 ˚C and the device in the light-obstructed state, and calculate the signal output at
         1/15 [s] storage by them using the following approximate formula. Then, this is Vdt [LSB].

         Vdt = (Va – Vb) ≈ (Va - Vb)× (1/15) / [(1/15) – (1/15000)] [LSB]

                                                        43
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 44 页

IMX586-AAJH5-C

12. Spot Pixel Specification

      Table 22   Spot Pixel Specifications
      (Full size@30 frame/s，VANA1 = 2.9V，VANA2 = 1.8V，VDIG1,2 = 1.1 V，VIF = 1.8 V，Tj = 60 ˚C)

                                                      Maximum distorted pixels in each zone             Measur
              Type of              Level
                                                                                                        ement      Remarks
             distortion           Note 1)                Zone2D                       Other             method
       Black or white                                                        No evaluation criteria
                                 30 % ≤ D                  240                                          12-3-1
       pixels at high light                                                  applied
                                                                                                                   1/30
       White pixels in                                                       No evaluation criteria
                               32 (LSB) ≤ D                3648                                         12-3-2     storage
       the dark                                                              applied
                                                                                                                   Note 2)

      Note) 1.   D...Spot pixel level.
            2.   Continuous same color pixels in the horizontal or vertical direction are NG.
            3.   Defect pixels are measured with all optional image processing features
                  (DPC, LSC, QBC Re-mosaic) disabled.
            4.   The maximum quantity pixel counts of 240 for Bright Pixels and 3648 for Dark Pixels are total of
                  R + Gr + Gb + B individual pixels from any colour channels.
            5.   The analog gain for both the Illuminated and Dark defect conditions is 1dB.
            6.   The above chart (hereinafter referred to as the “Spot Pixel Specifications”) is the standard only for
                 sorting image sensor products in this specification book (hereinafter referred to as the “PRODUCTS”)
                 before shipment from a manufacturing factory. Sony Semiconductor Solutions Corporation and its
                 distributors (collectively hereinafter referred to as the “Seller”) disclaim and will not assume any liability
                 even if actual number of distorted pixels of the PRODUCTS delivered to you exceeds the maximum
                 number set forth in the Spot Pixel Specifications. You are solely liable for any claim, damage or liability
                 arising from or in connection with such distorted pixels. If the Seller separately has its own product
                 warranty program for the PRODUCTS (the “Program”), the conditions in this specification book shall
                 prevail over the Program and the Seller shall not assume any liability under the Program to the extent
                 there is contradiction.

                                                        44
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 45 页

IMX586-AAJH5-C

    12-1 Notice on White Pixels Specifications

           After shipment inspection of CMOS image sensors, pixels of CMOS image sensors may be distorted and then
           distorted pixels may cause white point effects in dark signals in picture images. (Such white point effects
           shall be hereinafter referred to as "White Pixels.")
           Particle radiation such as cosmic rays etc. is one of the causes of White Pixels.
           Unfortunately, it is not possible with current scientific technology for CMOS image sensors to prevent such
           distorted pixels. It is recommended that when you use CMOS image sensors, you should consider taking
           measures against White Pixels, such as adoption of automatic compensation systems for White Pixels and
           establishment of quality assurance standards.
           White Pixels may be also caused by alpha radiation, which will be emitted in a process of decay of radioactive
           isotopes which inevitably exist in the air in minute amounts and may exist in materials or parts of CMOS image
           sensor devices (e.g. packaging materials, seal glass, wiring materials and IC chips). It is recommended that
           you should use materials or parts which do not include radioactive isotopes, which are sources of alpha
           radiation, and consider taking measures, such as adoption of vacuum packaging technologies in order to
           ensure that the PRODUCTS are not exposed to the air. As the density of radioactive isotopes in the air of the
           underground space may become thicker than that on the ground, it is highly recommended to ensure the
           PRODUCTS are not exposed to the air in using or storing the PRODUCTS at the underground space.

             [For Your Reference]

             The Annual number of White Pixels Occurrence Caused by Particle Radiation such as cosmic rays etc.

             The data in the below chart shows the estimated annual number of White Pixels occurrence caused by particle
             radiation such as cosmic rays etc. in a single-story building in Tokyo at an altitude of 0 meters. The data shows
             estimated number of White Pixels based on records of past field tests calculated taking structures and electrical
             properties of each device into account. However, the data in the chart is for your reference purpose only, and shall
             not be construed as part of any CMOS image sensor product specifications which the Seller warrants.

             Example of Annual Number of Occurrence

                         White Pixel Level (in case of integration time = 1/30 s)
                                                                                    Annual number of occurrence
                                               (Tj = 60 ˚C)

                                            23 LSB or higher                                   2.6   pcs
                                            41 LSB or higher                                   1.7   pcs
                                            97 LSB or higher                                   0.9   pcs
                                           202 LSB or higher                                   0.6   pcs
                                           291 LSB or higher                                   0.4   pcs

       Note 1) The above data indicates the number of White Pixels occurrence when a CMOS image sensor is left
               for a year.
       Note 2) The annual number of White Pixels occurrence fluctuates depending on the CMOS image sensor storage
               environment (such as altitude, geomagnetic latitude and building structure), time (solar activity effects)
               and so on. Moreover, there may be statistic errors. Please take notice and understand that this is an
               example of test data with experiments that have being conducted over a specific time period and in
               a specific environment.
       Note 3) This data does not guarantee the upper limits of the annual number of White Pixels occurrence.

                                                                                                     Material_No.06-0.0.9

                                                        45
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 46 页

IMX586-AAJH5-C

    12-2 Measurement Method for Spot Pixels
      Measure under the standard imaging condition II.

    12-3 Spot Pixel Pattern Specifications

  12-3-1 Black or white pixels at high light
         After adjusting the average value of the Gr/Gb signal output to 352 LSB, measure the local dip point (black pixel at
         high light, VXB) and peak point (white pixel at high light, VXK) in the Gr/Gb/R/B signal output Vx (x = Gr/Gb/R/B),
         and substitute the values into the following formula.
         The 352 LSB does not include the dark level offset of 64. The average value is calculated using the signal level
         output of Zone 2D.

               D K ( White Pixel level     ) = ( V XK / V X ) x 100 [%]

               D B ( Black Pixel level     ) = ( V XB / V X ) x 100 [%]

                                                                          Average value of Vx (x=Gr/Gb/R/B)

                                         Figure 29    Measurement Method for Spot Pixels

  12-3-2 White pixels in the dark
         Set the device to a dark setting and measure the local peak point of the signal output waveform using the average
         value of the dark signal output as a reference.

                                                        46
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 47 页

IMX586-AAJH5-C

13. CRA Characteristics of Recommended Lens

                                         Figure 30   CRA characteristics

                                                        47
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 48 页

IMX586-AAJH5-C

14. Notes on Handling

      1. Static charge prevention
      Image sensors are easily damaged by static discharge. Before handling be sure to take the following
      protective measures.
        (1) Either handle bare handed or use non-chargeable gloves, clothes or material.
            Also use conductive shoes.
        (2) Use a wrist strap when handling directly.
        (3) Install grounded conductive mats on the floor and working table to prevent the generation of static
            electricity.
        (4) Ionized air is recommended for discharge when handling image sensors.
        (5) For the shipment of mounted boards, use boxes treated for the prevention of static charges.

      2. Protection from dust and dirt
        (1) Perform all work in a clean environment.
        (2) Do not touch the chip surface with hand and make any object contact with it.
        (3) Keep in a dedicated case to protect from dust and dirt. To prevent dew condensation, preheat or
            precool when moving to a room with great temperature differences.

      3. Others
        (1) Do not expose to strong light (sun rays) for long periods, as the color filters of color devices will
            be discolored.
        (2) Exposure to high temperature or humidity will affect the characteristics. Accordingly avoid storage
            or use in such conditions.
        (3) This product is precision optical parts, so care should be taken not to apply excessive mechanical
            shocks or force.
        (4) Reliability assurance of this product should be ignored because it is a bare chip.
        (5) Note that imaging characteristics of the sensor may be affected when approaching strong
            electromagnetic wave or magnetic field during operation.
        (6) Note that X-ray inspection may damage characteristics of the sensor.
        (7) Note that the sensor may be damaged when using ultraviolet ray and infrared ray on mounting it.
        (8) Note that image may be affected by the light leaked to optical black when using an infrared cut
            filter that has transparency in near infrared ray area during shooting subjects with high luminance.

                                                        48
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 49 页

IMX586-AAJH5-C

15. Notes on Handling (Additional items concerning bare chip mounting of stacked-type CMOS
    image sensors)

    Collet contact is allowed in areas other than the pixel area, bonding pads, scribe area, and chip edge.
    Contact with areas other than the contact-allowed area may result in problems such as dust emission or
    electrostatic breakdown.

           Collet contact-prohibited areas

           ・Pixel area: Abnormal images
           ・Bonding pad: Circuit electrostatic breakdown
                          (Please note that this rule is not applicable for electrostatic breakdown prevention areas.)
           ・Scribe area: Dust emission due to chipping
           ・Chip edge: Dust emission due to chip breakage

           Note: Ensure sufficient positional accuracy during the pickup work.
                 Separate the collet contact surfaces and contact-prohibited areas as much as possible.
                                                                             (3690.0, 2767.5)
                                                             256.1um

                                                              (3200.0, 2316.8)

                                                                                        5214.6um
                       5076um

                                                     Chip center
                                                       (0 . 0)                    118.5um

                    118.5um        Optical center                                316.1um
                                     (0, -83.2)

                                                                                 434.6um
                        316.1um

                         434.6um

                                                                                                   Scribe 62um

                                (-3200.0, -2483.2)            208.1um

                                                                          Scribe 62um                  Possible Collet Contact Area
                 (-3690.0, -2767.5)

                                                       Figure 31       Prohibited Area

   Ultrasonic chip cleaning is prohibited.
   This may result in dust emission from cut surfaces.

                                                                                                                 Material_No.20-0.0.3

                                                        49
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation

## 第 50 页

IMX586-AAJH5-C

16. Open Source Software License

* Copyright (C) 2010-2013 ARM Limited. All rights reserved.

* Redistribution and use in source and binary forms, with or without
* modification, are permitted provided that the following conditions
* are met:
*    - Redistributions of source code must retain the above copyright
*       notice, this list of conditions and the following disclaimer.
*    - Redistributions in binary form must reproduce the above copyright
*       notice, this list of conditions and the following disclaimer in
*       the documentation and/or other materials provided with the
*       distribution.
*    - Neither the name of ARM LIMITED nor the names of its contributors
*       may be used to endorse or promote products derived from this
*       software without specific prior written permission.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
* "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
* LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
* FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE
* COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
* INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING,
* BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
* LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
* CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
* LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN
* ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
* POSSIBILITY OF SUCH DAMAGE.

/* Copyright (c) 2009 - 2013 ARM LIMITED
/* Copyright (c) 2012 ARM LIMITED

   All rights reserved.
   Redistribution and use in source and binary forms, with or without
   modification, are permitted provided that the following conditions are met:
   - Redistributions of source code must retain the above copyright
      notice, this list of conditions and the following disclaimer.
   - Redistributions in binary form must reproduce the above copyright
      notice, this list of conditions and the following disclaimer in the
      documentation and/or other materials provided with the distribution.
   - Neither the name of ARM nor the names of its contributors may be used
      to endorse or promote products derived from this software without
      specific prior written permission.
   *
   THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
   AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
   IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
   ARE DISCLAIMED. IN NO EVENT SHALL COPYRIGHT HOLDERS AND CONTRIBUTORS BE
   LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
   CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
   SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
   INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
   CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
   ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
   POSSIBILITY OF SUCH DAMAGE.

                                                        50
Copyright 2018, 2019 Sony Semiconductor Solutions Corporation
