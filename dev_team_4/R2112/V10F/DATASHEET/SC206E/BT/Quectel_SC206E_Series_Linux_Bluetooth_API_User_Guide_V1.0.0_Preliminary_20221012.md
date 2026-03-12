SC206E Series Linux
Bluetooth API User Guide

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

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          1  / 15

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

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          2  / 15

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

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          3  / 15

Smart  Module  Series

Contents

About the Document .................................................................................................................................. 3
Contents ...................................................................................................................................................... 4

1

Introduction ......................................................................................................................................... 5

2  API Introduction .................................................................................................................................. 6
2.1.  API Files ..................................................................................................................................... 6
2.2.  QL_BT_init ................................................................................................................................. 6
2.3.  QL_BT_enable_with_scan ......................................................................................................... 7
2.4.  QL_BT_AddRxIndMsgHandler .................................................................................................. 8
2.5.  QL_BT_enable ........................................................................................................................... 9
2.6.  QL_BT_disable ........................................................................................................................ 10
2.7.  QL_BT_scan ............................................................................................................................ 11
2.8.  QL_BT_unscan ........................................................................................................................ 12
2.9.  QL_BT_pair .............................................................................................................................. 12
2.10.  QL_BT_ssp_reply .................................................................................................................... 13
2.11.  QL_BT_unpair .......................................................................................................................... 14

3  Bluetooth Demonstration ................................................................................................................. 15
3.1.  Demonstration Steps ............................................................................................................... 15
3.2.  Source Code ............................................................................................................................ 15

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          4  / 15

Smart  Module  Series

1  Introduction

This document guides Quectel customer to develop Bluetooth application on Smart Product.

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          5  / 15

Smart  Module  Series

2  API  Introduction

2.1. API Files

File Name: quectel-core/ql-bluetooth/inc/ql_bt.h

    quectel-core/ql-bluetooth/inc/ql_error.h
    quectel-core/ql-bluetooth/lib/libql_bluetooth.so

2.2. QL_BT_init

This function loads hal library and initial Bluetooth module.

⚫  Prototype

int QL_BT_init()

⚫  Parameter

None.

⚫  Return Value

0

Succeed

Other

Failed

Code Example and Result:

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          6  / 15

Smart  Module  Series

2.3. QL_BT_enable_with_scan

This function enables Bluetooth, then scan Bluetooth list.

⚫  Prototype

int QL_BT_enable_with_scan()

⚫  Parameter

None.

⚫  Return Value

0
Other

Succeed
Failed

Code Example and Result:

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          7  / 15

Smart  Module  Series

2.4. QL_BT_AddRxIndMsgHandler

This function adds Event Handler Listener.

⚫  Prototype

int QL_BT_AddRxIndMsgHandler(QL_BT_RxIndNotify_Func_t handlerPtr,void *contextPtr)

⚫  Parameter

handlerPtr:
[In] Event handler function.

contextPtr:
[In] Context Pointer,Genery is NULL.

⚫  Return Value

0
Other

Succeed
Failed

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          8  / 15

Code Example and Result:

Smart  Module  Series

2.5. QL_BT_enable

This function enables Bluetooth Adapter.

⚫  Prototype

int QL_BT_enable()

⚫  Parameter

None.

⚫  Return Value

0
Other

Succeed
Failed

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          9  / 15

Code Example and Result:

Smart  Module  Series

2.6. QL_BT_disable

This function disables Bluetooth Adapter.

⚫  Prototype

int QL_BT_disable()

⚫  Parameter

None.

⚫  Return Value

0
Other

Succeed
Failed

Code Example and Result:

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          10  / 15

Smart  Module  Series

2.7. QL_BT_scan

This function scans Bluetooth List.

⚫  Prototype

int QL_BT_scan()

⚫  Parameter

None.

⚫  Return Value

0
Other

Succeed
Failed

Code Example and Result:

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          11  / 15

Smart  Module  Series

2.8. QL_BT_unscan

This function stops Bluetooth discovery.

⚫  Prototype

int QL_BT_unscan()

⚫  Parameter

None.

⚫  Return Value

0
Other

Succeed
Failed

Code Example and Result:

2.9. QL_BT_pair

This function pairs Bluetooth device.

⚫  Prototype

int QL_BT_pair(char *remote_address)

⚫  Parameter

remote_address:
[In] Other device address.

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          12  / 15

Smart  Module  Series

⚫  Return Value

0
Other

Succeed
Failed

Code Example and Result:

2.10.  QL_BT_ssp_reply

This function is securiy simple pair repley function.

⚫  Prototype

int  QL_BT_ssp_reply(const  bt_bdaddr_t  bd_addr,    bt_ssp_variant_t  variant,uint8_t  accept,  uint32_t
passkey)

⚫  Parameter

bd_addr:
[In] Other device address.

accept:
[In] Yes or not.

passkey:
[In] Pin code.

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          13  / 15

Smart  Module  Series

⚫  Return Value

0
Other
Code Example and Result:

Succeed
Failed

2.11.  QL_BT_unpair

This function unpairs Bluetooth device。

⚫  Prototype

int QL_BT_unpair()

⚫  Parameter

None.

⚫  Return Value

0
Other

Succeed
Failed

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          14  / 15

Smart  Module  Series

3  Bluetooth  Demonstration

3.1. Demonstration Steps

The demonstration steps of Bluetooth are as follows.

Insert the Wi-Fi/BT antenna.

1.
2.  Come into Bluetooth APP.

3.2. Source Code

Source code: quectel-app/bluetooth-test

poky/meta-qti-bt/recipes/bttest/bttest_0.1.bb

SC206E_Series_Linux_Bluetooth_API_User_Guide                                                                          15  / 15

