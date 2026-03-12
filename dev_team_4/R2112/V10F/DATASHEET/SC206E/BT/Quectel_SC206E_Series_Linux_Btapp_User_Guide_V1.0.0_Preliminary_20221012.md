SC206E Series Linux
Btapp User Guide

  Smart Module Series

  Version: 1.0.0

  Date: 2022-10-12

  Status: Preliminary

Smart  Module  Series

At  Quectel,  our  aim  is  to  provide  timely  and  comprehensive  services  to  our  customers.  If  you
require any assistance, please contact our headquarters:

Quectel Wireless Solutions Co., Ltd.
Building 5, Shanghai Business Park Phase III (Area B), No.1016 Tianlin Road, Minhang District, Shanghai
200233, China
Tel: +86 21 5108 6236
Email: info@quectel.com

Or our local offices. For more information, please visit:
http://www.quectel.com/support/sales.htm.

For technical support, or to report documentation errors, please visit:
http://www.quectel.com/support/technical.htm.
Or email us at: support@quectel.com.

Legal Notices
We offer information as a service to you. The provided information is based on your requirements and we
make every effort to ensure its quality. You agree that you are responsible for using independent analysis
and evaluation in designing intended products, and we provide reference designs for illustrative purposes
only. Before using any hardware, software or service guided by this document, please read this notice
carefully. Even though we employ commercially reasonable efforts to provide the best possible experience,
you hereby acknowledge and agree that this document and related services hereunder are provided to
you  on  an  “as  available”  basis. We  may  revise  or  restate  this  document  from  time  to  time  at  our  sole
discretion without any prior notice to you.

Use and Disclosure Restrictions

License Agreements

Documents and information provided by us shall be kept confidential, unless specific permission is granted.
They shall not be accessed or used for any purpose except as expressly provided herein.

Copyright

Our and third-party products hereunder may contain copyrighted material. Such copyrighted material shall
not  be  copied,  reproduced,  distributed,  merged,  published,  translated,  or  modified  without  prior  written
consent.  We  and  the  third  party  have  exclusive  rights  over  copyrighted  material.  No  license  shall  be
granted  or  conveyed  under  any  patents,  copyrights,  trademarks,  or  service  mark  rights.  To  avoid
ambiguities, purchasing in any form cannot be deemed as granting a license other than the normal non-
exclusive,  royalty-free  license  to  use  the  material.  We  reserve  the  right  to  take  legal  action  for
noncompliance with abovementioned requirements, unauthorized use, or other illegal or malicious use of
the material.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        1  / 15

Smart  Module  Series

Trademarks

Except as otherwise set forth herein, nothing in this document shall be construed as conferring any rights
to use any trademark, trade name or name, abbreviation, or counterfeit product thereof owned by Quectel
or any third party in advertising, publicity, or other aspects.

Third-Party Rights

This document may refer to hardware, software and/or documentation owned by one or more third parties
(“third-party  materials”).  Use  of  such  third-party  materials  shall  be  governed  by  all  restrictions  and
obligations applicable thereto.

We  make  no  warranty  or  representation,  either  express  or  implied,  regarding  the  third-party  materials,
including but not limited to any implied or statutory, warranties of merchantability or fitness for a particular
purpose,  quiet  enjoyment,  system  integration,  information accuracy,  and  non-infringement  of  any  third-
party  intellectual  property  rights  with  regard  to  the  licensed  technology  or  use  thereof.  Nothing  herein
constitutes a representation or warranty by us to either develop, enhance, modify, distribute, market, sell,
offer for sale, or otherwise maintain production of any our products or any other hardware, software, device,
tool,  information,  or  product.  We  moreover  disclaim  any  and  all  warranties  arising  from  the  course  of
dealing or usage of trade.

Privacy Policy
To implement module functionality, certain device data are uploaded to Quectel’s or third-party’s servers,
including  carriers,  chipset  suppliers  or  customer-designated  servers.  Quectel,  strictly  abiding  by  the
relevant laws and regulations, shall retain, use, disclose or otherwise process relevant data for the purpose
of performing the service only or as permitted by applicable laws. Before data interaction with third parties,
please be informed of their privacy and data security policy.

Disclaimer
a)  We acknowledge no liability for any injury or damage arising from the reliance upon the information.
b)  We  shall  bear  no  liability  resulting  from  any  inaccuracies  or  omissions,  or  from  the  use  of  the

information contained herein.

c)  While we have made every effort to ensure that the functions and features under development are
free  from  errors,  it  is  possible  that  they  could  contain  errors,  inaccuracies,  and  omissions.  Unless
otherwise provided by valid agreement, we make no warranties of any kind, either implied or express,
and exclude all liability for any loss or damage suffered in connection with the use of features and
functions under development, to the maximum extent permitted by law, regardless of whether such
loss or damage may have been foreseeable.

d)  We are not responsible for the accessibility, safety, accuracy, availability, legality, or completeness of
information, advertising, commercial offers, products, services, and materials on third-party websites
and third-party resources.

Copyright © Quectel Wireless Solutions Co., Ltd. 2022. All rights reserved.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        2  / 15

Smart  Module  Series

About the Document

Revision History

Version

Date

Author

Description

-

2022-10-12

Xisco LIU

Creation of the document

1.0.0

2022-10-12

Xisco LIU

Preliminary

SC206E_Series_Linux_Btapp_User_Guide                                                                                        3  / 15

Smart  Module  Series

Contents

About the Document .................................................................................................................................. 3
Contents ...................................................................................................................................................... 4

1

Introduction ......................................................................................................................................... 5

2  Environment Preparation ................................................................................................................... 6
2.1.  Environment ............................................................................................................................... 6

3  Command Execution Procedure ....................................................................................................... 7
3.1.  GAP Profile Test ........................................................................................................................ 7
3.2.  OPP Profile Test ...................................................................................................................... 12
3.2.1.  OPP Server ................................................................................................................... 12
3.2.2.  OPP Client ..................................................................................................................... 13

SC206E_Series_Linux_Btapp_User_Guide                                                                                        4  / 15

Smart  Module  Series

1  Introduction

This document guides Quectel customer to develop Bluetooth application on Smart Product.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        5  / 15

Smart  Module  Series

2  Environment  Preparation

2.1. Environment

⚫  Two modules or one module and a smart phone.

⚫  Connect usb and run the command on shell window.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        6  / 15

Smart  Module  Series

3  Command  Execution  Procedure

3.1. GAP Profile Test

1.  Connect usb and run the commands on shell window for starting the server.

NOTE

After executing btapp, if there is no response, press "Enter" key on the keyboard please.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        7  / 15

2.

Input gap_menu to take you to GAP menu.

Smart  Module  Series

3.

Input enable to enable bluetooth and input disble to disable Bluetooth.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        8  / 15

4.  After  enable  bluetooth  input  inquiry  to  search  for  accessory  Bluetooth  devices.  The  Inquiry  is
automatically stopped after a period of time.

Smart  Module  Series

5.

Input cancel_inquiry during inquiry to stop the inquiry and display the inquiry list.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        9  / 15

6.

Input inquiry_list to to display the inquiry list.

Smart  Module  Series

7.  Pair <BD ADDRESS> BD address in this command is the address of device which you want to pair.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        10  / 15

8.

Input bonded_list to to display the bonded list.

Smart  Module  Series

9.  Unpair <BD ADDRESS> BD address in this command is the address of device which you want to
unpair.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        11  / 15

Smart  Module  Series

3.2. OPP Profile Test

3.2.1.  OPP Server

1.  Pairs with the target Bluetooth device to receive the file. Switch to OPP menu and register.

2.  Use the mobile phone to select Bluetooth to send the file, and then EUT will prompt you whether to
accept it. After you enter accept, EUT can receive the file.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        12  / 15

Smart  Module  Series

3.  Received file stored at /data/misc/bluetooth/.

3.2.2.  OPP Client

1.  Push the file that need to be send to data/misc/bluetooth/.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        13  / 15

2.  Pairs with the target Bluetooth device to receive the file. Switch to opp_menu and register.

Smart  Module  Series

3.  Send the file to be sent according to the Bluetooth address.

SC206E_Series_Linux_Btapp_User_Guide                                                                                        14  / 15

4.  Accept files sent by DUT on the mobile page.

Smart  Module  Series

SC206E_Series_Linux_Btapp_User_Guide                                                                                        15  / 15

