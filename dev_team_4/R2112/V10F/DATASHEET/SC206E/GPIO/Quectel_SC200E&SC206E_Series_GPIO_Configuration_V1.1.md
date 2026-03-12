## Title Page
| Unnamed: 0 | Unnamed: 1 |
| --- | --- |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | SC200E&SC206E Series |
| NaN | GPIO Configuration |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | NaN |
| NaN | Smart Module Series |
| NaN | Version: 1.1 |
| NaN | Date: 2022-07-19 |
| NaN | Status: Released |

## Foreword
| Unnamed: 0 | Unnamed: 1 |
| --- | --- |
| NaN | NaN |
| NaN | NaN |
| NaN | At Quectel, our aim is to provide timely and comprehensive services to our customers. If you require any assistance, please contact our headquarters: |
| NaN | NaN |
| NaN | Quectel Wireless Solutions Co., Ltd. |
| NaN | Building 5, Shanghai Business Park Phase III (Area B), No.1016 Tianlin Road, Minhang District, Shanghai 200233, China |
| NaN | Tel: +86 21 5108 6236 |
| NaN | Email: info@quectel.com |
| NaN | NaN |
| NaN | Or our local office. For more information, please visit: |
| NaN | http://www.quectel.com/support/sales.htm |
| NaN | NaN |
| NaN | For technical support, or to report documentation errors, please visit: |
| NaN | http://www.quectel.com/support/technical.htm |
| NaN | Or email to: support@quectel.com |
| NaN | NaN |
| NaN | Legal Notices |
| NaN | We offer information as a service to you. The provided information is based on your requirements and we make every effort to ensure its quality. You agree that you are responsible for using independent analysis and evaluation in designing intended products, and we provide reference designs for illustrative purposes only. Before using any hardware, software or service guided by this document, please read this notice carefully. Even though we employ commercially reasonable efforts to provide the best possible experience, you hereby acknowledge and agree that this document and related services hereunder are provided to you on an “as available” basis. We may revise or restate this document from time to time at our sole discretion without any prior notice to you. |
| NaN | NaN |
| NaN | Use and Disclosure Restrictions |
| NaN | License Agreements |
| NaN | Documents and information provided by us shall be kept confidential, unless specific permission is granted. They shall not be accessed or used for any purpose except as expressly provided herein. |
| NaN | NaN |
| NaN | Copyright |
| NaN | Our and third-party products hereunder may contain copyrighted material. Such copyrighted material shall not be copied, reproduced, distributed, merged, published, translated, or modified without prior written consent. We and the third party have exclusive rights over copyrighted material. No license shall be granted or conveyed under any patents, copyrights, trademarks, or service mark rights. To avoid ambiguities, purchasing in any form cannot be deemed as granting a license other than the normal non-exclusive, royalty-free license to use the material. We reserve the right to take legal action for noncompliance with abovementioned requirements, unauthorized use, or other illegal or malicious use of the material. |
| NaN | NaN |
| NaN | Trademarks |
| NaN | Except as otherwise set forth herein, nothing in this document shall be construed as conferring any rights to use any trademark, trade name or name, abbreviation, or counterfeit product thereof owned by Quectel or any third party in advertising, publicity, or other aspects. |
| NaN | NaN |
| NaN | Third-Party Rights |
| NaN | This document may refer to hardware, software and/or documentation owned by one or more third parties (“third-party materials”). Use of such third-party materials shall be governed by all restrictions and obligations applicable thereto. |
| NaN | NaN |
| NaN | We make no warranty or representation, either express or implied, regarding the third-party materials, including but not limited to any implied or statutory, warranties of merchantability or fitness for a particular purpose, quiet enjoyment, system integration, information accuracy, and non-infringement of any third-party intellectual property rights with regard to the licensed technology or use thereof. Nothing herein constitutes a representation or warranty by us to either develop, enhance, modify, distribute, market, sell, offer for sale, or otherwise maintain production of any our products or any other hardware, software, device, tool, information, or product. We moreover disclaim any and all warranties arising from the course of dealing or usage of trade. |
| NaN | NaN |
| NaN | Privacy Policy |
| NaN | To implement module functionality, certain device data are uploaded to Quectel’s or third-party’s servers, including carriers, chipset suppliers or customer-designated servers. Quectel, strictly abiding by the relevant laws and regulations, shall retain, use, disclose or otherwise process relevant data for the purpose of performing the service only or as permitted by applicable laws. Before data interaction with third parties, please be informed of their privacy and data security policy. |
| NaN | NaN |
| NaN | Disclaimer |
| NaN | a) We acknowledge no liability for any injury or damage arising from the reliance upon the information |
| NaN | b) We shall bear no liability resulting from any inaccuracies or omissions, or from the use of the information contained herein. |
| NaN | c) While we have made every effort to ensure that the functions and features under development are free from errors, it is possible that they could contain errors, inaccuracies, and omissions. Unless otherwise provided by valid agreement, we make no warranties of any kind, either implied or express, and exclude all liability for any loss or damage suffered in connection with the use of features and functions under development, to the maximum extent permitted by law, regardless of whether such loss or damage may have been foreseeable. |
| NaN | d) We are not responsible for the accessibility, safety, accuracy, availability, legality, or completeness of information, advertising, commercial offers, products, services, and materials on third-party websites and third-party resources. |
| NaN | NaN |
| NaN | Copyright © Quectel Wireless Solutions Co., Ltd. 2022. All rights reserved. |

## Revision History
| Unnamed: 0 | Unnamed: 1 | Unnamed: 2 | Unnamed: 3 | Unnamed: 4 |
| --- | --- | --- | --- | --- |
| NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN |
| NaN | Version | Date | Author | Description |
| NaN | - | 2021-08-05 | Dorian MENG | Creation of the document |
| NaN | 1.0 | 2022-01-19 | Dorian MENG | First official release |
| NaN | 1.1 | 2022-07-19 | Dorian MENG | Added applicable module: SC206E series. |

## GPIO Configuration
| Interface | Pin No. | Pin Name | Pin Description (Default Function) | Power Domain | Wakeup | Status After Reset | Alternate Function 0 (GPIO No.) | Alternate Function 1 | Alternate Function 2 | Alternate Function 3 | Alternate Function 4 | Comment |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| GPIO | 33.0 | GPIO\_28 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_28 | CAM\_MCLK3 | CCI\_TIMER2 | - | - | NaN |
| NaN | 97.0 | GPIO\_31 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_31 | - | - | - | - | NaN |
| NaN | 99.0 | GPIO\_32 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_32 | - | CCI\_TIMER3 | - | - | NaN |
| NaN | 107.0 | GPIO\_35 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_35 | ALPS\_INT | - | - | - | NaN |
| NaN | 108.0 | GPIO\_33 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_33 | GYRO\_INT | - | - | - | NaN |
| NaN | 109.0 | GPIO\_34 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_34 | MAG\_INT | - | - | - | NaN |
| NaN | 110.0 | GPIO\_36 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_36 | ACCL\_INT | - | - | - | NaN |
| NaN | 100.0 | GPIO\_55 | General-purpose input/output | 1.8 V | - | B-PD:nppukp | GPIO\_55 | - | - | - | - | NaN |
| NaN | 106.0 | GPIO\_56 | General-purpose input/output | 1.8 V | - | B-PD:nppukp | GPIO\_56 | - | - | - | - | NaN |
| NaN | 112.0 | GPIO\_57 | General-purpose input/output | 1.8 V | - | B-PD:nppukp | GPIO\_57 | - | - | - | - | Cannot be pulled up during startup. |
| NaN | 113.0 | GPIO\_58 | General-purpose input/output | 1.8 V | - | B-PD:nppukp | GPIO\_58 | - | - | - | - | NaN |
| NaN | 123.0 | GPIO\_60 | General-purpose input/output | 1.8 V | - | B-PD:nppukp | GPIO\_60 | - | - | - | - | NaN |
| NaN | 182.0 | GPIO\_86 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_86 | NFC\_CLK\_REQ | - | - | - | NaN |
| NaN | 177.0 | GPIO\_112 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_112 | - | LPI\_I2C5\_SCL | LPI\_UART5\_RX | - | NaN |
| NaN | 267.0 | GPIO\_111 | General-purpose input/output | 1.8 V | - | B-PD:nppukp | GPIO\_111 | - | LPI\_I2C5\_SDA | LPI\_UART5\_TX | - | NaN |
| NaN | 265.0 | GPIO\_98 | General-purpose input/output | 1.8 V | - | B-PD:nppukp | GPIO\_98 | LPI\_MI2S0\_CLK | LPI\_DMIC1\_CLK | - | - | NaN |
| NaN | 105.0 | GPIO\_99 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_99 | LPI\_MI2S0\_WS | LPI\_DMIC1\_DATA | - | - | NaN |
| NaN | 264.0 | GPIO\_100 | General-purpose input/output | 1.8 V | - | B-PD:nppukp | GPIO\_100 | LPI\_MI2S0\_DATA0 | LPI\_DMIC2\_CLK | - | - | NaN |
| NaN | 239.0 | GPIO\_101 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_101 | LPI\_MI2S0\_DATA1 | LPI\_DMIC2\_DATA | - | - | NaN |
| NaN | 104.0 | GPIO\_102 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_102 | LPI\_MI2S1\_CLK | - | - | - | NaN |
| NaN | 103.0 | GPIO\_103 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_103 | LPI\_MI2S1\_WS | - | - | - | NaN |
| NaN | 101.0 | GPIO\_104 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_104 | LPI\_MI2S1\_DATA0 | - | - | - | NaN |
| NaN | 102.0 | GPIO\_105 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_105 | LPI\_MI2S1\_DATA1 | - | - | - | NaN |
| NaN | 90.0 | GPIO\_106 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_106 | - | - | - | - | NaN |
| NaN | 98.0 | GPIO\_107 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_107 | - | - | - | - | NaN |
| NaN | 118.0 | GPIO\_14 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_14 | SPI\_MISO | UART\_CTS | I2C\_SDA | - | QUP SE5. |
| NaN | 119.0 | GPIO\_15 | General-purpose input/output | 1.8 V | - | B-PD:nppukp | GPIO\_15 | SPI\_MOSI | UART\_RTS | I2C\_SCL | - | NaN |
| NaN | 116.0 | GPIO\_16 | General-purpose input/output | 1.8 V | - | B-PD:nppukp | GPIO\_16 | SPI\_SCLK | UART\_TX | - | - | NaN |
| NaN | 117.0 | GPIO\_17 | General-purpose input/output | 1.8 V | √ | B-PD:nppukp | GPIO\_17 | SPI\_CS\_N | UART\_RX | - | - | NaN |
| NaN | 124.0 | PMU\_GPIO03 | General-purpose input/output | 1.8 V/VBAT | - | IN/PD | PMU\_GPIO03 | - | - | - | - | NaN |
| NaN | 115.0 | PMU\_GPIO04 | General-purpose input/output | 1.8 V/VBAT | - | IN/PD | PMU\_GPIO04 | - | - | - | - | NaN |
| NaN | 127.0 | PMU\_GPIO08 | General-purpose input/output | 1.8 V | - | IN/PD | PMU\_GPIO08 | - | - | - | - | NaN |
| NaN | 201.0 | PMU\_GPIO07 | General-purpose input/output | 1.8 V | - | IN/PD | PMU\_GPIO07 | - | - | - | - | NaN |
| SD card | 45.0 | SD\_DET | SD card hot-plug detect | 1.8 V | √ | B-PD:nppukp | GPIO\_88 | - | - | - | - | NaN |
| (U)SIM | 22.0 | USIM1\_DET | (U)SIM1 card hot-plug detect | 1.8 V | √ | B-PD:nppukp | GPIO\_79 | - | - | - | - | NaN |
| NaN | 17.0 | USIM2\_DET | (U)SIM2 card hot-plug detect | 1.8 V | √ | B-PD:nppukp | GPIO\_75 | - | - | - | - | NaN |
| TP | 30.0 | TP\_INT | TP interrupt | 1.8 V | √ | B-PD:nppukp | GPIO\_80 | SPI\_CS\_N | UART\_RX | - | - | QUP SE2. |
| NaN | 31.0 | TP\_RST | TP reset | 1.8 V | - | B-PD:nppukp | GPIO\_71 | SPI\_SCLK | UART\_TX | - | - | NaN |
| NaN | 47.0 | TP\_I2C\_SCL | TP I2C clock | 1.8 V | - | B-PD:nppukp | GPIO\_7 | SPI\_MOSI | UART\_RTS | I2C\_SCL | - | 1. Need to be pulled up to 1.8 V externally.\n2. Can be used for other I2C devices.\n3. QUP SE2. |
| NaN | 48.0 | TP\_I2C\_SDA | TP I2C data | 1.8 V | √ | B-PD:nppukp | GPIO\_6 | SPI\_MISO | UART\_CTS | I2C\_SDA | - | NaN |
| LCM | 49.0 | LCD\_RST | LCD reset | 1.8 V | - | B-PD:nppukp | GPIO\_82 | - | - | - | - | NaN |
| NaN | 50.0 | LCD\_TE | LCD tearing effect | 1.8 V | √ | B-PD:nppukp | GPIO\_81 | - | - | - | - | NaN |
| Camera | 74.0 | CAM0\_MCLK | Master clock of camera 0 | 1.8 V | - | B-PD:nppukp | GPIO\_20 | - | - | - | - | NaN |
| NaN | 75.0 | CAM1\_MCLK | Master clock of camera 1 | 1.8 V | - | B-PD:nppukp | GPIO\_21 | - | - | - | - | NaN |
| NaN | 165.0 | CAM2\_MCLK | Master clock of camera 2 | 1.8 V | √ | B-PD:nppukp | GPIO\_27 | - | - | - | - | NaN |
| NaN | 79.0 | CAM0\_RST | Reset of camera 0 | 1.8 V | √ | B-PD:nppukp | GPIO\_18 | - | - | - | - | NaN |
| NaN | 81.0 | CAM1\_RST | Reset of camera 1 | 1.8 V | √ | B-PD:nppukp | GPIO\_19 | - | - | - | - | NaN |
| NaN | 164.0 | CAM2\_RST | Reset of camera 2 | 1.8 V | √ | B-PD:nppukp | GPIO\_24 | CCI\_TIMER1 | - | - | - | NaN |
| NaN | 80.0 | CAM0\_PWDN | Power down of camera 0 | 1.8 V | √ | B-PD:nppukp | GPIO\_4 | SPI\_MISO | UART\_CTS | I2C\_SDA | - | QUP SE1. |
| NaN | 82.0 | CAM1\_PWDN | Power down of camera 1 | 1.8 V | - | B-PD:nppukp | GPIO\_5 | SPI\_MOSI | UART\_RTS | I2C\_SCL | - | NaN |
| NaN | 163.0 | CAM2\_PWDN | Power down of camera 2 | 1.8 V | - | B-PD:nppukp | GPIO\_108 | - | - | - | - | NaN |
| NaN | 83.0 | CAM0\_I2C\_SCL | I2C clock of camera 0 | 1.8 V | - | B-PD:nppukp | GPIO\_23 | CCI\_I2C\_SCL0 | - | - | - | 1. Need to be pulled up to 1.8 V externally.\n2. For I2C application, these pins can only be used for camera I2C and can not be connected to other I2C devices. |
| NaN | 84.0 | CAM0\_I2C\_SDA | I2C data of camera 0 | 1.8 V | - | B-PD:nppukp | GPIO\_22 | CCI\_I2C\_SDA0 | - | - | - | NaN |
| NaN | 166.0 | CAM1\_I2C\_SCL | I2C clock of camera 1 | 1.8 V | - | B-PD:nppukp | GPIO\_30 | CCI\_I2C\_SCL1 | - | - | - | NaN |
| NaN | 205.0 | CAM1\_I2C\_SDA | I2C data of camera 1 | 1.8 V | - | B-PD:nppukp | GPIO\_29 | CCI\_I2C\_SDA1 | - | - | - | NaN |
| Keypad | 95.0 | VOL\_UP | Volume up | 1.8 V | √ | B-PD:nppukp | GPIO\_96 | SPI\_MISO | UART\_CTS | I2C\_SDA | - | QUP SE4. |
| NaN | 96.0 | VOL\_DOWN | Volume down | 1.8 V | √ | B-PD:nppukp | GPIO\_97 | SPI\_MOSI | UART\_RTS | I2C\_SCL | - | NaN |
| UART | 93.0 | DBG\_RXD | Debug UART receive | 1.8 V | √ | B-PD:nppukp | GPIO\_13 | SPI\_CS\_N | UART\_RX | - | - | QUP SE4. |
| NaN | 94.0 | DBG\_TXD | Debug UART transmit | 1.8 V | - | B-PD:nppukp | GPIO\_12 | SPI\_SCLK | UART\_TX | - | - | NaN |
| NaN | 34.0 | UART0\_TXD | UART0 transmit | 1.8 V | - | B-PD:nppukp | GPIO\_2 | SPI\_SCLK | UART\_TX | - | - | QUP SE0. |
| NaN | 35.0 | UART0\_RXD | UART0 receive | 1.8 V | √ | B-PD:nppukp | GPIO\_3 | SPI\_CS\_N | UART\_RX | - | - | NaN |
| NaN | 36.0 | UART0\_CTS | DCE clear to send signal from DTE | 1.8 V | √ | B-PD:nppukp | GPIO\_0 | SPI\_MISO | UART\_CTS | I2C\_SDA | I3C\_SDA | NaN |
| NaN | 37.0 | UART0\_RTS | DCE request to send signal to DTE | 1.8 V | - | B-PD:nppukp | GPIO\_1 | SPI\_MOSI | UART\_RTS | I2C\_SCL | I3C\_SCL | NaN |
| NaN | 154.0 | UART1\_TXD | UART1 transmit | 1.8 V | √ | B-PU:nppukp | GPIO\_69 | SPI\_SCLK | UART\_TX | - | - | QUP SE1. |
| NaN | 153.0 | UART1\_RXD | UART1 receive | 1.8 V | √ | B-PD:nppukp | GPIO\_70 | SPI\_CS\_N | UART\_RX | - | - | NaN |
| Sensor | 91.0 | SENSOR\_I2C\_SCL | I2C clock for external sensor | 1.8 V | - | B-PD:nppukp | GPIO\_110 | LPI\_I3C0\_SCL | - | - | - | 1. Need to be pulled up to 1.8 V externally.\n2. Can only be used to connect sensor devices. |
| NaN | 92.0 | SENSOR\_I2C\_SDA | I2C data for external sensor | 1.8 V | √ | B-PD:nppukp | GPIO\_109 | LPI\_I3C0\_SDA | - | - | - | NaN |
| ADC | 128.0 | ADC | General-purpose ADC interface | 1.8 V | - | IN/PD | PMU\_GPIO06 | - | - | - | - | NaN |
| PWM | 29.0 | PWM | PWM output | 1.8 V | - | IN/PD | PMU\_GPIO02 | - | - | - | - | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NOTE: | NaN | NaN | 1 | Functional description of pins marked with "√": general-purpose interrupt, support wakeup function. | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | 2 | For more details about QUP SE, see sheet QUP Ports. | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | 3 | “B”: bidirectional digital with CMOS input. | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | 4 | "PD": pull-down. | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | 5 | "PU": pull-up. | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | 6 | "PD:nppukp": default pulldown with programmable options following the colon (:) | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | 7 | "PU:nppdkp": default pullup with programmable options following the colon (:) | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | 8 | "IN": input. | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | 9 | Example:"IN/PD" represents input and pull-down. | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | 10 | Please note that pins not shown in the table above cannot be multiplexed into GPIOs. | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |

## QUP Ports
| QUP Serial Engine | Lane | Pin No. | Pin Name | Alternate Function   (GPIO No.) | Alternate Functions | Unnamed: 6 | Unnamed: 7 | Unnamed: 8 | Comment |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| QUP SE0 | Lane0 | 36 | UART0\_CTS | GPIO\_0 | SPI\_MISO | UART\_CTS | I2C\_SDA | I3C\_SDA | The QUP is flexible and programmable to support a wide range of serial\ninterfaces (I2C, I3C, SPI, and UART).\n\nPlease note that only one protocol can be selected in one QUP engine at a time, and  simultaneously UART and I2C functionality is no longer supported.\n\nFor example, for QUP SE0, when pin 36 and pin 37 are used for I2C function, pin 34 and pin 35 can only be used as GPIOs. \n\nFor I3C, IBI (In Band Interrupt) is not supported and separate interrupt line needs to be provisioned for I3C. For details, please contact Quectel technical supports.\n\n |
| NaN | Lane1 | 37 | UART0\_RTS | GPIO\_1 | SPI\_MOSI | UART\_RTS | I2C\_SCL | I3C\_SCL | NaN |
| NaN | Lane2 | 34 | UART0\_TXD | GPIO\_2 | SPI\_SCLK | UART\_TX | - | - | NaN |
| NaN | Lane3 | 35 | UART0\_RXD | GPIO\_3 | SPI\_CS\_N | UART\_RX | - | - | NaN |
| QUP SE1 | Lane0 | 80 | CAM0\_PWDN | GPIO\_4 | SPI\_MISO | UART\_CTS | I2C\_SDA | - | NaN |
| NaN | Lane1 | 82 | CAM1\_PWDN | GPIO\_5 | SPI\_MOSI | UART\_RTS | I2C\_SCL | - | NaN |
| NaN | Lane2 | 154 | UART1\_TXD | GPIO\_69 | SPI\_SCLK | UART\_TX | - | - | NaN |
| NaN | Lane3 | 153 | UART1\_RXD | GPIO\_70 | SPI\_CS\_N | UART\_RX | - | - | NaN |
| QUP SE2 | Lane0 | 48 | TP\_I2C\_SDA | GPIO\_6 | SPI\_MISO | UART\_CTS | I2C\_SDA | - | NaN |
| NaN | Lane1 | 47 | TP\_I2C\_SCL | GPIO\_7 | SPI\_MOSI | UART\_RTS | I2C\_SCL | - | NaN |
| NaN | Lane2 | 31 | TP\_RST | GPIO\_71 | SPI\_SCLK | UART\_TX | - | - | NaN |
| NaN | Lane3 | 30 | TP\_INT | GPIO\_80 | SPI\_CS\_N | UART\_RX | - | - | NaN |
| QUP SE4 | Lane0 | 95 | VOL\_UP | GPIO\_96 | SPI\_MISO | UART\_CTS | I2C\_SDA | - | NaN |
| NaN | Lane1 | 96 | VOL\_DOWN | GPIO\_97 | SPI\_MOSI | UART\_RTS | I2C\_SCL | - | NaN |
| NaN | Lane2 | 94 | DBG\_TXD | GPIO\_12 | SPI\_SCLK | UART\_TX | - | - | NaN |
| NaN | Lane3 | 93 | DBG\_RXD | GPIO\_13 | SPI\_CS\_N | UART\_RX | - | - | NaN |
| QUP SE5 | Lane0 | 118 | GPIO\_14 | GPIO\_14 | SPI\_MISO | UART\_CTS | I2C\_SDA | - | NaN |
| NaN | Lane1 | 119 | GPIO\_15 | GPIO\_15 | SPI\_MOSI | UART\_RTS | I2C\_SCL | - | NaN |
| NaN | Lane2 | 116 | GPIO\_16 | GPIO\_16 | SPI\_SCLK | UART\_TX | - | - | NaN |
| NaN | Lane3 | 117 | GPIO\_17 | GPIO\_17 | SPI\_CS\_N | UART\_RX | - | - | NaN |

## I2S Application
| Unnamed: 0 | Unnamed: 1 | Unnamed: 2 | Unnamed: 3 | Unnamed: 4 | Unnamed: 5 |
| --- | --- | --- | --- | --- | --- |
| NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | No | Pin No. | Pin Name | Pin Multiplexing | Comment |
| NaN | 1 | 265 | GPIO\_98 | LPI\_MI2S0\_CLK | NaN |
| NaN | NaN | 105 | GPIO\_99 | LPI\_MI2S0\_WS | NaN |
| NaN | NaN | 264 | GPIO\_100 | LPI\_MI2S0\_DATA0 | NaN |
| NaN | NaN | 239 | GPIO\_101 | LPI\_MI2S0\_DATA1 | NaN |
| NaN | 2 | 104 | GPIO\_102 | LPI\_MI2S1\_CLK | NaN |
| NaN | NaN | 103 | GPIO\_103 | LPI\_MI2S1\_WS | NaN |
| NaN | NaN | 101 | GPIO\_104 | LPI\_MI2S1\_DATA0 | NaN |
| NaN | NaN | 102 | GPIO\_105 | LPI\_MI2S1\_DATA1 | NaN |