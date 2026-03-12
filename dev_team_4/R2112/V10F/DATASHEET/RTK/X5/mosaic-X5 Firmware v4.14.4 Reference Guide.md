| mosaic-X5  | Reference  |        | Guide           |
| ---------- | ---------- | ------ | --------------- |
| Applicable | to version | 4.14.4 | of the Firmware |

mosaic-X5ReferenceGuide
2023-11-30
Applicabletoversion4.14.4oftheFirmware
©Copyright2000-2023SeptentrioNV/SA.Allrightsreserved.
SeptentrioNV
GreenhillCampus,Interleuvenlaan15i
3001Leuven,Belgium
http://www.septentrio.com
Phone: +3216300800
Fax: +3216221640
@Septentrio
2

LISTOFCONTENTS
List of Contents
Contents........................................................................................... 6
Scope............................................................................................... 7
ListofAcronyms................................................................................. 8
1 HowTo... 12
1.1 ConnecttotheReceiver ................................................................ 13
1.1.1 ViaCOMPorts...................................................................... 13
1.1.2 ViaUSB.............................................................................. 13
1.1.3 ViaaTCP/IPPort................................................................... 13
1.1.3.1 Ethernet.................................................................. 14
1.1.3.2 Ethernet-over-USB...................................................... 14
1.1.3.3 Point-to-PointLink...................................................... 14
1.1.4 ViaaWebBrowser ................................................................ 15
1.1.5 ConnectionDescriptors........................................................... 15
1.2 UnderstandtheOutputoftheReceiver............................................. 17
1.2.1 ProprietaryBinaryOutput(SBF)................................................. 17
1.2.2 NMEA................................................................................ 17
1.2.3 RTCMandCMR .................................................................... 18
1.3 DefineanSBFOutputStream ......................................................... 19
1.4 SavetheConfigurationinNon-VolatileMemory.................................. 20
1.5 ConfiguretheReceiverinDGNSS/RTK-BaseMode ................................ 21
1.5.1 StaticBaseStationMode......................................................... 21
1.5.2 RTKMovingBaseStationMode ................................................. 22
1.6 ConfiguretheReceiverinDGNSS/RTK-RoverMode............................... 24
1.7 DetermineaGNSS-BasedAttitudefromaMovingBase ......................... 25
1.8 ConfiguretheReceiverinNTRIPServerMode ..................................... 27
1.9 ConfiguretheReceiverinNTRIPClientMode...................................... 28
1.10 UsetheBuilt-InNTRIPCaster.......................................................... 29
1.10.1 BroadcastingLocalStreams...................................................... 29
1.10.2 BroadcastingRemoteStreams .................................................. 29
1.11 ConfigureanIPServerPort ............................................................ 31
1.12 ConfigureanIPReceivePort........................................................... 32
1.13 LogSBForNMEA.......................................................................... 33
1.14 LogRINEXFiles............................................................................ 34
3

LISTOFCONTENTS
1.15 DownloadLogFilesfromtheReceiver............................................... 35
1.16 FTPPushLogfiles......................................................................... 37
1.17 CommunicatewithExternalEquipment ............................................ 38
1.18 Generatea"PulsePerSecond"Signal................................................ 39
1.19 TimeTagExternalEvents............................................................... 40
1.20 MonitortheRFSpectrum............................................................... 41
1.21 DetectSpoofingAttacks ................................................................ 42
1.22 UseGalileoOSNMA ...................................................................... 43
1.23 ManageUsers ............................................................................. 44
1.24 UpgradetheReceiver.................................................................... 45
1.25 ChecktheCapabilitiesofyourReceiver............................................. 46
1.26 CheckorChangethePermissionFile ................................................ 47
2 OperationDetails 48
2.1 ChannelAllocationandSignalSelection ............................................ 48
2.2 GenerationofMeasurements ......................................................... 48
2.2.1 Pilotvs. DataComponent ........................................................ 49
2.3 TimeManagement ....................................................................... 50
2.3.1 Free-RunningClock................................................................ 50
2.3.2 ClockSteering...................................................................... 51
2.4 ComputationofPosition,Velocity,andTime(PVTSolution).................... 52
2.4.1 SBASPositioning................................................................... 53
2.4.2 DGNSSPositioning ................................................................ 53
2.4.3 RTKPositioning .................................................................... 54
2.4.3.1 IntegerAmbiguities(RTK-fixed)....................................... 54
2.4.3.2 FloatingAmbiguities(RTK-float)....................................... 54
2.4.3.3 MovingBase............................................................. 54
2.4.4 PrecisePointPositioning ......................................................... 55
2.4.4.1 PPPDatumOffset....................................................... 55
2.4.4.2 TideCorrections......................................................... 55
2.4.5 TransitionbetweenPVTModes.................................................. 56
2.4.6 PVTLatency......................................................................... 56
2.4.7 DatumTransformation ........................................................... 56
2.4.7.1 TransformationtoRegionalDatum .................................. 56
2.4.7.2 TransformationtoLocalDatum ...................................... 57
2.5 AntennaEffects........................................................................... 57
2.5.1 AntennaEffectsinRoverMode.................................................. 58
2.5.2 AntennaEffectsinBaseMode................................................... 59
2.6 GalileoOSNMA............................................................................ 59
2.6.1 UseofOSNMAinSimulatedScenarios......................................... 60
3 CommandLineReference 61
3.1 CommandLineInterfaceOutline..................................................... 62
4

LISTOFCONTENTS
3.1.1 CommandTypes................................................................... 62
3.1.2 CommandLineSyntax............................................................ 62
3.1.3 CommandReplies................................................................. 63
3.1.4 CommandSyntaxTables ......................................................... 64
3.2 CommandDefinitions ................................................................... 67
3.2.1 ReceiverAdministration .......................................................... 67
3.2.2 StandbyandSleepConfiguration ............................................... 85
3.2.3 UserManagement................................................................. 86
3.2.4 TrackingandMeasurementGeneration ....................................... 91
3.2.5 FrontendandInterferenceMitigation..........................................105
3.2.6 NavigationFilter ...................................................................109
3.2.7 Authentication .....................................................................135
3.2.8 AttitudeDetermination...........................................................138
3.2.9 DatumDefinition ..................................................................141
3.2.10 TransformationtoLocalCoordinates...........................................146
3.2.11 TimingandTimeManagement..................................................150
3.2.12 StationSettings ....................................................................159
3.2.13 GeneralInput/Output.............................................................162
3.2.14 NTRIPSettings .....................................................................182
3.2.15 NMEAConfiguration ..............................................................189
3.2.16 SBFConfiguration .................................................................195
3.2.17 RTCMv2.xSettings ................................................................202
3.2.18 RTCMv3.xSettings ................................................................210
3.2.19 CMRv2.0Settings..................................................................218
3.2.20 InternalDiskLogging..............................................................223
3.2.21 FTPPushofLogFiles..............................................................234
3.2.22 MSS/L-BandConfiguration.......................................................237
4 SBFReference 243
4.1 SBFOutline ................................................................................244
4.1.1 SBFBlockHeaderFormat ........................................................244
4.1.2 SBFBlockNamesandNumbers.................................................244
4.1.3 SBFBlockTimeStamp(TOWandWNc).........................................245
4.1.4 Sub-blocks..........................................................................245
4.1.5 PaddingBytes......................................................................246
4.1.6 SBFRevisionNumber.............................................................246
4.1.7 Do-Not-UseValue..................................................................246
4.1.8 OutputRate ........................................................................246
4.1.9 SatelliteIDandGLONASSFrequencyNumber ................................247
4.1.10 SignalType .........................................................................248
4.1.11 ChannelNumbering...............................................................248
4.1.12 DecodingofSBFBlocks...........................................................249
4.2 SBFBlockDefinitions....................................................................250
4.2.1 MeasurementBlocks..............................................................250
4.2.2 NavigationPageBlocks...........................................................264
4.2.3 GPSDecodedMessageBlocks...................................................281
4.2.4 GLONASSDecodedMessageBlocks............................................288
4.2.5 GalileoDecodedMessageBlocks ...............................................291
4.2.6 BeiDouDecodedMessageBlocks...............................................299
4.2.7 QZSSDecodedMessageBlocks .................................................304
5

LISTOFCONTENTS
4.2.8 SBASL1DecodedMessageBlocks ..............................................307
4.2.9 GNSSPosition,VelocityandTimeBlocks.......................................321
4.2.10 GNSSAttitudeBlocks..............................................................354
4.2.11 ReceiverTimeBlocks..............................................................357
4.2.12 ExternalEventBlocks .............................................................359
4.2.13 DifferentialCorrectionBlocks....................................................371
4.2.14 L-BandDemodulatorBlocks .....................................................375
4.2.15 StatusBlocks .......................................................................381
4.2.16 MiscellaneousBlocks .............................................................404
4.3 SBFChangeLog ...........................................................................412
A AttitudeAngles 413
B ListofSBFBlocks 415
C ListofNMEASentences 418
C.1 ProprietaryNMEASentences..........................................................419
C.1.1 HRP:Heading,Roll,Pitch.........................................................419
C.1.2 RBD:Rover-BaseDirection ......................................................420
C.1.3 RBP:Rover-BasePosition........................................................420
C.1.4 RBV:Rover-BaseVelocity ........................................................421
C.1.5 SNC:NTRIPClientStatus.........................................................421
C.1.6 TFM:UsedRTCMCoordinateTransformationMessages....................421
D ListofCMRandRTCMMessages 423
D.1 CMRMessages.............................................................................423
D.2 RTCMv2.xMessages.....................................................................423
D.3 RTCMv3.xMessages.....................................................................423
IndexofCommands.............................................................................426
IndexofSBFBlocks..............................................................................436
6

SCOPE
Scope
Thisdocumentcontainsreferenceinformationaboutthereceiverfirmware.
Chapter 1 provides a set of step-by-step "how-to’s" to help you find your way around the
receiver’scommandsandlogs.
Chapter2providessomebackgroundonthemainalgorithmsrunninginthereceiverandon
thewaytoconfigurethem.
Chapter3containsthecompletedescriptionoftheusercommandinterface.
Chapter4containsthecompletedescriptionoftheSBFformat.
Typographical Conventions
abc User command name. Clicking a command name redirects to the full command
description.
abc Commandargumentname.
abc Commandreplies.
SBFblocknameorSBFfieldname. ClickinganSBFblocknameredirectstothefull
SBFblockdescription.
7

LISTOFACRONYMS
List of Acronyms
Abbreviation Description
AGC AutomaticGainControl
ARP AntennaReferencePoint
ASCII AmericanStandardCodeforInformationInterchange
ASN.1 AbstractSyntaxNotationOne
BeiDou BeiDouNavigationSystem
BGD BroadcastGroupDelay
CA CoarseAcquisition
CGGTTS CommonGPSGLONASSTimeTransferStandard
CMR CompactMeasurementRecord
COG CourseOverGround
CPU CentralProcessingUnit
CRC CyclicRedundancyCheck
DGNSS DifferentialGNSS
DHCP DynamicHostConfigurationProtocol
DLL DynamicallyLinkedLibrary
DNS DomainNameServer
DOP DilutionOfPrecision
DVS DataValidityStatus
ECEF Earth-CenteredEarth-Fixed
EGNOS EuropeanGeostationaryNavigationOverlaySystem
ENU East-North-Up
FTP FileTransferProtocol
GEO GeostationaryEarthOrbiter
8

LISTOFACRONYMS
GLONASS GlobalOrbitingNavigationSatelliteSystem
GNSS GlobalNavigationSatelliteSystem
GPS GlobalPositioningSystem
GST GalileoSystemTime
GUI GraphicalUserInterface
HDOP HorizontalDOP
HMI HazardouslyMisleadingInformation
HPCA HMIProbabilityComputationAlgorithm
HPL HorizontalProtectionLevel
HS HealthStatus
ICD InterfaceControlDocument
IEEE InstituteofElectricalandElectronicsEngineers
IERS InternationalEarthRotationService
IF IntermediateFrequency
IGP IonosphericGridPoint
IGS InternationalGPSService
IMU InertialMeasurementUnit
INS InertialNavigationSystem
IODC IssueofData-Clock
IODE IssueOfDataEphemeris
IP InternetProtocol
IRNSS IndianRegionalNavigationalSatelliteSystem
ITRF InternationalTerrestrialReferenceFrame
ITRS InternationalTerrestrialReferenceSystem
LBand L-BandReceiver
L1 L1carrier
L2 L2carrier
L2C L2Ccode
LED LightEmittingDiode
LSB LeastSignificantBit
MIB ManagementInformationBase
MSB MostSignificantBits
MT MessageType
9

LISTOFACRONYMS
NATO NorthAtlanticTreatyOrganisation
NAV Navigation
NavIC NavigationwithIndianConstellation
NAVSTAR NavigationSatelliteTimingAndRanging
NMEA NationalMarineElectronicsAssociation
OSNMA OpenServiceNavigationMessageAuthentication
P P(Y)code
P1 P1code
P2 P2code
PC PhaseCenter
PDOP PositionDOP
PLL PhaseLockedLoop
PPP PrecisePointPositioning
PPS PulsePerSecond
PRC PseudorangeCorrection
PRN PseudoRandomNoise
PVT Position,VelocityandTime
QZSS Quasi-ZenithSatelliteSystem
RAIM ReceiverAutonomousIntegrityMonitoring
RINEX ReceiverIndependentExchangeFormat
RTCA RadioTechnicalCommissionforAeronautics
RTCM RadioTechnicalCommissionforMaritimeServices
RTK Real-TimeKinematic
SBAS Space-BasedAugmentationSystem
SBF SeptentrioBinaryFormat
SIS SignalInSpace
SISA SignalinSpaceAccuracy
SNMP SimpleNetworkManagementProtocol
SV SpaceVehicle
SVID SpaceVehicleID
TDOP TimeDOP
TOW TimeOfWeek
UDRE UserDifferentialRangeError
10

LISTOFACRONYMS
UERE UserEquivalentRangeError
UHF UltraHighFrequency
URA UserRangeAccuracy
USB UniversalSerialBus
UTC CoordinatedUniversalTime
VDOP VerticalDOP
VPL VerticalProtectionLevel
VRS VirtualReferenceStation
WAAS WideAreaAugmentationSystem
WGS84 WorldGeodeticSystem1984
WN WeekNumber
WNc Weeknumber
XERL ExternalReliabilityLevels
XOR ExclusiveOR
11

1HowTo...
Chapter 1
How To...
Thischaptercontainsstep-by-stepinstructionstohelpyouwithtypicaltasks. Itwillhelpyou
tofamiliarizeyourselfwiththereceivercommandswithoutgoingintotoomuchdetail.
Foracomprehensivedescriptionofthecommandset,refertochapter3. Youcanalsoclick
onanycommandorSBFblocknameinthismanualtoberedirectedtothefulldescriptionof
thatcommandorSBFblock.
Youcanenterusercommandsinmanydifferentways:
• Commands can be accessed graphically through menus in RxControl and in the web
interface(seesection1.1.4).
• UsingtheDataLinkprogramprovidedintheRxToolssuite(oranysuitableterminalem-
ulationprogram),youcanentercommandsmanuallythroughoneofthereceiverinput
ports(seesection1.1).Inthischapter,usercommandsarereferredtobytheirfullname
for readability. When typing the command, you can always use the short mnemonic
equivalenttosavetypingeffort.Forinstance,insteadoftypingsetCOMSettings,you
cantypescs.
• YoucantypecommandsormnemonicsintheconsolewindowofRxControl(menuTools
>ExpertConsole)orofthewebinterface(menuAdmin>ExpertConsole).
Dependingonthecapabilitiesofyourparticularreceiver(seesection1.25),someoftheuser
commands,SBFblocksorcommunicationinterfacesdescribedinthisdocumentmaynotbe
supported.
12

1HowTo...
| 1.1   | Connect | to the | Receiver |
| ----- | ------- | ------ | -------- |
| 1.1.1 | Via COM | Ports  |          |
AsimplewaytocommunicatewiththereceiveristoconnectoneofitsCOM-portstoaCOM-
port of your host computer. You can use the provided COM cable for this purpose. The
defaultCOM-portsettingsare:
Parameter Value
|     |     | baud | rate 115200 |
| --- | --- | ---- | ----------- |
|     |     | data | bits 8      |
parity no
|     |     | stop | bits 1      |
| --- | --- | ---- | ----------- |
|     |     | flow | controlnone |
ThebaudratecanbemodifiedatanytimebyusingthesetCOMSettingscommand.
RxControl and Data Link can communicate with the receiver over a COM-port connection:
selectSerialConnectionoptionwhenopeningtheconnectiontothereceiver.
| 1.1.2 | Via USB |     |     |
| ----- | ------- | --- | --- |
TheWindowsUSBdriverprovidedwithyourreceiveremulatestwovirtualserialports,which
can be used as standard COM ports to access the receiver. The Windows USB diver can be
installedthroughtheRxToolssoftwaresuite. OnLinux,thestandardLinuxCDC-ACMdriver
issuitable. Mostterminalemulationprogramswillmakenodistinctionbetweenvirtualand
nativeCOMports. Notethattheportsettings(baudrate,etc)forvirtualserialportsarenot
relevant,andcanbeleftintheirdefaultconfigurationintheterminalemulationprogram.
When connecting the USB cable to a Windows PC, a new drive appears in the file manager.
This drive contains an installer for the USB driver. Running this installer is not needed if
youhavealreadyinstalledtheRxToolssuite. Aseconddriveiscreatedwhenthereceiveris
configuredasaUSBmass-storagedevice,asexplainedinsection1.15.
| 1.1.3 | Via a TCP/IP | Port |     |
| ----- | ------------ | ---- | --- |
TCP/IP connections allow remote control of the receiver and are potentially much faster
than serial connections. Up to eight independent TCP/IP connections can be opened
in parallel through port 28784 (the port number can be changed with the command
setIPPortSettings).
RxControlandDataLinkcancommunicatewithremotereceiversoveraTCP/IPconnection:
selectTCP/IPConnectionoptionwhenopeningtheconnectiontothereceiver.
TCP/IPconnectionscanbemadeoverthefollowinginterfaces.
13

1HowTo...
1.1.3.1 Ethernet
OvertheEthernetinterface,thereceivercanbeconfiguredfordynamicorfixedIPaddressal-
location. Thedefaultisdynamicaddressallocation,usingtheDHCPprotocol. Thehostname
ismosaic-x5-xxxxxxx,wherexxxxxxxconsistsofthelastsevendigitsoftheserialnum-
berofthereceiver.
DynamicIPaddressallocationrequirestheavailabilityofaDHCPserverinyourlocalnetwork.
In the absence of a DHCP server, or when a fixed IP address is desirable, it is possible to
disable the DHCP client and use a fixed address. This is done using the setIPSettings
command.
1.1.3.2 Ethernet-over-USB
When an USB cable is connected, the receiver supports Ethernet-over-USB. The IP address
allocated to the Ethernet-over-USB interface is 192.168.3.1. That address cannot be
changed, so that this featureis only to be usedwhen a single receiver isconnected to your
computer.
Bydefault,thereceiverisnotallowedtoaccesstheInternetoverUSB.Thiscanbechanged
with the setUSBInternetAccess command. Note that this requires allowing Internet
sharingonyourcomputer. Theproceduretodosodependsonyouroperatingsystem. For
example, on Windows, it involves enabling "Allow other network users to connect through this
computer’s Internet connection." in the properties of the adapter providing Internet access.
When Internet sharing is enabled, the receiver gets its IP address from a DHCP server on
your computer. Depending on your computer’s routing table, it may be that it is not reach-
ableanymoreat192.168.3.1.
1.1.3.3 Point-to-Point Link
Thereceiverincorporatesapoint-to-pointprotocolserver,bywhichitcanacceptTCP/IPcon-
nectionsoveraseriallink.
Configuring the point-to-point server is done with the setPointToPoint command. For
example, to set up a point-to-point communication over COM1, with the server (i.e. the re-
ceiver) having address 192.168.60.1 and the client having address 192.168.60.2, and using
CHAPauthenticationwithpassword“mypwd”,usethiscommand:
setPointToPoint, P2PP1, Server, COM1, 192.168.60.2, 192.168.60.1,
CHAP, mypwd <CR>
If the client is a Linux computer, make sure the password is set in the
/etc/ppp/chap-secrets file. For example, the contents of that file could be as
follows:
Assuming that the serial cable is connected to the first serial port of your PC, and that the
receiver’sCOM1portisleftinitsdefaultconfiguration(115200baudandnohardwareflow
control),theclientPPPdaemoncanbestartedwiththefollowingLinuxcommand:
14

1HowTo...
pppd /dev/ttyS0 115200 nocrtscts local
Afterafewseconds,thePPPlinkisestablishedanditispossibletoaccessthereceiveratIP
address192.168.60.1.
1.1.4 Via a Web Browser
Thereceivercanbecontrolledandconfiguredusingawebbrowser. Thehostnameorfixed
IPaddressisdefinedasexplainedinsection1.1.3.
Forexample,ifyourreceiver’shostnameismosaic-x5-1234567,simplyusethefollowing
URLinyourpreferredwebbrowser:
http://mosaic-x5-1234567
or,forasecureconnection:
https://mosaic-x5-1234567
The https certificate (.pem file) can be uploaded through the Communication > Web
Server/TLSmenuofthewebinterface.
Most user commands described in section 3.2 can be accessed graphically from the web
interface. You can also go to Admin > Expert Control > Expert Console to manually type ASCII
commandsandviewreplies.
Bydefault,thewebinterfaceprovidesunrestrictedreadandwriteaccesstothereceiver.This
canbechanged,asfurtherexplainedinsection1.23ofthisdocument.
Note that a lightweight (text only) version of the web interface is available by appending
/litetotheURL,forexample:
http://mosaic-x5-1234567/lite
1.1.5 Connection Descriptors
Receiver connections are identified by their connection descriptor (CD). The different con-
nectiondescriptorsareshowninthetablebelow. Thethreerightmostcolumnsindicatethe
direction (input or output or both), and whether the connection can accept user command
input.
15

1HowTo...
| CD Description      |     |     | In Out | Cmd |
| ------------------- | --- | --- | ------ | --- |
| oneoftheserialports |     |     | •      | • • |
COMx
| USBx oneoftheUSB-deviceserialports |                |     | •   | • • |
| ---------------------------------- | -------------- | --- | --- | --- |
| DSK1 theinternaldisk.              | Seesection1.13 |     |     | •   |
| IP1x oneoftheTCP/IPconnections     |                |     | •   | • • |
NTRx one of the NTRIP connections. Input in NTRIP client mode • •
(section1.9),outputinNTRIPservermode(section1.8)
| IPSx oneoftheIPserverconnections.  |     | Seesection1.11 | •   | • • |
| ---------------------------------- | --- | -------------- | --- | --- |
| IPRx oneoftheIPreceiveconnections. |     | Seesection1.12 | •   | • • |
16

1HowTo...
| 1.2 | Understand | the Output |     | of the | Receiver |
| --- | ---------- | ---------- | --- | ------ | -------- |
Thereceiveroutputsproprietaryandstandardizedmessages. Eachproprietarymessagebe-
ginswithatwo-characteridentifier,whichidentifiesthemessagetype.
| Proprietarymessages |     |     |     |     | First two |
| ------------------- | --- | --- | --- | --- | --------- |
characters
| ASCIIcommandrepliesandcommanderrornotification |     |     |     |     | $R  |
| ---------------------------------------------- | --- | --- | --- | --- | --- |
ASCII transmissions (e.g. periodic output of the status screen), termi-$T
natedbyaprompt. Twosub-typesaredefined:
|                                                  | • $TD:ASCIIdisplaygeneratedbythereceiver; |                           |        |       |     |
| ------------------------------------------------ | ----------------------------------------- | ------------------------- | ------ | ----- | --- |
|                                                  | • $TE:eventnotification(e.g.              | receiverisshuttingdown).  |        |       |     |
| Formattedinformationblocks(e.g.                  |                                           | formalcommanddescription) |        |       | $-  |
| SNMP’binarycommandreplies(Septentrioproprietary) |                                           |                           |        |       | $&  |
| Proprietarybinarydata(SBF)                       |                                           |                           |        |       | $@  |
| 1.2.1                                            | Proprietary                               | Binary                    | Output | (SBF) |     |
The binary messages conform to the SBF definition. The data are arranged in SBF blocks
identifiedbyblockIDs.AlltheblocksbeginwiththeSBFidentifier$@.Pleaserefertosection4
foradescriptionoftheSBFformat.
The benefit of SBF is completeness. This format should be your first choice if you wish to
receivedetailedinformationfromthereceiver.
ThelistofsupportedSBFmessagescanbefoundinappendixB
SBFConverter,providedintheRxToolspackageisanintuitiveGUIwhichallowsSBFconver-
| sionintoe.g. | RINEX,KML,GPXorASCII. |     |     |     |     |
| ------------ | --------------------- | --- | --- | --- | --- |
| 1.2.2        | NMEA                  |     |     |     |     |
The receiver can generate a set of approved NMEA sentences, which conform to the NMEA
Standard(version3.01(1)andversion4.10(2)aresupported). ThebenefitoftheNMEAformat
isthatitisstandardized. ManyelectronicdevicesandsoftwarepackagessupportNMEA.The
drawbackofNMEAisarelativelylowlevelofdetail.
NMEAoutputisconfiguredwiththesetNMEAOutputcommand,andtheNMEAversion(3.01
or4.10)isselectedwiththesetNMEAVersioncommand.
ThelistofsupportedNMEAsentencescanbefoundinappendixC.
(1) NMEA0183, StandardforInterfacingMarineElectronicDevices, Version3.01, NationalMarineElectronics
Association,2002
(2)
NMEA0183, StandardforInterfacingMarineElectronicDevices, Version4.10, NationalMarineElectronics
Association,2012
17

1HowTo...
1.2.3 RTCM and CMR
The receiver can operate as DGNSS and/or RTK base station and output the corresponding
RTCM or CMR messages. The instructions to set the receiver in base station mode can be
foundinsection1.5.
ThelistofsupportedRTCMandCMRmessagescanbefoundinappendixD.
18

1HowTo...
1.3 Define an SBF Output Stream
Asanexample,thissectionexplainshowtousethecommandlineinterfacetoconfigurethe
receivertooutputtheMeasEpochSBFblockat10Hz,thePVTCartesianSBFblockat1Hz,
and the GPSNav block at its On-Change rate (see section 4.1.8 for more details on the SBF
outputrate). Inthisexample,wewillassumethattheseblocksmustbeoutputthroughthe
USB2connection.
1. First make sure that the USB2 connection is configured for SBF output (this is the
default). Incasethisisnotso,youshouldinvoke:
setDataInOut,USB2,,+SBF <CR>
2. SchedulingSBFblocksforoutputisdonebydefiningso-called"SBFstreams". Atleast
10 SBF streams can be defined by the user. A stream consists of a set of SBF blocks
that need to be output at a given rate through a given connection. By default, all
streams are empty, and no SBF blocks are output. For our example, we will need to
usetwostreams. DefiningtheseSBFstreamsinvolvesthesetSBFOutputcommand:
setSBFOutput,Stream1,USB2,MeasEpoch+GPSNav,msec100 <CR>
setSBFOutput,Stream2,USB2,PVTCartesian,sec1 <CR>
NotethattheratespecifiedwiththesetSBFOutputcommand(msec100orsec1above)
onlyappliestotheblocksthatsupportaflexibleoutputrate(seeappendixB).TheGPSNav
block does not support flexible rate: it is always output at its “On-Change” rate regardless
of the stream rate. For this reason, in the above example, we could equally have enabled
GPSNavinStream2.
3. To stop outputting SBF on a given connection, you can either redefine or empty the
correspondingstreams:
setSBFOutput,Stream1,USB2,none <CR>
setSBFOutput,Stream2,USB2,none <CR>
AsecondpossibilityistodisableallSBFmessagesonthatconnection:
setDataInOut,USB2,,-SBF <CR>
NotethattheexeSBFOncecommandcanbeusedtooutputasetofblocksonce,insteadof
atregularinterval.Thisistypicallyusedtooutputallcurrentlyavailablesatelliteephemerides
atonce. Forexample,thefollowingcommandinstructsthereceivertooutputallknownGPS,
GLONASS,GalileoandBeiDouephemeridesoverUSB2:
exeSBFOnce, USB2, GPS+GLO+GAL+BDS <CR>
This is a one-time action: the requested blocks are inserted in the stream, and then the
normal flow of blocks as defined with setSBFOutput resumes. When logging the SBF
stream for post-processing, it is a good practice to request all satellite ephemerides with
the exeSBFOnce command when starting a new log file. Make sure however not to re-
quest measurement or PVT blocks with exeSBFOnce when these blocks are also enabled
withsetSBFOutputasitcouldcausethesameepochtobeduplicatedinthelogfile. Some
post-processingtoolsmaynotworkproperlywhenthesameepochisrepeatedtwice.
19

1HowTo...
1.4 Save the Configuration in Non-Volatile
Memory
Thereceiverconfigurationincludesalltheuser-selectableparameters,suchastheelevation
mask,thePVTmode,theCOMportsettings,...
By default, the receiver starts up in its factory default configuration. The factory defaults
foreachofthereceiverparametersareunderlinedforeachargumentofeachcommandin
section3.2
ThecurrentreceiverconfigurationcanbecheckedwiththelstConfigFilecommand:
lstConfigFile, Current <CR>
Atanytime,itispossibletosavethecurrentconfigurationintonon-volatilememory,inorder
toforcethereceivertoalwaysstartupinthatconfiguration.Todoso,thefollowingcommand
shouldbeentered:
exeCopyConfigFile,Current,Boot <CR>
To revert to the default setting where the receiver starts in the default configuration, you
shoulduse:
exeCopyConfigFile,RxDefault,Boot <CR>
20

1HowTo...
| 1.5 | Configure |      | the Receiver |     | in DGNSS/RTK- |
| --- | --------- | ---- | ------------ | --- | ------------- |
|     | Base      | Mode |              |     |               |
ThereceivercangenerateandoutputDGNSSand/orRTKcorrectionsintheRTCMandCMR
formats. ThelistofsupportedRTCMandCMRmessagescanbefoundinappendixD.
| 1.5.1 | Static | Base | Station | Mode |     |
| ----- | ------ | ---- | ------- | ---- | --- |
Toconfigurethereceiverinstaticbasestationmode,thefollowinghastobedone:
1. For accurate and repetitive absolute positioning, you must provide the accurate
coordinatesoftheantennareferencepoint(ARP).TheARPusuallycorrespondstothe
centerofthebottomoftheantenna(seealsosection2.5). Forexample,assumingthe
WGS84positionoftheARPis50.5oN,4oEanditsaltitudeabovetheWGS84ellipsoidis
100m,use:
| setStaticPosGeodetic,Geodetic1,50.5,4,100 |     |     |     |      | <CR> |
| ----------------------------------------- | --- | --- | --- | ---- | ---- |
| setPVTMode,Static,,Geodetic1              |     |     |     | <CR> |      |
If you are only interested in accurate determination of the base-rover baseline, with
the absolute position of the rover being of lesser importance, accurate positioning of
the base station is not required, and you may simply let the receiver determine its
fixedpositionautonomously("auto-base"mode),bytyping:
| setPVTMode,Static,,auto |     |     | <CR> |     |     |
| ----------------------- | --- | --- | ---- | --- | --- |
2. For RTCM 3.x, the antenna information in message types 1007, 1008 and 1033 can
be specified using the setAntennaOffset command, with the serial number as
sixth argument, and the antenna type (called "antenna descriptor" in RTCM) as fifth
| argument(seealsosection2.5). |     |     | Forinstance: |     |     |
| ---------------------------- | --- | --- | ------------ | --- | --- |
setAntennaOffset,Main,,,,"AT2775-54SW","5684" <CR>
| 3. Use | the commands | setRTCMv2Interval, |     | setRTCMv2IntervalObs, |     |
| ------ | ------------ | ------------------ | --- | --------------------- | --- |
setRTCM-
v3Interval or setCMRv2Interval to specify the message interval (default is one
second for most messages). For instance, to change the interval at which RTCM 3.x
messagetype1033isgeneratedto10seconds,type:
| setRTCMv3Interval,RTCM1033,10 |     |     |     | <CR> |     |
| ----------------------------- | --- | --- | --- | ---- | --- |
4. Use the commands setRTCMv2Formatting, setRTCMv3Formatting or set-
CMRv2Formattingtospecify thebase stationID.If youare settingup multiplebase
stations,makesuretoselectauniqueIDforeachofthem. Forinstance:
| setRTCMv3Formatting,496 |     |     | <CR> |     |     |
| ----------------------- | --- | --- | ---- | --- | --- |
5. Bydefault,thereceiverisconfiguredtooutputallRTCMandCMRmessagesnecessary
forDGNSSandRTKoperation.Ifnecessary,thesetofoutputmessagescanbespecified
with the commands setRTCMv2Output, setRTCMv3Output or setCMRv2Output.
Forinstance,tooutputRTCM3.xmessages1006,1033and1074onCOM2,use:
setRTCMv3Output,COM2,RTCM1006+RTCM1033+RTCM1074 <CR>
If you are using the RTCM3.x MSM messages (see appendix D), you can use the
setRTCMv3Formatting command to configure the signal types that need to be
21

1HowTo...
encodedinMSM.
6. TheRTCMstreamcanbeoutputthroughanyoutputconnectionlistedinsection1.1.5.
Forinstance,toenableRTCM3.xoutputthroughCOM2,use:
setDataInOut,COM2,,RTCMv3 <CR>
7. When sending differential corrections over a serial port, do not forget to specify the
baud rate. For instance if the differential correction stream needs to be output on
COM2at9600baud,use:
setCOMSettings,COM2,baud9600 <CR>
TostoptransmittingRTCMmessages,enterthefollowingcommand:
setDataInOut,COM2,,none <CR>
Note that, even in static mode, the receiver computes a PVT solution to estimate the clock
bias.
1.5.2 RTK Moving Base Station Mode
Rover(cid:13)
Receiver(cid:13)
RTCM(cid:13)
Moving-(cid:13)
Base(cid:13)
Receiver(cid:13)
RTCM(cid:13)
Static-(cid:13)
Base(cid:13)
Receiver(cid:13)
Figure1-2: ExampleofaRTKmoving-baseconfigurationwherethemovingbase
receivesRTCMcorrectionsfromastaticbaseandtransmitsRTCMcorrectionstothe
rover.
ToconfigurethereceiverinRTKmovingbase,followthestepsbelow:
1. The PVT engine must be set in one of the rover modes (standalone, DGNSS, SBAS,
RTK).ThetypeofthePVTmodeatthemovingbasestationwilldeterminetheabsolute
position accuracy of the RTK rover receiver. On the other hand, the accuracy of the
relativepositionoftheroverwithrespecttothemovingbaseisnotinfluencedbythe
22

1HowTo...
PVTmodeatthemovingbasestation.
Forinstance,toletthemovingbasestationcomputeasimplestandalonePVT,usethe
following:
setPVTMode,Rover,StandAlone <CR>
Ifaccurateabsoluteandrelativepositioningoftheroverisrequired, themovingbase
canoperateinRTK-roverpositioningmodeandreceiveRTCMorCMRcorrectionsfrom
a static base station, as illustrated in Figure 1-2. Refer to section 1.6 to configure the
moving-basereceiverinRTK-rovermode.
2. Fromnowon,followthesameprocedureasforastaticbasestation,startingatstep2
ofsection1.5.1andtakingintoaccountthefollowingrecommendations:
• RTCMv2.xandCMRarenotrecommendedformoving-baseapplications,always
useRTCMv3.xinthelinkbetweenthemovingbaseandtherover.
• Todecreasetheeffectofextrapolationerrors,useashortRTCMorCMRmessage
interval(seethecommandssetRTCMv3IntervalandsetCMRv2Interval).In
mostcases,itissafetosettheintervaltoitsminimumvalueof0.1seconds. Ifthe
RTCMorCMRmessagesaresentthroughaCOMconnection,makesurethatthe
baudrateissufficienttosupportthehighrate. Avalueof115200baudistypical.
• Inmovingbase,itisrecommendedtosendthebasepositionandobservablesat
thesamerate.
Seealsosection2.4.3.3formoredetailsonmoving-baseoperation.
23

1HowTo...
1.6 Configure the Receiver in DGNSS/RTK-
Rover Mode
The receiver computes a DGNSS and/or an RTK solution when it receives the relevant dif-
ferential correction messages on one of its connections. The list of supported differential
correctionmessagescanbefoundinappendixD.
ToconfigurethereceiverinDGNSS/RTK-rovermode,thefollowinghastobedone:
1. Make sure that at least one of the receiver connections is receiving differential cor-
rections. Any input connection listed in section 1.1.5 is suitable. When using a serial
connection, make sure to configure the baud rate to match the baud rate of the
incomingRTCMstream. ForinstanceiftheincomingRTCMstreamisreceivedthrough
COM2atabaudrateof9600baud,use:
setCOMSettings,COM2,baud9600 <CR>
2. Bydefault,thereceiverassumesthatthebasestationisstatic. Ifitismoving,enterthe
followingcommand:
setDiffCorrUsage,,,,,on <CR>
In DGNSS-rover mode, the base station must be static. Moving base stations are only
supportedinRTK-rovermode.
3. The receiver automatically detects the format of the differential corrections (RTCM or
CMR) and switches between standalone, DGNSS or RTK modes according to the type
of corrections it receives, provided these modes are enabled with the setPVTMode
command(allmodesareenabledbydefault).
Refertosections2.4.2and2.4.3forfurtherdetailsontheDGNSSandRTKpositioningmode.
24

1HowTo...
| 1.7 Determine |     | a GNSS-Based | Attitude |     | from | a   |
| ------------- | --- | ------------ | -------- | --- | ---- | --- |
Moving Base
The heading and pitch of a vehicle can be derived from the orientation of the baseline be-
tweenabaseandaroverantennawhenbothantennasareattachedtothevehicle. Thebase
antenna is connected to a first receiver configured as RTK moving base station. The rover
antennaisconnectedtoasecondreceiverconfiguredasRTKroverandacceptingtheRTCM
| streamfromthefirstreceiver. |     | ThisisillustratedinFigure1-3. |     |     |     |     |
| --------------------------- | --- | ----------------------------- | --- | --- | --- | --- |
a)(cid:13) b)(cid:13)
Moving-base(cid:13)
Receiver(cid:13)
Moving-base(cid:13)
|     | Antenna(cid:13) |     | Rover(cid:13) |     |     |     |
| --- | --------------- | --- | ------------- | --- | --- | --- |
RTCM(cid:13) Moving-base(cid:13)
|     |           |                  | Receiver(cid:13) | Receiver(cid:13)    |     |     |
| --- | --------- | ---------------- | ---------------- | ------------------- | --- | --- |
|     |           | RTCM(cid:13)     | Rover(cid:13)    | Moving-base(cid:13) |     |     |
|     |           |                  | Antenna(cid:13)  | Antenna(cid:13)     |     |     |
|     |           | Rover(cid:13)    | X(cid:13)        |                     |     |     |
|     | X(cid:13) | Receiver(cid:13) |                  |                     |     |     |
Rover(cid:13)
|     | Z(cid:13) Y(cid:13) Antenna(cid:13) |                        | Z(cid:13) Y(cid:13) |                |     |     |
| --- | ----------------------------------- | ---------------------- | ------------------- | -------------- | --- | --- |
|     | Moving-base                         | attitude determination | setup. a) default   | configuration. |     |     |
Figure 1-3:
b)exampleofnon-defaultconfiguration.
Toenablemoving-baseattitudedetermination,followthefollowingprocedure:
1. Attachtwoantennastoyourvehicle. Thedefaultantennaconfigurationisasdepicted
in Figure 1-3 a). It consists in placing the antennas aligned with the longitudinal axis
ofthevehicle. Ifsuchconfigurationisnotpossible,youwillhavetoprovideadditional
informationtothereceiver,asexplainedbelow. Forbestaccuracy,trytomaximizethe
distancebetweentheantennas,andavoidsignificantheightdifferencebetweenthem.
2. Connect one of the antennas (preferably the one at the front of the vehicle) to the
receiver that will serve as moving base. Connect the other to the receiver that will
serve as rover. That latter receiver is the one where the heading and pitch will be
computed.
3. Configure the moving-base receiver to send RTCM 3.x corrections to the rover. The
proceduretodosoisexplainedinsection1.5.2.
4. ConfiguretheroverreceivertoaccepttheRTCMcorrectionsfromthemovingbase,by
followingthestepsinsection1.6.
5. By default, the attitude angles are computed assuming that the two antennas are
aligned with the longitudinal axis of the vehicle, and that the moving-base antenna is
25

1HowTo...
in front of the rover antenna (see Figure 1-3 a)). If you cannot place the antennas in
suchconfiguration,thereportedattitudeangleswillbebiased. Therearetwowaysto
removethesebiases:
(a) The biases can be removed by telling the receiver where the moving-base an-
tenna is located in the vehicle reference frame (see appendix A). This is done by
specifying the coordinates of the baseline between the rover antenna reference
point (ARP) and the moving-base ARP in the X, Y and Z directions. For example,
in the configuration b) of Figure 1-3, assuming that the distance between the
antennaARPsis1meter,youwouldissue(ontheroverreceiver):
setAntennaLocation,Base,manual,0,1,0 <CR>
(b) Another way to remove the biases is to provide them to the receiver. For exam-
ple, if the heading and pitch angles reported by the receiver have an offset of
respectively10and12degreeswithrespecttotheirexpectedvalue,youcanhave
thereceivercompensateforthatoffsetbyusingthefollowingcommand:
setAttitudeOffset,10,12 <CR>
6. Specify that the attitude has to be computed in moving-base mode by issuing the
followingcommandintheroverreceiver:
setGNSSAttitude, MovingBase <CR>
TheattitudeanglesareavailablefromtheroverreceiverintheAttEulerSBFblockorinthe
HDTandHRPNMEAsentences.
26

1HowTo...
1.8 Configure the Receiver in NTRIP Server
Mode
Intheexamplebelow,weshowhowtoconfigurethereceivertosendRTCM3.xcorrections
toanNTRIPcasterusingthefollowingparameters:
• NTRIPcasterhostname: ntrip.example.com
• NTRIPcasterport: 2101
• Username/passwordforbasicauthentication: USER/PASSWD
• MountPoint: LEUV1
• TLS:enabledandthecasteristrustedbyapubliccertificationauthority
1. ConfigureoneoftheNTRIPconnections(seesection1.1.5)inservermodeforsending
data to the NTRIP caster. Here, we assume that the first NTRIP connection (NTR1) is
freeandcanbeusedforthatpurpose:
setNTRIPSettings,NTR1,Server,ntrip.example.com,2101,USER,PASSWD,LEUV1
<CR>
2. ToenableTLSforNTR1,use:
setNtripTlsSettings,NTR1,on,"" <CR>
3. By default, for RTCM 3.x, the receiver is configured to send message types 1004,
1006, 1012 ans 1033 at an interval of one second. This can be changed by using the
setRTCMv3Output and setRTCMv3Interval commands. For instance, to change
theintervalofRTCM1033to10seconds,use:
setRTCMv3Interval,RTCM1033,10 <CR>
4. EnabletheoutputofRTCM3.xcorrectionsontheNTR1connection:
setDataInOut,NTR1,,RTCMv3 <CR>
5. ClosingtheNTRIPconnectionisdonewiththefollowingcommand:
setNTRIPSettings,NTR1,off <CR>
Seealsosection1.5formoreinformationonconfiguringthereceiverasabasestation.
TheNTRIPservercanalsosenddatatothebuilt-incaster, byspecifying“localhost”ashost-
name. Refertosection1.10fordetails.
27

1HowTo...
1.9 Configure the Receiver in NTRIP Client
Mode
In this section, we show how to configure the receiver to receive and use RTK corrections
from an NTRIP caster. In the example below, the NTRIP caster and Mount Point details are
asfollows:
• NTRIPcasterhostname: ntrip.example.com
• NTRIPcasterport: 2101
• Username/passwordforbasicauthentication: USER/PASSWD
• MountPoint: LEUV1
• TLS:enabledandthecasteristrustedbyapubliccertificationauthority
1. ConfigureoneoftheNTRIPconnections(seesection1.1.5)forcommunicationwiththe
NTRIP caster in client mode. Here, we assume that the first NTRIP connection (NTR1)
isfreeandcanbeusedforthatpurpose:
setNTRIPSettings,NTR1,Client,ntrip.example.com,2101,USER,PASSWD,LEUV1
<CR>
2. ToenableTLSforNTR1,use:
setNtripTlsSettings,NTR1,on,"" <CR>
3. The receiver will automatically receive and decode the RTK corrections from the
NTRIP caster and switch to RTK positioning mode, unless RTK is disabled with the
setPVTModecommand.
4. ClosingtheNTRIPconnectionisdonewiththefollowingcommand:
setNTRIPSettings,NTR1,off <CR>
ThestatusoftheNTRIPclientconnectionisreportedintheNTRIPClientStatusSBFblock.
28

1HowTo...
| 1.10 |     | Use the | Built-In |     | NTRIP |     | Caster |     |
| ---- | --- | ------- | -------- | --- | ----- | --- | ------ | --- |
ThereceivercontainsanNTRIPcaster,whichisabletobroadcastlocaldatastreamsoriginat-
ing from the receiver itself, or streams from any remote NTRIP server. The hostname or IP
addressofthebuilt-incasterisasdefinedinsection1.1.3.
| 1.10.1 |     | Broadcasting |     |     | Local | Streams |     |     |
| ------ | --- | ------------ | --- | --- | ----- | ------- | --- | --- |
Thissectionexplainshowtousethebuilt-inNTRIPcastertobroadcastalocalstreamgener-
atedbythereceiver’sownNTRIPserver.
1. Define the mount point you want to use for streaming the data. For example, the
following command enables the first mount point, gives it the name “MyMP”, and
specifythatthismountpointonlyacceptslocalstreams:
|     | setNtripCasterMountPoints, |     |     |     | MP1, | on, | MyMP, | No <CR> |
| --- | -------------------------- | --- | --- | --- | ---- | --- | ----- | ------- |
2. Define the data format. For example, if the mount point defined above is meant to
streamRTCMv3.xcorrections,usethefollowingcommand:
|     | setNtripCasterMPFormat, |     |     |     | MP1, | RTCMv3 | <CR> |     |
| --- | ----------------------- | --- | --- | --- | ---- | ------ | ---- | --- |
3. DefinetheNTRIPclientaccounts. Forexample,thecommandbelowenablesanNTRIP
client connecting as user “u1” and with password “p1” to receive data from the first
mountpoint:
|     | setNtripCasterUsers, |     |     | User1, | u1, | p1, | MP1 <CR> |     |
| --- | -------------------- | --- | --- | ------ | --- | --- | -------- | --- |
4. ConfigurethelocalNTRIPservertosenddatatothemountpoint,asexplainedinsec-
tion1.8. TohavethelocalNTRIPserversenddatatothebuilt-incaster,thehostname
has to be set to “localhost”. For example, to send data to the mount point “MyMP” of
thecaster,use:
|     | setNTRIPSettings,NTR1,Server,localhost,,,,MyMP |     |     |     |     |     |     | <CR> |
| --- | ---------------------------------------------- | --- | --- | --- | --- | --- | --- | ---- |
5. Enablethebuilt-inNTRIPcaster:
|        | setNtripCasterSettings, |              |     |     | on <CR> |     |         |     |
| ------ | ----------------------- | ------------ | --- | --- | ------- | --- | ------- | --- |
| 1.10.2 |                         | Broadcasting |     |     | Remote  |     | Streams |     |
ToconfigurethecastertobroadcastastreamoriginatingfromaremoteNTRIPserver,follow
thefollowingsteps.
1. Definethemountpoint. Forexample,thefollowingcommandenablesthefirstmount
point, gives it the name “MyMP”, and specifies the credentials that the remote NTRIP
server will need to use in order to feed data to this mount point (“FeedUser” and
“FeedPwd”):
|     | setNtripCasterMountPoints, |      |     |     | MP1, | on, | MyMP, | Yes, FeedUser, |
| --- | -------------------------- | ---- | --- | --- | ---- | --- | ----- | -------------- |
|     | FeedPwd                    | <CR> |     |     |      |     |       |                |
2. Define the stream data format. For example, if the mount point defined above is
meanttostreamRTCMv3.xcorrections,usethefollowingcommand:
29

1HowTo...
| setNtripCasterMPFormat, | MP1, | RTCMv3 <CR> |     |
| ----------------------- | ---- | ----------- | --- |
3. Define the NTRIP client accounts. Up to five client accounts can be configured. For
example, the command below enables an NTRIP client connecting as user “u1” and
withpassword“p1”toreceivedatafromthefirstmountpoint:
| setNtripCasterUsers, | User1, u1, | p1, MP1 | <CR> |
| -------------------- | ---------- | ------- | ---- |
4. Enablethebuilt-inNTRIPcaster:
| setNtripCasterSettings, | on <CR> |     |     |
| ----------------------- | ------- | --- | --- |
Fromnowon,theNTRIPcasterisreadytoreceiveadatastreamfromaremoteNTRIPserver
andtodistributeittoNTRIPclients.
30

1HowTo...
1.11 Configure an IP Server Port
In this example, we show how to configure the receiver such that any client connecting to
TCP/IPport28785willreceivetheNMEAGGAmessageata1-secondinterval.
1. Configure one of the IP server connections (see section 1.1.5) to listen to port 28785.
Here,weassumethatthefirstIPserverconnection(IPS1)isfree:
setIPServerSettings,IPS1,28785,TCP <CR>
2. OutputtheGGANMEAmessagetotheIPS1connection,ata1-Hzrate:
setNMEAOutput,Stream1,IPS1,GGA,sec1 <CR>
3. Make sure that NMEA output is enabled on the IPS1 connection. It is enabled by
default,butincaseyourreceiverisnotinitsdefaultconfiguration,youshouldinvoke:
setDataInOut,IPS1,,+NMEA <CR>
A way to check the IP server functionality is to enter the URL
http://mosaic-x5-xxxxxxx:28785 in your preferred web browser (replace
mosaic-x5-xxxxxxx by the hostname of your particular receiver). You should see
theNMEAGGAmessagecomingeverysecond.
NotethatuptoeightclientscanconcurrentlyconnecttothesameIPserverport.
The example above showed how to set up a TCP server. It is also possible to configure the
receiverinUDPservermode. Forexample,tobroadcasttheGGAmessagetoanyUDPclient
listeningtoitsport28785,thecommandinstep1. abovemustbereplacedby:
setIPServerSettings,IPS1,28785,UDP,255.255.255.255 <CR>
Conversely, the receiver can be configured to automatically receive data from an IP server.
Thisisexplainedinsection1.12.
31

1HowTo...
1.12 Configure an IP Receive Port
The receiver can be configured to automatically receive data (typically differential correc-
tions)fromanIPserver. Inthisexample,weshowhowtoconnecttoanIPserverhavingthe
hostnameMyServerandusingport28786.
1. Configure one of the IP receive connections (see section 1.1.5) to listen to port 28786
of MyServer. Here,weassumethatthefirstIPreceiveconnection(IPR1)isfree:
setIPReceiveSettings,IPR1,28786,TCP2Way,MyServer <CR>
2. If the data stream from the IP server contains differential corrections in CMR or
RTCM format, the receiver will automatically decode them and use them in the PVT
processing.
3. Toclosetheconnection,enterthefollowingcommand:
setIPReceiveSettings,IPR1,0 <CR>
The TCP connection initiated by the receiver is bidirectional. Once the connection is estab-
lished,thereceiveracceptsinputdatafromtheserver(asshownabove),butitcanalsosend
datatotheserver,orprocessusercommandsfromtheserver.
TheexampleshowedhowtosetupaTCPconnectionwiththeserver. Thereceivercanalso
listentoincomingUDPmessages.Inthatcase,theconnectionisunidirectionalandtheserver
addressorhostnamemustnotbespecified. Forexample,tolistentoUDPmessagesonport
28786,usethecommand:
setIPReceiveSettings,IPR1,28786,UDP <CR>
32

1HowTo...
1.13 Log SBF or NMEA
This section is only applicable to receivers having the internal logging capability (see sec-
tion1.25).
The connection descriptor (see section 1.1.5) associated to the internal disk is "DSK1". En-
ablingSBForNMEAloggingontheinternaldiskinvolvesthefollowingsteps:
1. By default, the receiver logs SBF blocks into a file named "log.sbf" and NMEA
sentences into a file named “log.nma” . You can specify any other fixed or auto-
incrementing file name, or you can select the IGS/RINEX naming convention, where
thefilenameautomaticallychangeseveryfifteenminutes,hour,sixhoursorday. For
instance,toletthereceivercreatedailyfiles,use:
setFileNaming,DSK1,IGS24H <CR>
If the file name you selected already exists, the receiver will append new data at the
endoftheexistingfile.
2. Use the command setSBFOutput to define which SBF blocks need to be logged (for
NMEA,usesetNMEAOutputinstead),andatwhichinterval(seealsosection1.3). For
instance, to log all SBF blocks necessary to build RINEX files, with the measurements
andpositionsbeingoutputata10-sinterval,use:
setSBFOutput,Stream1,DSK1,rinex,sec10 <CR>
3. Start the logging by enabling SBF and NMEA output to the DSK1 connection (it is
enabledbydefault):
setDataInOut,DSK1,,+SBF+NMEA <CR>
4. Oncetheloggingsessionisfinished,stoptheloggingbyinvoking:
setDataInOut,DSK1,,-SBF-NMEA <CR>
Refertosection1.15tolearnhowtodownloadtheloggedfiles.
33

1HowTo...
1.14 Log RINEX Files
This section is only applicable to receivers having the internal logging capability (see sec-
tion1.25).
ThereceivercanlogRINEXobservationandnavigationfilesonitsinternaldisk. RINEXv2.11
and3.04aresupported.
InternalRINEXloggingistypicallyconfiguredasfollows:
1. The information needed to generate the RINEX file names is taken from the
setMarkerParameters command. For example, to set the station name desig-
nator(thefirstfourcharactersoftheRINEXfilenames)to"LEUV",use:
setMarkerParameters,,,, LEUV <CR>
2. The fields in the RINEX observation header are specified with the
setMarkerParameters, setObserverParameters and setAntennaOffset
commands. For example, if the observer’s name is "MyName" and its agency is
"MyAgency",usethecommand:
setObserverParameters, MyName, MyAgency <CR>
3. Forstaticinstallations,thereferencemarkerpositiontoputinthe“APPROXPOSITION
XYZ” header line can be defined with the RefPos argument of setPVTMode, with
the marker-to-ARP offset being defined with setAntennaOffset. For example,
assuming the WGS84 position of the ARP is 50.5oN, 4oE and its altitude above the
WGS84ellipsoidis100m,andtheARPis1.5metersabovethemarker,use:
setStaticPosGeodetic,Geodetic1,50.5,4,100 <CR>
setPVTMode,,,Geodetic1 <CR>
setAntennaOffset,Main,0,0,1.5 <CR>
4. Use the setRINEXLogging command to specify the file duration (fifteen minutes,
onehour,sixhoursoroneday),theobservationintervalandthetypeofobservablesto
includeintheRINEXfile.Forexample,togeneratedailyRINEXfileswiththeobservation
filecontainingonlyGPSL1CAdataata30-sinterval,use:
setRINEXLogging, DSK1, Hour24, sec30, GPSL1CA <CR>
Inthiscommand,DSK1referstotheinternaldisk.
5. The command setDiskFullAction specifies what to do when the internal disk
becomes full. For example, you could ask the receiver to automatically delete the
oldestfiletofreeupdiskspace. Todoso,use:
setDiskFullAction, DeleteOldest <CR>
Instead of logging RINEX files inside the receiver, you can also convert an SBF file to RINEX
usingthesbf2rinprogramortheSBFConvertergraphicaltool.
34

1HowTo...
1.15 Download Log Files from the Receiver
This section is only applicable to receivers having the internal logging capability (see sec-
tion1.25).
Therearedifferentwaystodownloadordeletefilesfromtheinternaldisk:
1. UsingRxControl. SelectLogging>DownloadInternalFilestodownloadfilestoyourcom-
puter,andLogging>RemoveInternalFiletoremoveafilefromtheinternaldisk.
Figure1-4:DownloadInternalFilesfromRxControl.
2. Using FTP or SFTP. The hostname or fixed IP address is defined as explained in
section 1.1.3. For example, if your receiver’s hostname is mosaic-x5-1234567,
you can type the following URL in your preferred web browser to open a session as
anonymoususer:
ftp://mosaic-x5-1234567
User authentication for SFTP access can be done by entering a password or us-
ingansshpublickey,asdefinedwiththesetUserAccessLevelcommand.
By default, anonymous users can download and delete files. This can be changed as
explainedinsection1.23.
3. Using rsync. If an rsync client is available on your computer, you can use rsync
to download files or directories from the receiver. The hostname or IP address is the
sameasfor(S)FTP,seeabove.
Forexample,todownloadthecontentsofthelog.sbffileoftheinternaldisk(DSK1)
tothecurrentfolderonyourlocalcomputer,youcouldinvokersyncasfollows:
35

1HowTo...
rsync -r anonymous@mosaic-x5-1234567:DSK1/SSN/GRB0051/log.sbf .
when prompted for a password, just press the enter key as no password is required for
anonymousaccesses.
If the same command is issued again at a later stage, rsync will only transfer the
deltas with respect to the files already present on the local machine, significantly
reducingthenumberofbytessentcomparedtoretransmittingtheentirefiles.
User authentication can be done by entering a password, or using an ssh public key,
asdefinedwiththesetUserAccessLevelcommand.
By default, rsync is enabled for anonymous users. This can be changed with the
setDefaultAccessLevelcommand.
4. Usingthewebinterface(selecttheLogging tab).
5. Using a standard file browser and accessing the receiver as a removable drive (USB
mass-storagedevice). ThisrequirestheUSBcabletobeconnectedtoyourcomputer,
and the internal disk to be unmounted by the receiver so that it can be accessed by
your computer’s operating system. This can be done automatically upon connecting
theUSBcable,asconfiguredwiththesetUMSDOnConnectcommand.
36

1HowTo...
1.16 FTP Push Log files
This section is only applicable to receivers having the internal logging capability (see sec-
tion1.25).
It is possible to configure the receiver to automatically send internally-logged files to a re-
moteFTPserver(FTPPush).ThisisdonewiththesetFTPPushSBFandsetFTPPushRINEX
commandsrespectively.
For example, to automatically FTP RINEX files to the directory mydata/rin/YYDDD (with
YY and DDD the year and day-of-year) on the remote server myftp.com, with username
mynameandpasswordmypwd,youwouldenterthefollowingcommand:
setFTPPushRINEX, myftp.com, mydata/rin/%y%j, myname, mypwd <CR>
ToFTPpushSBFfilestothesamelocation,youwoulduse:
setFTPPushSBF, myftp.com, mydata/rin/%y%j, myname, mypwd <CR>
FTPpushwillcreatethefolderontheremoteserverifitdoesnotexistyet.
37

1HowTo...
1.17 Communicate with External Equipment
The receiver can send periodical queries to external equipment (such as a meteo sensor)
connected to one of its serial ports, and log the replies from that sensor. In the following
example, weshowhow toretrieve meteodataevery 10secondsfrom ameteosensor con-
nectedtothereceiver’sCOM2port.
1. Tellthereceiverwhichcommandtousetoquerytheexternalsensor,andtheinterval
at which this command must be sent to the sensor. For instance, for a MET3/MET4-
compatible sensor, the command *0100P9<CR><LF> queries the meteo data.
Assuming you want to get meteo data at a 10-second interval, enter the following
command:
setPeriodicEcho, com2, A:*0100P9%%CR%%LF, sec10 <CR>
2. Enable unformatted ASCII input on COM2 (to receive the replies from the meteo
sensor):
setDataInOut,COM2,ASCIIIn <CR>
Therepliesfromthemeteosensor(containingthetemperature,pressureandhumidity)are
availableintheASCIIInSBFblock.
You can convert an SBF file containing ASCIIIn SBF blocks to RINEX using the sbf2rin
program or the SBFConverter graphical tool. To be able to generate a RINEX file, the
outputofthemeteosensormustbeformattedaccordingtotheNMEAXDRsentence.
38

1HowTo...
1.18 Generate a "Pulse Per Second" Signal
The receiver is able to generate an x-pulse-per-second (xPPS) signal aligned with a selected
GNSSsystemtime,withUTCorwiththeinternalreceivertime.
ThesetPPSParameterscommandisusedtosetthexPPSparameters(rate,polarity,time
system,...). Forinstance,tosynchronizethexPPSpulseswithUTCandhaveonepulseevery
tenseconds,use:
setPPSParameters,sec10,,,UTC <CR>
True(cid:13) PPS(cid:13) PPS(cid:13) as generated(cid:13)
position(cid:13) by receiver(cid:13)
D=(cid:13)xPPSOffset(cid:13)
D(cid:13)
Receiver digital clock(cid:13)
Figure1-5:xPPSoutputgranularity.
Although the position of the PPS pulse is computed accurately by the receiver, the actual
pulseisgeneratedatthenearest"tick"oftheinternalreceiverdigitalclock, asillustratedin
thefigureabove. Thisleavesanoffset(noted"D"inthefigure)betweenthetruexPPSpulse
andtheoneactuallygeneratedbythereceiver. Thisoffsetcanreachafewnanoseconds. It
isavailableinreal-timeinthexPPSOffsetSBFblock.
To be able to align its xPPS output with the GNSS system time, the receiver needs a fresh
estimateoftheGNSStimefromitsPVTsolution. IfthelastPVTsolutionisolderthanapre-
scribed timeout (set by the setPPSParameters command), no PPS pulse is generated. In
addition,toalignitsPPSwithUTC,thereceiverneedstohavereceivedtheUTCoffsetparam-
eters from the satellite navigation messages. If these parameters are not available and the
userhasrequestedtoalignthexPPSwithUTC,noxPPSpulseisgenerated.
39

1HowTo...
1.19 Time Tag External Events
Thereceivercantime-tagelectricalleveltransitionsonitsEventX inputswithanaccuracyof
20ns.
By default, the receiver reacts on low-to-high transitions. You can use the
setEventParameterscommandtoreactonfallingedgesinstead:
setEventParameters,EventA,High2Low <CR>
Upon detection of a transition, the receiver can output the time and/or the position at the
instantoftheevent(seeforexampletheExtEventSBFblock).
Thefollowingconstraintsmustbeobservedtoensurepropereventdetection:
• Theremustbenomorethan20eventsinanyintervalof100milliseconds,alleventpins
considered.
• The minimum time between two events on the same EventX input must be at least
5ms.
MissedeventsareflaggedbytheMISSEDEVENTbitintheReceiverStatusSBFblock.
40

1HowTo...
1.20 Monitor the RF Spectrum
You can monitor the RF spectrum using the spectral analyzer in RxControl (go to the View >
SpectralViewmenu)orinthewebinterface(gototheGNSS>Spectrummenu). Thisallowsto
detectthepresenceofinterferencesintheGNSSbands.
Intheexampleshownbelow,anarrowbandinterferenceat1180MHzisclearlyvisible.
Figure1-6:SpectralAnalyserfunctionalityofRxControl.
Thespectrumiscomputedfrombasebandsamplestakenattheoutputofthereceiver’sana-
log to digital converters. These samples are available to the users in the BBSamples SBF
block.
41

1HowTo...
1.21 Detect Spoofing Attacks
Thereceivercontinuouslychecksvariousparameterstoensuretheintegrityandauthentic-
ityofthereceivedGNSSsignals. ItalsoperformsNavigationMessageAuthentication(NMA)
using Galileo OSNMA. The outcome of those checks is available in the Flags field of the
RFStatusSBFblock,andisalsoreportedasaniconintheheaderofeachpageoftheweb
interface. Forinstance,theplotbelowshowsared"Spoofing!"icon,indicatingspoofingsus-
picion.
The following guidelines are suggested to maximize the probability of detecting a spoofing
attack:
• Makesurethattheantennanetgain(antennaLNAgainminuscableloss)iswithinthe
operatingrangeofthereceiver,asspecifiedintheHardwareManual. Inparticular,the
automaticgaincontrol(AGC)gainshouldbelowerthan50dBforallfrequencybands.
The AGC gain can be checked in RxControl (View > AGC Table) or in the web interface
(GNSS>Spectrum>Status).
• Make sure that the AGC is in automatic mode. This is the default, but in case the
receiverisnotinitsdefaultconfiguration,youcanenableauto-AGCmodewith:
setAGCMode,all,auto <CR>
• Numerous spoofing detectors are based on cross-frequency and cross-constellation
consistency checks. For optimal detection, it is therefore preferred to enable the
tracking of all GNSS satellites and signals, at the cost of a slight increase of the CPU
load:
setSignalTracking,all <CR>
setSatelliteTracking,all <CR>
• Additionalchecksareenabledforstaticreceivers. Ifthereceiverisknowntobestatic,
itisagoodideatoconfigureitexplicitlyinstaticmode:
setPVTMode,Static <CR>
• If the receiver is connected to the Internet, it is recommended to enable its built-in
NTP client to get access to an independent time source. For example, to enable time
retrievalfromthedefaultNTPserver,use:
setNTPClient,on,default
• EnableGalileoOSNMAfollowingtheinstructionsinsection1.22.
42

1HowTo...
1.22 Use Galileo OSNMA
WiththeOpenServiceNavigationMessageAuthentication(OSNMA)feature,Galileosatellites
allowtoverifytheauthenticityofnavigationmessagesreceivedfromGNSSsatellites,offering
apowerfulmeanstodetectandcounterspoofingattacks.
InSeptentrioreceivers,OSNMAisusedtodiscarduntrustedsatellitesfromthePVTcompu-
tation. Threeoperatingmodesaresupported: off whereOSNMAauthenticationisdisabled,
loosewheresatellitesareincludedinthePVTiftheyaresuccessfullyauthenticatedoriftheir
authenticationstatusisunknown,andstrictwhereonlysuccessfully-authenticatedsatellites
areincludedinthePVT.
Instrict mode, thenumberofsatellitesavailabletothePVTmaybelimitedasOSNMAdoes
not authenticate all visible satellites (e.g. only Galileo satellites depending on the OSNMA
servicestatus).
After enabling OSNMA (in loose or strict mode), it typically takes a few tens of seconds to
afewminutestoauthenticatemessages.Instrictmode,noPVTiscomputedduringthattime.
OSNMAisconfiguredasfollows:
1. UsethesetGalOSNMAUsagecommandtoenableOSNMAauthentication. Forexam-
ple,toenableOSNMAinloosemode,use:
setGalOSNMAUsage, loose <CR>
2. In strict mode, OSNMA authentication requires the availability of external time infor-
mation. Inloosemode, thisisoptionalbutrecommendedforenhancedsecurity. The
receiver can connect to an NTP time server for this purpose, as configured with the
setNTPClientcommand. Forexample,toenabletimeretrievalfromthedefaultNTP
server,use:
setNTPClient, on, default
The receiver has been optimized for use with live Galileo signals. Necessary keys are em-
bedded into the software. For example the Galileo Merkle Tree root key, needed to enable
over-the-airreceptionofpublickeys,isknownbythereceiver,obviatingtheneedfortheuser
toprovideit.
Refertosection2.6forfurtherdetails.
43

1HowTo...
| 1.23 | Manage | Users |     |     |
| ---- | ------ | ----- | --- | --- |
When connecting to the receiver, users can remain "anonymous", or can log in using
the login command. What anonymous users can do depends on the connection type.
By default, anonymous users have full control of the receiver. This default configura-
tion can be changed with the setDefaultAccessLevel command. For example, to
prevent anonymous access to the web interface and to the FTP server, you would use:
| setDefaultAccessLevel, |     | none, none | <CR> |     |
| ---------------------- | --- | ---------- | ---- | --- |
To perform actions not allowed to anonymous users, you first need to authenticate your-
self by entering a user name and a password through the login command. The list
of user names and passwords and their respective access level is managed with the
setUserAccessLevel command. Login fails if the provided user name or password is
notinthatlist.
Logged-in users are granted one of the following access levels: "User" or "Viewer". The
"User"levelallowsfullcontrolofthereceiver, whilethe"Viewer"levelonlyallowstoview
theconfiguration.
Thefollowingexplainshowtoaddordeleteauser.
1. Checkthecurrentuserlistbyenteringthefollowingcommand:
| getUserAccessLevel |     | <CR> |     |     |
| ------------------ | --- | ---- | --- | --- |
Thereplytothiscommandlookslike:
| UserAccessLevel, |     | User1, "admin", | "R46NCG",  | User |
| ---------------- | --- | --------------- | ---------- | ---- |
| UserAccessLevel, |     | User2, "",      | "", Viewer |      |
| UserAccessLevel, |     | User3, "",      | "", Viewer |      |
...
2. Intheexampleshownabove,onlyoneuserisdefined: User1withusernameadmin.
Forsecurityreasons,thepasswordshownhere(R46NCG)israndomanddoesnotcor-
respond to the actual password. It can be seen that the level of access of the admin
| useris"User": | thatparticularuserhasfullcontrolofthereceiver. |     |     |     |
| ------------- | ---------------------------------------------- | --- | --- | --- |
Toaddanewuser"john"withpassword"abc123"andtogivefullaccesstothatuser,
| selectafreeuserindex,e.g.                 |     | User2intheaboveexample,andtype: |     |      |
| ----------------------------------------- | --- | ------------------------------- | --- | ---- |
| setUserAccessLevel,User2,john,abc123,User |     |                                 |     | <CR> |
3. Youcanadduptoeightusersinthisway. Deletingauserinvolvesenteringanempty
string("")asusernameandpassword. Forexample, todeletethe"admin"userfrom
theabovelist,use:
| setUserAccessLevel,User1,"","" |     |     | <CR> |     |
| ------------------------------ | --- | --- | ---- | --- |
TheuserlistalsoappliestoFTP,SFTPandrsyncaccesses. Usershavingthe"User"access
rightareallowedtodeletefilesfromtheinternaldiskviaFTP,SFTPorrsync,while"Viewer"
userscanonlydownloadfiles.
44

1HowTo...
1.24 Upgrade the Receiver
Upgrading the receiver is the process of installing a new GNSS firmware, a new permission
file(seesection1.26)oranewantennacalibrationfile(seesection2.5).
In some cases, upgrading the GNSS firmware can clear the receiver configuration stored in
non-volatile memory (see section 1.4). It is therefore advised to recheck the configuration
aftertheupgrade.
Donotswitchpoweroffduringtheupgradeprocedure.
Upgradingthereceiveroveraserialportcanbeveryslowanditisrecommendedtoupgrade
usingafasterconnectionwheneverpossible(USBorEthernet).
Septentrio upgrade files have the extension “.suf”. There are several ways to upgrade the
receiver:
1. Bydoubleclickingthe“.suf”file. ThisshouldlaunchtheRxUpgradeprogram.
2. ByusingtheRxControlgraphicalinterface(gototheFilemenu).
3. From the web interface (go to Admin >Upgrade). This requires to log in as a user with
the"User"accesslevel(seesection1.23).
4. By commanding the receiver to upgrade itself by fetching the upgrade file from a re-
moteFTPserver. ThisisdonewiththecommandexeFTPUpgrade.
5. Bymanuallydownloadingupgradefilestothereceiver. Thisupgradeprocedureisex-
plainedbelow.
Tomanuallyupgradethereceiver,followthisprocedure:
1. Resetthereceiverintoupgrademodebyenteringthefollowingcommand:
exeResetReceiver, Upgrade, none <CR>
2. Wait till the receiver outputs the string: “Ready for SUF download ...”. From that
moment on, the receiver is waiting for an upgrade file to be downloaded. The file
downloadmuststartwithin200seconds,otherwisethereceiverwillrestartinnormal
mode.
3. Download the upgrade file to the receiver. Any of the receiver connections can be
used. Make sure to send the file in binary mode, i.e. without changing its contents.
Duringthedownload,thereceiveroutputsaprogressindicatoratregularinterval.
4. At the end of the download, the receiver automatically executes the upgrade instruc-
tionsandrestartswiththenewfirmwareversion. Youcancheckthefirmwareversion
byenteringthefollowingcommand:
lif,Identification <CR>
Before executing the upgrade instructions, the receiver checks the integrity of the down-
loaded file. If the file is corrupted, or is not a valid upgrade file, the receiver discards it and
restartsinnormalmode.
Ifthedownloadisinterruptedforanyreason,thereceiverwillrestartinnormalmodeafter
atimeoutperiodof200seconds.
45

1HowTo...
1.25 Check the Capabilities of your Receiver
Thecapabilitiesofyourreceiveraredefinedbythesetofenabledfeatures. Thecapabilities
depend on the hardware, the current firmware version and the current set of permissions.
Permissionsarefurtherexplainedinsection1.26.
ThecommandgetReceiverCapabilitiesliststhecapabilities. Youcanalsocheckthem
usingthewebinterface(gotoAdmin>About>PermittedCapabilities)orRxControl(gotoHelp
>ReceiverInterfaceandselectthePermittedCapabilitestab):
Figure1-8:Exampleofreceivercapabilities.
46

1HowTo...
1.26 Check or Change the Permission File
Thepermissionfilelistswhichoptionalfeatures(suchasGLONASS,Galileo,RTK,...) areper-
mitted on your receiver, for how long they are permitted and in which region they are per-
mitted.
Thepermissionfileisstoredinthereceiver’snon-volatilememory,andcanbecheckedwith
thecommandlstInternalFile, Permissions,orwithRxControlbyclickingHelp>Re-
ceiverPermissions.
Note that, for a given feature to be enabled in the receiver, it must be permitted and the
hardwareandfirmwareversionmustsupportit. Seealsosection1.25.
Each receiver is delivered with a permission file applicable to that receiver only. To enable
newoptions,theusercanorderanewpermissionfiletoSeptentrio,andinstallitonhis/her
receiverusingthestandardupgradeprocedure(seesection1.24).
47

2OperationDetails
Chapter 2
Operation Details
Thischapterdescribesthekeyprocessesimplementedinthereceiverandexplainshowthey
canbeconfigured.
2.1 Channel Allocation and Signal Selection
Thereceiverautomaticallyallocatessatellitestotrackingchannelsuptothelimitofthenum-
berofchannels. Itispossibletooverridethisautomaticchannelallocationbyforcingasatel-
litetoagivenchannelwiththesetChannelAllocationcommand. Also,asubsetofsatel-
litesorawholeconstellationcanbedisabledwiththesetSatelliteTrackingcommand.
For each satellite, the receiver tries to track all signal types enabled with the
setSignalTracking command. For example, if that command enables the GPSL1CA,
GPSL2PY and GLOL1CA signals, GPS satellites will be tracked in dual-frequency mode
(GPSL1CA and GPSL2PY) and GLONASS satellites will be tracked in single-frequency mode
(GLOL1CA only). It is a good practice to only enable those signal types that are needed for
yourapplicationtoavoidwastingtrackingchannels.
2.2 Generation of Measurements
ForeachtrackedGNSSsignal,thereceivergeneratesa"measurementset",mainlyconsisting
ofthefollowingobservables:
• apseudorangeinmeters;
• acarrierphaseincycles;
• aDopplerinHertz;
• acarrier-to-noiseratioindB-Hz.
Alldatainameasurementset,andallmeasurementsetsaretakenatthesametime,which
isreferredtoasthe"measurementepoch". Allthemeasurementsetstakenatagivenmea-
surementepochareoutputinaMeasEpochSBFblock.
Severalcommandsaffectthewaythereceiverproducesandoutputsmeasurements:
48

2OperationDetails
• The setHealthMask command can be used to filter out measurements from un-
healthysatellites: thesemeasurementswillnotbeusedbythePVTalgorithm,norwill
theybeincludedintheMeasEpochSBFblock.
• Tofurtherreducethecodemeasurementnoise,thereceivercanbeorderedtosmooth
the pseudorange by the carrier phase. This technique, sometimes referred to as a
"Hatchfiltering",allowstoreducethepseudorangenoiseandmultipath.Itiscontrolled
bythesetSmoothingIntervalcommandandisdisabledbydefault.
• ThesetMultipathMitigationcommandcanbeusedtoenableordisablethemit-
igationofmultipatherrorsonthepseudorangeandcarrierphasemeasurements. Itis
enabledbydefault.
For advanced applications or in-depth signal analysis, the MeasExtra SBF block contains
variousadditionaldatacomplementingtheMeasEpochSBFblock. Amongotherthings,this
block reports the multipath correction applied to the pseudorange (allowing one to recom-
putetheoriginalpseudorange),andtheobservablevariances.
| 2.2.1 | Pilot vs. | Data Component |
| ----- | --------- | -------------- |
Most modern GNSS signals consist of two components: a so-called pilot component and a
datacomponent. Forsuchsignals,themeasurementsarebasedonthepilotcomponentfor
optimal performance. In particular, the reported C/N value is that of the pilot component
o
only.
For all signals having a pilot and a data component, the table below indicates which com-
ponentistrackedbySeptentrioreceivers. Notethatyourparticularreceivermodelmaynot
supportallofthesesignals.
| Signal      |     | Signalcomponentbeingusedformeasurementgeneration |
| ----------- | --- | ------------------------------------------------ |
| GPS/QZSSL1C |     | L1C-P                                            |
| GPS/QZSSL2C |     | L2C-L                                            |
| GPS/QZSSL5  |     | L5-Q                                             |
| GLONASSL3   |     | L3-Q                                             |
| GalileoE1   |     | E1-C                                             |
| GalileoE6   |     | E6-CorE6-BifE6-Cisencrypted                      |
| GalileoE5a  |     | E5a-Q                                            |
| GalileoE5b  |     | E5b-Q                                            |
GalileoE5AltBOCE5AltBOC-Q
| BeiDouB1C |     | B1C_pilot |
| --------- | --- | --------- |
| BeiDouB2a |     | B2a_pilot |
| BeiDouB2b |     | B2b_I     |
SeealsothecorrespondingRINEXobservationcodeinsection4.1.10.
49

2OperationDetails
2.3 Time Management
The receiver time is kept in two counters: the time-of-week counter in integer milliseconds
(TOW) and the week number counter (WNc). TOW and WNc follow the GPS convention, i.e.
WNccountsthenumberofcompleteweekselapsedsinceJanuary6,1980,andthereareno
leapseconds. TheTOWandWNccountersarereportedinallSBFblocks.
ThesynchronizationofTOWandWNcinvolvesthefollowingsteps:
• Upon powering up the receiver, TOW and WNc are assumed unknown, and set to a
"Do-Not-Usevalue"intheSBFblocks.
• Thetransmissiontime-of-weekandweeknumberaredecodedfromtheGNSSsatellites
(allconstellationsconsidered,notonlyGPS):
– As soon as the first time-of-week is decoded, the TOW counter is initialized to
within 20 ms of GPS time and starts counting. This is also the time when the re-
ceiverstartsgeneratingGNSSmeasurements(pseudorangesandcarrierphases).
– Assoonastheweeknumberisdecoded(whichcanbeeithersimultaneouslywith
the time-of-week, or several seconds later), the WNc counter is set and starts
counting.
• Afterthefirstpositionandtimefixhasbeencomputed(forwhichmeasurementsfrom
atleast4satellitesarerequired),TOWissettowithinXmillisecondsofGPStime.Thisis
donebyintroducingajumpofanintegernumberofmillisecondsintheTOWcounter.
X is the maximal allowed offset between the receiver time and GPS time, and is set
by the setClockSyncThreshold command (by default, X=0.5ms). This initial clock
synchronizationleadstoasimultaneousjumpinallthepseudorangeandcarrierphase
measurements.
Thesynchronizationlevelisgivenbythreestatusbits(TOWSET,WNSETandFINETIME)avail-
ablebothintheReceiverTimeSBFblockandtheReceiverStatusSBFblock. Oncethe
FINETIMEbitisset,itremainssetuntilthenextresetofthereceiver.
The receiver clock can be configured in free-running mode, or in steered mode using the
commandsetClockSyncThreshold.
2.3.1 Free-Running Clock
In free-running mode, the receiver time slowly drifts with respect to GNSS time. The re-
ceiver continuously monitors this time offset: this is the clock bias term computed in the
PVTsolution,asprovidedintheRxClkBiasfieldofthePVTCartesianandPVTGeodetic
SBF blocks. A clock jump of an integer number of milliseconds is imposed on the receiver
clock each time the clock bias exceeds X milliseconds by an absolute value (X is set by
setClockSyncThreshold). This typically results in a saw-tooth profile similar to that
showninFigure2-1. Inthisexample,X=0.5msandeachtimetheclockbiasbecomesgreater
than0.5ms,ajumpof1msisapplied.
50

2OperationDetails
0.5
0
−0.5
0 0.5 1 1.5 2 2.5 3 3.5 4
Up Time [hours]
]sm[
t−
t
=
saiBklCxR
SSNG
xR
Figure2-1:Exampleoftheevolutionofthereceivertimeoffsetwithrespecttothe
GNSStimeinfree-runningmode.
Note that the clock bias is computed with respect to a particular GNSS time system (GPS,
Galileo,BeiDou,...) assetwiththesetTimingSystemcommand. Thetimeoffsetbetween
thosesystemsisatthelevelofafewtensofnanosecondsonly,andisignoredwhenapplying
theX-millisecondthreshold.
When a receiver clock jump occurs, all measurements jump simultaneously. For example,
a clock jump of 1ms will cause all the pseudoranges to jump by 0.001s * velocity_of_light =
299792.458m. The jump is applied on both the pseudoranges and the carrier phase mea-
surements,andhencewillnotbeseenonacode-minus-phaseplot.
The cumulated clock jumps since the last reset of the receiver is reported in the
CumClkJumpsfieldoftheMeasEpochSBFblock.
AscanbeseeninFigure2-1, theinitialclockbiasisnotnecessarilyzero, butitcantakeany
value within -0.5ms and +0.5ms. This is the default configuration. You can use the second
argument of the setClockSyncThreshold command to force the clock bias to be close
to zero (typically <100ns) at startup. When this feature is enabled, a jump of a non-integer
numberofmillisecondsisappliedrightafterthefirstpositionfix,followedbyashortlossof
signaltracking.
2.3.2 Clock Steering
Insteeredmode,thereceivertimeiscontinuouslysteeredtoaGNSStime.Theparticulartime
realization(GPS,Galileo, BeiDou, ...) isgenerallyirrelevantasthedifferenceisverysmall. It
canbeselectedwiththesetTimingSystemcommandifneeded.
In the example of Figure 2-1, if the user would have enabled clock steering one hour after
startupofthereceiver,theclockbiaswouldhavebeenlikeinFigure2-2below.
51

2OperationDetails
0.5
0
−0.5
0 0.5 1 1.5 2 2.5 3 3.5 4
Up Time [hours]
]sm[
t−
t
=
saiBklCxR
SSNG
xR
Figure2-2: Effectofclocksteeringontheclockbias(clocksteeringenabledatan
uptimeof1hour).
Clocksteeringaccuracyisdependentonthesatellitevisibility,anditisrecommendedtoonly
enableitunderopen-skyconditions.
Bit3oftheCommonFlagsfieldoftheMeasEpochSBFblockindicateswhetherclocksteering
isactiveornot.
Note for the users of a GNSS constellation simulator:
Whenusingaconstellationsimulator,andiftheonlysimulatedsignalsarethelegacyL1and
L2GPSandGLONASSsignals,makesuretosetthesimulationtimeafterDecember31,2019.
Thereceivertimewillbeincorrectbeforethatdate.
Forcorrecttimedetermination,itismandatorytoresetthereceiverbeforeevery(re)startof
thesimulation.
2.4 Computation of Position, Velocity, and
Time (PVT Solution)
Thereceivercomputestheposition,velocityandtime(PVT)basedonthepseudoranges,the
Dopplermeasurementsand,ifapplicable,thedifferentialcorrections.
TheavailabilityofthePVTdependson:
• thenumberofavailablepseudorangesandDopplermeasurements,equaltothenum-
beroftrackedsatellites,orasubsetofthemasspecifiedbythesetSatelliteUsage
command;
• thenumberofvalidsetsofbroadcastephemerides,whichareneededtocomputethe
position,velocity,andclockbiasforeachtrackedsatellite;
• the number of valid sets of fast and long-term SBAS corrections and their age in the
caseofSBAS-aidedpositioning;
• the number of valid differential corrections and their age in the case of DGNSS/RTK
positioning.
Apositionfixrequiresaminimumof4trackedsatelliteswithassociatedephemerides.When
a PVT solution is not available, PVT-related SBF blocks are still output with all the numeric
fields set to Do-Not-Use values, and with the Error field set to indicate the source of the
problem.
52

2OperationDetails
TheaccuracyofthePVTdependson:
• Thesignallevel.
• The geometry of the satellite constellation expressed in the DOP values: these values
indicate the ratio of positional errors to range errors and are computed on the basis
oftheerrorpropagationtheory. WhentheDOPishigh,theaccuracyofpositioningwill
below.
• Thenumberofavailablesatellites:themoresatellitesareavailable,thelowertheDOP.
Measurementredundancyalsoenablesbetteroutlierdetection.
• Multipath errors on the pseudorange measurements: multipath errors can
be largely attenuated by enabling the APME multipath mitigation method
(see setMultipathMitigation) and/or using code smoothing (see
setSmoothingInterval).
• ThePVTmodeassetbythesetPVTModecommand.
• Thedataavailabletocomputeionosphericdelays(seesetIonosphereModel).
• The choice of the dynamics model: if the dynamics parameter set by the
setReceiverDynamics command does not correspond to the actual dynamics of
thereceiverplatform,thepositionestimationwillbesub-optimal.
The a-posteriori accuracy estimate of the computed position is reported in the variance-
covariance matrix, which comes in the PosCovCartesian and PosCovGeodetic SBF
blocks. Thisaccuracyestimateisbasedontheassumedmeasurementnoisemodelandmay
differfromactualerrorsduetomanyexternalfactors,mostofallmultipath.
2.4.1 SBAS Positioning
SBAS, which stands for ’Space Based Augmentation System’, enables differential operation
overalargeareawithassociatedintegrityinformation. Systemerrorsarecomputedfroma
datasetrecordedoveracontinentalareaanddisseminatedviaageostationarysatellite. The
operationofSBASisdocumentedintheRTCADO229standard. SBASimprovesoverDGNSS
corrections, in that it provides system corrections (ionosphere corrections and ephemeris
long-termcorrections)nexttorangecorrections(the"fastcorrections"intheDO229termi-
nology).
The receiver provides an SBAS-aided position when it has sufficient satellites with at least
fastandlong-termcorrections. Thecorrectionsareusedaslongastheirapplicabilityhasnot
timedout. Duringthetime-outintervalthereceiverappliescorrectiondegradationusingthe
informationreceivedinmessagetype(MT)07and10.
By default, the receiver selects the SBAS satellite with the most SBAS corrections available.
WiththesetSBASCorrectionscommand,itispossibletoforcethereceivertouseapar-
ticularSBASsatelliteoraparticularSBASprovider.
2.4.2 DGNSS Positioning
DGNSS (Differential GNSS) is a pseudorange-based positioning technique where GNSS sys-
temerrorsarereducedbytheuseofrangecorrections. ToworkinDGNSSrovermode,the
receiverneedstoreceivedifferentialcorrectionsintheRTCMorCMRformat.
53

2OperationDetails
Note on the RTCM v2.x corrections: the receiver takes the τ parameter transmitted by
gd
the GPS satellites into account during the computation of the pseudorange corrections, as
prescribedinv2.2andv2.3oftheRTCMstandard. TheRTCMstandardversion2.1isambigu-
ousinthisrespect: itdoesneitherprescribenordiscouragetheuseofτ . Thereceivercan
gd
beconfiguredinbothmodesusingthecommandsetRTCMv2Compatibility.
2.4.3 RTK Positioning
Real-Time Kinematic (RTK) is a carrier phase positioning method where the carrier phase
ambiguitiesareestimatedinakinematicmode.
ToworkinRTKmode,thereceiverrequiresthereceptionofRTKmessages. BoththeRTCM
and the CMR message formats are supported. The base station providing these RTK mes-
sages can be either static or moving. Multiple-base RTK is not supported: by default, the
receiverselectsthenearestbasestationifmorethanonebasestationisavailable.
InRTKmode,theabsolutepositionisreportedinthePVTCartesianorPVTGeodeticSBF
blocks,andthebaselinevectorisreportedintheBaseVectorCartandBaseVectorGeod
SBFblocks.
2.4.3.1 Integer Ambiguities (RTK-fixed)
The key to high-accuracy carrier phase positioning is the fixing of the carrier phase integer
ambiguities. Undernormalcircumstancesthereceiverwillcomputetheintegerambiguities
within several seconds and yield an RTK-fixed solution with centimeter-level accuracy. The
lessaccuratepseudorangemeasurementswillnotbeused. Aslongasnocycleslipsorloss-
of-lockeventsoccurs,thecarrierphasepositionisreadilyavailable.
RTKwithfixedambiguitiesisalsocommonlyreferredtoasphasepositioningusing’On-The-
Fly’ (OTF) ambiguity fixing. The RTK positioning engine of the receiver uses the LAMBDA
method(1) developedatDelftUniversity,departmentofGeodesy.
2.4.3.2 Floating Ambiguities (RTK-float)
Whendataavailabilityislow(e.g. lownumberofsatellites)orwhenthedataarenotofsuf-
ficientquality(highmultipath),thereceiverwillnotfixthecarrierphaseambiguitiestotheir
integervalue,butwillkeepthemfloating. AtthestartoftheRTK-floatconvergenceprocess,
thepositionaccuracyisequaltothatofcode-basedDGNSS.Overthecourseofseveralmin-
utesthepositionalaccuracywillconvergefromseveraldecimeterstoseveralcentimetersas
thefloatingambiguitiesbecomemoreaccurate.
2.4.3.3 Moving Base
In RTK, the base station does not necessarily need to be static. In some applications, one
is interested in the relative positioning of two moving vehicles. In that case, both base and
(1) Teunissen,P.J.G.,andC.C.J.M.Tiberius(1994)Integerleast-squaresestimationoftheGPSphaseambiguities.
ProceedingsofInternationalSymposiumonKinematicSystemsinGeodesy, GeomaticsandNavigationKIS’94,
Banff,Canada,August30-September2,pp.221-231.
54

2OperationDetails
rover receivers are mounted on moving platforms and the RTK engine computes the base-
line between them. If both base and rover receivers are mounted on the same vehicle, the
baselinecanbeusedtodeterminetheorientationofthevehicle(seesection1.7). Ifaccurate
absolutepositioningisrequiredinadditiontorelativepositioning,themovingbasereceiver
canoperateinRTKmodeandgetRTKcorrectionfromafixedbasestation(seesection1.5.2).
WiththecommandsetDiffCorrUsage,theroverreceivermustbeinformedthatthebase
is moving. The baseline coordinates and orientation is contained in the BaseVectorCart
andBaseVectorGeodSBFblocks.
DuetodelaysinthegenerationandtransmissionoftheRTKdata(basestationpositionand
measurements)fromthebasetotherover,theRTKdatahasacertain"age"whenreceivedby
therover. Whenoperatingwithamovingbasestation,theRTKengineisofthe"low-latency"
type.Thismeansthat,whentherovercomputesitsRTKpositionattimet ,itextrapolatesthe
0
mostrecentlyreceivedRTKdatafromthebasetotimet . Theaccuracyofthisextrapolation,
0
and hence the accuracy of the final RTK solution, degrades with the age of the RTK data.
Therefore it is essential that the base sends its position and measurements at a sufficient
rate.
Thedefaultrateof1Hzisadequateinthecaseofastaticbasestation,butisgenerallytoolow
foramovingbasewithanon-constantvelocity.Inmovingbaseoperation,itisrecommended
tosettheRTKdataratetoitsmaximumallowedvalueof10Hz. NotonlytheRTKdatarate,
butalsothecommunicationlinklatencyisimportant.Especiallyinmovingbase,itisessential
tohavealow-latencycommunicationlinkbetweenbaseandrover.
2.4.4 Precise Point Positioning
Precise Point Positioning (PPP) provides high accuracy positioning without the need for a
localbasestation.PPPusesprecisesatelliteorbitandclockcorrectionscomputedbyaglobal
networkofreferencestationsandbroadcastinrealtimebygeostationarysatellitesintheL
band.
2.4.4.1 PPP Datum Offset
By default, PPP positions are expressed in ITRS (which ITRF realization of ITRS depends on
thePPPserviceprovider),whileRTKpositionsrefertotheregionaldatumusedbyyourRTK
provider. To avoid coordinate jumps each time the PVT engine switches between RTK and
PPP,theregionaldatummustbeprovidedwiththesetGeodeticDatumcommand.
2.4.4.2 Tide Corrections
SincePPPisbasedonglobalsatellitecorrections,thePPPpositionwouldbesensitivetoearth
tidevariationsifnocorrectionwereapplied. Thereceiverappliesatidecorrectionbasedon
the Sinko Earth tide model(2). All positions reported in the PVTCartesian, PVTGeodetic
andPosCartSBFblocksarealwaystide-corrected.
(2) Sinko,J.,ACompactEarthTidesAlgorithmforWADGPS.ProceedingsofIONGPS-95,PalmSprings,California,
September12-15,1995,pp.35-44.
55

2OperationDetails
2.4.5 Transition between PVT Modes
Whenever possible, the transitions from a more accurate PVT mode to a less accurate PVT
modearesmooth.Forexample,whenswitchingfromRTKtoDGNSSmode,thepositiondoes
notexhibitasuddenjump,butslowlydegradesfromRTKtoDGNSSaccuracy.
2.4.6 PVT Latency
Figure2-3:PVTlatency.
The total PVT latency is the delay between the time of applicability of the PVT (t ) and its
0
availabilitytotheuserapplication(t +d ).ItisthesumofthePVTprocessingtime,theoutput
0 P
dataencodingtime,andthetimeneededtotransmitthedataoverthecommunicationlink.
The processing and encoding time (d ) is measured by the receiver and is reported in the
L
Latency field of the PVTCartesian and PVTGeodetic SBF blocks. The communication
latency(greyandyellowbars)entirelydependsonthecommunicationlinkandisunknown
tothereceiver. Serialportsconfiguredathighbaudrategenerallyyieldtheshortestlatency.
When transferring data over IP, latency can be reduced by operating in UDP mode (see the
setIPServerSettingscommand).
TheshortesttotalPVTlatencyisobtainedwhenthereceiveronlyneedstooutputPVTdata
(e.g. only the PVTCartesian SBF block). Latency increases when more data need to be
output. Notethatthereceiveralwaysoutputsrawmeasurements,e.g. theMeasEpochSBF
block,beforePVTdata. Therefore,whenusingslowcommunicationlinks,enablingthemea-
surementoutputcanhaveasignificantimpactonthetotalPVTlatency.
2.4.7 Datum Transformation
Bydefaultthedatumtowhichthecoordinatesreferdependsonthepositioningmode. For
standalone,PPPandSBASpositioningforexample,thecoordinatesrefertoaglobaldatum:
WGS84orITRS.WhenusingDGNSSorRTKcorrectionsfromaDGNSS/RTKprovider,theco-
ordinatesusuallyrefertoaregionaldatum(e.g. ETRS89inEurope).
RecentrealisationsofWGS84andITRSarecloselyalignedandthedifferencecanbeneglected
inmostcases.Thereceiverconsidersthemequivalent.However,regionaldatumsmaysignif-
icantlydifferfromWGS84/ITRS,whichmayleadtocoordinatejumpswhenswitchingbetween
differentpositioningmodes.
2.4.7.1 Transformation to Regional Datum
It is possible to avoid this datum shift by configuring the receiver to transform all co-
ordinates to the regional datum used by the RTK base stations. This is done with the
56

2OperationDetails
setGeodeticDatumcommand. Thereceiverknowsthetransformationparametersappli-
cable to the most common datums (e.g. ETRS89 or NAD83), but user datums can also be
definedwiththesetUserDatumcommand.
Coordinates in the PVTCartesian and PVTGeodetic SBF blocks refer to the datum se-
lected in setGeodeticDatum. The datum can be checked by decoding the Datum field of
theseblocks.
2.4.7.2 Transformation to Local Datum
Sometimesitisneededtorelatethecoordinatestoalocaldatum. SomeRTKnetworkspro-
videthenecessarytransformationandprojectionparametersaspartoftheirRTCMstream,
inmessagetypes1021to1027.
Thelocalgeodeticcoordinates(latitude,longitudeandheight)arereportedinthePosLocal
SBF block, and the plane grid coordinates (easting, northing, height) are reported in the
PosProjectedSBFblock.
Thefollowingconditionsmustbemetforthereceivertoprovidelocalcoordinatesfromthe
informationsentbytheRTKnetwork:
• the usage of RTCM v3.x MT1021-1027 must be enabled by the command
setRTCMv3Usage(thesemessagesareenabledbydefault).
• the local coordinate operations must be set to NETWORK with the
setLocalCoordOperationcommand(thisisthedefault).
• the complete set of datum transformation messages must have been received from
the network. Plane grid coordinates are only available if the network supports one of
themessagesinthe1025-1027range. Otherwise,onlythelocallatitude,longitudeand
heightareavailable.
• thepositionmustbeintheareaofvalidityofthetransformationparameters.
• tocontinuetogetunbiasedlocalcoordinateswhenthepositioningmodeisnotDGNSS
or RTK, the network regional datum must be set with the setGeodeticDatum com-
mand. Seesection2.4.7.1.
A number of local datum transformations are preloaded in the receiver (the list can be re-
trieved with the lstLocalCoordOperations command). If your local datum belongs to
thislist,localcoordinatescanbecomputedwithoutinformationfromtheRTKnetwork. See
thesetLocalCoordOperationcommandfordetails.
2.5 Antenna Effects
To achieve the highest positioning precision, it is essential to take antenna effects into ac-
count.
57

2OperationDetails
PC(cid:13)
ARP(cid:13)
Marker(cid:13)
Figure2-4:Antennamount.
TheGNSSmeasurements(pseudorangesandcarrierphasesobservables)refertoatheoret-
icalpointinspacecalledthephasecenter(notedPCinFigure2-4). Thepositionofthispoint
isdependentontheelevationofthesatelliteandonthefrequencyband. Itvarieswithtime
and it is different for the different GNSS frequency bands. The phase center variation can
reachafewcentimeters.
Ifnocorrectionisapplied,thecomputedpositionreferstoanaveragephasecenterwithno
easylinkwiththeantennaphysicalelement. Thisaveragephasecenterfluctuateswithtime
andcannotbeusedforaccuratemillimeter-levelpositioning.
Forhigh-precisionpositioning,theGNSSmeasurementsneedtobecorrectedinsuchaway
that they all refer to a common and stable point in space. That point is referred to as the
antenna reference point (ARP). For convenience, it is usually selected at the center of the
bottom surface of the antenna. PC to ARP calibration tables are available on Internet for a
largenumberofgeodetic-gradeantennas. Forexample,theNationalGeodeticSurvey(NGS)
publishescalibrationtablesthatcanbedownloadedfromthefollowingURL:
https://www.ngs.noaa.gov/ANTCAL/.
TheantennanamingconventioninsuchtableistheoneadoptedbytheIGSCentralBureau.
The receiver has a similar table in its non-volatile memory. This table can be upgraded fol-
lowingthestandardupgradeprocedureasdescribedinsection1.24(theupgradefilename
startswithmosaic-X5 AntInfo).
2.5.1 Antenna Effects in Rover Mode
Iftheuserspecifiesthetypeofhis/herantennausingthesetAntennaOffset command,
thereceivercompensatesforthephasecentervariationinallroverpositioningmodes.Ifthe
antennaisnotspecified,ortheantennatypeisnotpresentinthebuilt-inantennacalibration
file,thereceivercannotmakethedistinctionbetweenphasecenterandARP,andtheposition
accuracyisslightlydegraded,especiallyintheheightcomponent.
Thepointtobepositionedisthe"marker"(seeFigure2-4). TheoffsetbetweentheARPand
the marker is a function of the antenna monumentation. It must be measured by the user
andspecifiedwiththesetAntennaOffsetcommand.
58

2OperationDetails
The absolute position reported in the PVTCartesian and PVTGeodetic SBF blocks is al-
waysthemarkerposition.
In DGNSS or RTK modes, the receiver needs to know the type of antenna used at the base
station in order to properly compensate for the phase center variation at the base. This
informationistypicallyincludedinthecorrectionstreamreceivedfromthebasestation.
The base-to-rover baseline coordinates in the BaseVectorCart and BaseVectorGeod
SBFblocksisfromARPtoARPunlessthereceiverisnotabletoproperlycompensateforthe
phase center variation at base or rover. Refer to the description of the BaseVectorCart
SBFblocksfordetails.
2.5.2 Antenna Effects in Base Mode
Phase center compensation always happens at the rover side. The base station sends un-
compensated measurements in its differential correction messages, together with its ARP
position and antenna type. The antenna type information allows the rover to apply the ap-
propriatephasecentercompensationtothebasemeasurements.
When setting up a base station, it is therefore important that the coordinates entered with
the setStaticPosGeodetic or the setStaticPosCartesian commands refer to the
ARP.Thecoordinatesareencodedwithoutchangeintherelevantdifferentialcorrectionmes-
sages. TheantennatypemustbeprovidedwiththesetAntennaOffsetcommand.
2.6 Galileo OSNMA
The receiver supports Galileo Open-Service Navigation Message Authentication (OSNMA),
whenenabledwiththesetGalOSNMAUsagecommand.
The authentication status is reported in the GALAuthStatus SBF block. The main steps
involvedinOSNMAauthenticationaresummarizedbelow.
1. The receiver may still need to gather initial information (e.g. public keys) from the
Galileosatellitesbeforebeingabletolaunchitsauthenticationfunction. Theinitializa-
tion progress is reported in % in the OSNMAStatus field of GALAuthStatus. Once
100% is reached, all necessary information is available. The process of information
gathering can take up to a few minutes, but is typically only needed once as the
receiverstoresthedatainitsnon-volatilememory.
2. After initialization, the authentication process starts, indicated by the OSNMAStatus
field of GALAuthStatus changing to authenticating. Roughly a minute after this
transition, satellite authentication results are expected to become available. The
ActiveMask and AuthenticMask fields indicate for which satellites authentication
isavailableandsuccessful.
3. TheauthenticationstatusgetsreflectedinthesatellitestatuswindowofRxControl,as
shownbelow.
59

2OperationDetails
Figure 2-5: Example OSNMA satellite status. The satellites marked with a green
squarearesuccessfullyauthenticated.
2.6.1 Use of OSNMA in Simulated Scenarios
Bydefault,OSNMAauthenticationisconfiguredtoworkwithliveGalileosignals. Incasethe
receiverisusedinasimulatedenvironmentwheretheOSNMApublickeysandMerkleTree
root key do not correspond with the live OSNMA keys, the following steps are needed to
configuretheOSNMAenginecorrectly:
1. DeterminewhetheranNTPserver(linkedtothesimulator)isavailable. Ifthereisone,
makethereceiverawareofitusingthesetNTPClientcommand. Ifnot, disablethe
NTPserverconnectionusingsetNTPClient, off.
2. WhenPublicKeyRenewal(PKR)isnotavailable,ortospeed-uptheauthenticationpro-
cess,ausercanmanuallyintroducepublickeysusingthesetGalOSNMAPublicKeys
command.
3. In case the PKR feature is needed, the appropriate Merkle Tree root key needs to be
introduced using the second argument of the setGalOSNMAUsage command. Make
sure to enable the OSNMA operation at the same time (using either the loose or strict
argument).
60

3CommandLineReference
Chapter 3
Command Line Reference
61

3CommandLineReference
3.1 Command Line Interface Outline
Thereceiveroutputsapromptwhenitisreadytoacceptausercommand. Thepromptisof
theform:
CD>
where CD is the connection descriptor of the current connection, e.g. COM1 (see sec-
tion1.1.5).
The prompt indicates the termination of the processing of a given command. When send-
ingmultiplecommandstothereceiver,itisnecessarytowaitforthepromptbetweeneach
command.
Sometimes a connection is not configured to accept user commands, for example because
itisputintodifferentialcorrectioninputmode. Awaytoforceaconnectiontoacceptcom-
mandsistosendasuccessionoften“S”characterstothatconnectionandthentopressthe
enterkey(SSSSSSSSSS<CR>). SeealsothedescriptionofthesetDataInOutcommand.
3.1.1 Command Types
Mostcommandsfallintooneofthefollowingcategories:
set-commandstochangeoneormoreconfigurationparameters;
get-commandstogetthecurrentvalueofoneormoreconfigurationparameters;
exe-commandstoinitiatesomeaction;
lst-commandstoretrievethecontentsofinternalfilesorlistthecommands.
Each set-command has its get-counterpart, but the opposite is not true. For in-
stance, the setNMEAOutput command has a corresponding getNMEAOutput, but
getReceiverCapabilities has no set-counterpart. Each exe-command also has its
get-counterpartwhichcanbeusedtoretrievetheparametersofthelastinvocationofthe
command.
3.1.2 Command Line Syntax
Each ASCII command line consists of a command name optionally followed by a list of ar-
guments and terminated by <CR>, <LF> or <CR><LF> character(s) usually corresponding to
pressingthe"Enter"keyonthekeyboard.
To minimize typing effort when sending commands by hand, the command name can
be replaced by its 3-5 character mnemonic. For instance, grc can be used instead of
getReceiverCapabilities.
Thereceiveriscaseinsensitivewheninterpretingacommandline.
62

3CommandLineReference
ThemaximumlengthofanyASCIIcommandlineis2000characters.
Forcommandsrequiringarguments,thecomma","mustbeusedtoseparatethearguments
from each other and from the command’s name. Any number of spaces can be inserted
beforeandafterthecomma.
Each argument of a set-command corresponds to a single configuration parameter in the
receiver. Usually, each of these configuration parameters can be set independently of the
others, so most of the set-command’s arguments are optional. Optional arguments can
be omitted but if omitted arguments are followed by non-omitted ones, a corresponding
numberofcommasmustbeentered. Omittedargumentsalwayskeeptheircurrentvalue.
3.1.3 Command Replies
The reply to ASCII commands always starts with "$R" and ends with <CR><LF> followed by
thepromptcorrespondingtotheconnectiondescriptoryouareconnectedto.
ThefollowingtypesofrepliesaredefinedforASCIIcommands:
• For comment lines (user input beginning with "#") or empty commands (just pressing
"Enter"),thereceiverreplieswiththeprompt.
COM1> # This is a comment! <CR>
COM1>
• For invalid commands, the reply is an error message, always beginning with the key-
word"$R?"followedbyanerrormessage.
• Forallvalidset-, get-andexe-commands, thefirstlineofthereplyisanexactcopy
ofthecommandasenteredbytheuser,precededwith"$R:". Oneormoreadditional
linesareprinteddependingonthecommand. Theselinesreporttheconfigurationof
thereceiverafterexecutionofthecommand.
COM1>setNMEAOutput, stream1, com1, GGA, sec1 <CR>
$R: setNMEAOutput, stream1, com1, GGA, sec1
NMEAOutput, stream1, com1, GGA, sec1
COM1>
For commands which reset or halt the receiver (e.g. exeResetReceiver), the reply
is terminated by "STOP>" instead of the standard prompt, to indicate that no further
commandcanbeentered.
• For all valid lst-commands, the first line of the reply is an exact copy of the com-
mandasenteredbytheuser,precededwith"$R;". Thesecondlineisapseudo-prompt
"−−−−>" and the remaining of the reply is a succession of formatted blocks, each of
themstartingwith"$−−BLOCK".
63

3CommandLineReference
ASCII replies to set-, get- and exe-commands, including the terminating prompt, are
atomic: they cannot be broken by other messages from the receivers. For the lst-
commands, the replies may consist of several atomic formatted blocks which can be inter-
leavedwithotheroutputdata.Ifmorethanoneformattedblockisoutputforalst-command,
eachoftheintermediateblocksisterminatedwithapseudo-prompt"−−−−>". Thenormal
promptwillonlybeusedtoterminatethelastformattedblockofthereplysothatonesingle
promptisalwaysassociatedwithonecommand.
3.1.4 Command Syntax Tables
All ASCII commands are listed in section 3.2. Each command is introduced by a compact
formal description of it called a "syntax table". Syntax tables contain a complete list of
argumentswiththeirpossiblevaluesanddefaultsettingswhenapplicable.
The conventions used in syntax tables are explained below by taking a fictitious
setCommandNamecommandasexample. Thesyntaxtableforthatcommandis:
scn setCommandName Cd Distance Time Message(120) Password(40) Mode PRN
gcn getCommandName Cd
+Com1 -20.00 ...0.00 ...20.001...50sec Unknown on none
+Com2 m off +G01...G32
all +S120...S138
+SBAS
+GPS
all
GUI:Navigation>ReceiverOperation>Example
Theassociatedset-andget-commandsarealwaysdescribedinpairs,andthesameholds
for the associated exe- and get-commands. The command name and its equivalent 3-5
character mnemonic are printed in the first two columns. The list of arguments for the
set- and get-commands is listed in the first and second row respectively. In our example,
setCommandName can accept up to 6 arguments and getCommandName only accepts one
argument. Mandatory arguments are printed in bold face. Besides the mandatory argu-
ments,atleastoneoftheoptionalargumentsmustbeprovidedinthecommandline.
Thelistofpossiblevaluesforeachargumentisprintedundereachofthem. Defaultvalues
foroptionalargumentsareunderlined.
ThelinkprintedinblueunderthesyntaxtableshowsunderwhichGUImenuthecommand
canbefound.
Thefictitiouscommandabovecontainsallthepossibleargumenttypes:
• Cdservesasanindexforallfollowingarguments. Thiscanbenoticedbythepossibility
to use this argument in the get-command. This argument is mandatory in the
set-command. The accepted values are COM1, COM2 and all, corresponding to the
first or second serial ports, or to both of them respectively. The "+" sign before the
firsttwovaluesindicatesthattheycanbecombinedtoaddressbothserialportsinthe
samecommand.
64

3CommandLineReference
Examples: COM1, COM1+COM2, all(whichisactuallyanaliasforCOM1+COM2).
• Distanceisanumberbetween-20and20withadefaultvalueof0,andupto2decimal
digits. Anerrorisreturnedifmoredigitsareprovided. The"m"indicatesthatthevalue
is expressed in meters. Note that this "m" should not be typed when entering the
command.
Examples: 20, 10.3, -2.34
• Timeisanumberbetween1and50,withnodecimaldigit(i.e. thisisanintegervalue).
Thisvalueisexpressedinseconds.
Examples: 1, 10
• Message is a string with a maximum length of 120 characters. The default value of
that argument is "Unknown". When spaces must to be used, the string has to be put
betweenquotesandtheseenclosingquotesarenotconsideredpartofthestring. The
listofallowedcharactersinstringsis:
ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789
!#%@()*+-./:;<=>?[\]^_‘{|}~
Example: "Hello World!"
• Passwordisapasswordargumentwithamaximumlengthof20characters(40/2).Pass-
word arguments are always named Password or Key. Only half of the total password
lengthisavailabletotheuser,theotherhalfbeingreservedbythesystem. Passwords
areobfuscatedbythereceiversothattheycannotbereadbackincommandreplies.
Inadditiontothecharactersabove(seetheMessageargument),specialcharactersare
allowedinpasswordsusingthecorrespondingescapesequence:
– Type%%DQtoobtain"
– Type%%SQtoobtain’
– Type%%DLtoobtain$
– Type%%AMtoobtain&
– Type%%CMtoobtain,
Example: "ab%%AM123"
• Mode is a range of individual values that cannot be combined (they are not preceded
bya"+"sign). Eitherofforoncanbeselectedforthatargumentandthedefaultvalue
ison.
Example: on
65

3CommandLineReference
• PRN isarangeofvaluesthatcanbecombinedtogetherwiththe"+"sign. Thedefault
value GPS is an alias for G01+G02+ ... +G32, SBAS is an alias for S120+ ...
+S138 and all an alias for GPS+SBAS. A "+" sign can be set before the argument to
indicatetoaddthespecifiedvalue(s)tothecurrentlist.Ifthevalue"none"issupported
(whichisthecaseinthisexample),a"-"signcanbesetbeforetheargumenttoremove
the specified value(s) from the current list. It is possible to add or remove multiple
valuesatonceby"adding"or"subtracting"themwiththe"+"or"-"operator.However,
"+"and"-"canneverbecombinedinasingleargument.
Examples: G01+G02, +G03, GPS+S120, +G04+G05, -S122-S123, -GPS
66

3CommandLineReference
| 3.2   | Command |          |                | Definitions |     |     |     |
| ----- | ------- | -------- | -------------- | ----------- | --- | --- | --- |
| 3.2.1 |         | Receiver | Administration |             |     |     |     |
lai lstAntennaInfo Antenna
Overview
Main
[antennaname]
Use this command with the argument Antenna set to Overview to get a list of all antenna
namesforwhichthereceiverknowsthephasecentervariationparameters(seesection2.5).
UsethiscommandwiththeargumentAntennasettooneoftheantennanamesreturnedby
lstAntennaInfo, Overviewtoretrievethecompletephasecentervariationparameters
for that particular antenna. Do not forget to enclose the name between double quotes if it
containswhitespaces.
Using the values Main will return the phase center variation parameters corresponding to
themainantennatypeasspecifiedinthecommandsetAntennaOffset.
Examples
| COM1>        | lai,          | Overview          | <CR>                  |     |         |     |     |
| ------------ | ------------- | ----------------- | --------------------- | --- | ------- | --- | --- |
| $R;          | lai,          | Overview          |                       |     |         |     |     |
| <?xml        | version="1.0" |                   | encoding="ISO-8859-1" |     |         |     | ?>  |
| <AntennaInfo |               | version="22.1.0"> |                       |     |         |     |     |
| <Antenna     |               | ID="3COAG35       |                       |     | NONE"/> |     |     |
| <Antenna     |               | ID="3COAG35H      |                       |     | NONE"/> |     |     |
| <Antenna     |               | ID="3COAT-703     |                       |     | NONE"/> |     |     |
| <Antenna     |               | ID="3COAT-705     |                       |     | NONE"/> |     |     |
| <Antenna     |               | ID="3COAT901      |                       |     | NONE"/> |     |     |
...
| <Antenna |     | ID="WIEGPOT206-003 |     |     | NONE"/> |     |     |
| -------- | --- | ------------------ | --- | --- | ------- | --- | --- |
</AntennaInfo>
COM1>
| COM1>        | lai,               | "AERAT2775_159    |                       | SPKE"<CR> |         |     |     |
| ------------ | ------------------ | ----------------- | --------------------- | --------- | ------- | --- | --- |
| $R;          | lai,"AERAT2775_159 |                   |                       | SPKE"     |         |     |     |
| <?xml        | version="1.0"      |                   | encoding="ISO-8859-1" |           |         |     | ?>  |
| <AntennaInfo |                    | version="22.1.0"> |                       |           |         |     |     |
| <Antenna     |                    | ID="AERAT2775_159 |                       |           | SPKE"/> |     |     |
<L1>
|     | <offset | north="0.5"    |     | east="0.1" |                | up="77.8"/> |     |
| --- | ------- | -------------- | --- | ---------- | -------------- | ----------- | --- |
|     | <phase  | elevation="90" |     |            | value="0.0"/>  |             |     |
|     | <phase  | elevation="85" |     |            | value="-0.2"/> |             |     |
...
|     | <phase | elevation=" |     | 5"  | value="0.0"/> |     |     |
| --- | ------ | ----------- | --- | --- | ------------- | --- | --- |
|     | <phase | elevation=" |     | 0"  | value="0.0"/> |     |     |
</L2>
</AntennaInfo>
COM1>
67

3CommandLineReference
| help lstCommandHelp | Action(255) |     |     |     |     |
| ------------------- | ----------- | --- | --- | --- | --- |
Overview
UsethiscommandtoretrieveashortdescriptionoftheASCIIcommand-lineinterface.
WheninvokingthiscommandwiththeOverviewargument,thereceiverreturnsthelistof
allsupportedset-,get-andexe-commands. ThelstCommandHelpcommandcanalsobe
calledwithanysupportedset-,get-orexe-command(thefullnameorthemnemonic)as
argument.
Thereplytothiscommandisfree-formattedandsubjecttochangeinfutureversionsofthe
receiver’s software. This command is designed to be used by human users. When building
softwareapplications,itisrecommendedtousetheformallstMIBDescription.
Examples
| COM1>     | help, Overview | <CR> |     |     |     |
| --------- | -------------- | ---- | --- | --- | --- |
| $R; help, | Overview       |      |     |     |     |
| $-- BLOCK | 1 /            | 0    |     |     |     |
MENU: communication
| GROUP: | ioSelection  |     |     |     |     |
| ------ | ------------ | --- | --- | --- | --- |
| sdio,  | setDataInOut |     |     |     |     |
| gdio,  | getDataInOut |     |     |     |     |
...
COM1>
| COM1>     | help, getReceiverCapabilities |               |                            | <CR> |     |
| --------- | ----------------------------- | ------------- | -------------------------- | ---- | --- |
| $R; help, | getReceiverCapabilities       |               |                            |      |     |
| ... Here  | comes                         | a description | of getReceiverCapabilities |      | ... |
COM1>
| COM1>     | help, grc | <CR>          |                            |     |     |
| --------- | --------- | ------------- | -------------------------- | --- | --- |
| $R; help, | grc       |               |                            |     |     |
| ... Here  | comes     | a description | of getReceiverCapabilities |     | ... |
COM1>
68

3CommandLineReference
lcf lstConfigFile File
Current
Boot
RxDefault
User1
User2
Use this command to list the contents of a configuration file. A configuration file contains
thelistofusercommandsneededtobringthereceiverfromfactorydefaulttoacertainnon-
defaultconfiguration.
Thefollowingconfigurationfilesareavailable:
| File    |     | Description                             |                |
| ------- | --- | --------------------------------------- | -------------- |
| Current |     | Thecurrentconfiguration.                |                |
| Boot    |     | Theconfigurationthatisloadedatboottime, | afterapowercy- |
cleorafterahardreset(seealsotheexeResetReceivercom-
mand).
| RxDefault |     | Thedefaultconfiguration.    |     |
| --------- | --- | --------------------------- | --- |
| User1     |     | Auser-definedconfiguration. |     |
| User2     |     | Auser-definedconfiguration. |     |
SeealsotherelatedexeCopyConfigFilecommandtolearnhowtomanageconfiguration
files.
Example
| COM1> smp,           | TestMarker | <CR>         |     |
| -------------------- | ---------- | ------------ | --- |
| $R: smp,             | TestMarker |              |     |
| MarkerParameters,    |            | "TestMarker" |     |
| COM1> lcf,           | Current    | <CR>         |     |
| $R; lcf,             | Current    |              |     |
| $-- BLOCK            | 1 / 1      |              |     |
| setMarkerParameters, |            | "TestMarker" |     |
COM1>
69

3CommandLineReference
| eccf exeCopyConfigFile |     | Source |     | Target |     |     |
| ---------------------- | --- | ------ | --- | ------ | --- | --- |
gccf getCopyConfigFile
|     |     | Current | Current |     |     |     |
| --- | --- | ------- | ------- | --- | --- | --- |
|     |     | Boot    | Boot    |     |     |     |
|     |     | User1   | User1   |     |     |     |
|     |     | User2   | User2   |     |     |     |
RxDefault
RxControl:File>CopyConfiguration
Use this command to manage the configuration files. See the lstConfigFile command
foradescriptionofthedifferentconfigurationfiles.
Withthiscommand,theusercancopyconfigurationsfilesintootherconfigurationfiles. For
instance,copyingtheCurrentfileintotheBootfilemakesthatthereceiverwillalwaysboot
inthecurrentconfiguration.
Examples
TosavethecurrentconfigurationintheBootfile,use:
|     | COM1>           | eccf, | Current, |          | Boot | <CR> |
| --- | --------------- | ----- | -------- | -------- | ---- | ---- |
|     | $R: eccf,       |       | Current, |          | Boot |      |
|     | CopyConfigFile, |       |          | Current, |      | Boot |
COM1>
ToloadtheconfigurationstoredinUser1,use:
|     | COM1>           | eccf, | User1, |         | Current | <CR>    |
| --- | --------------- | ----- | ------ | ------- | ------- | ------- |
|     | $R: eccf,       |       | User1, | Current |         |         |
|     | CopyConfigFile, |       |        | User1,  |         | Current |
COM1>
70

3CommandLineReference
seth setEthernetMode Enable
geth getEthernetMode
off
on
RxControl:Communication>NetworkSettings>General
UsethiscommandtoturntheEthernetinterfaceonoroff.
Before turning Ethernet off, make sure that the receiver will still be accessible through an-
otherinterface(serial,USB,...). Thisisespeciallyimportantforremotereceivers. Itwillnotbe
possible to access the receiver over Ethernet after invoking the setEthernetMode, off
command.
Example
COM1> seth, on<CR>
$R: seth, on
EthernetMode, on
COM1>
71

3CommandLineReference
| efup exeFTPUpgrade |     | Server(32) | Path(64) | Login(12) | Password(24) |     |     |
| ------------------ | --- | ---------- | -------- | --------- | ------------ | --- | --- |
gfup getFTPUpgrade
anonymous
RxControl:File>UpgradeReceiverusingFTP
UsethiscommandtoupgradethereceiverbyfetchingtheupgradefilefromanFTPserver.
The arguments specify the FTP server, the path to the upgrade file (.SUF format), and the
loginandpasswordtouse.
Thisprocedurealwaysresetsthereceiver,eveniftheupgradefiledoesnotexist.
Before resetting, the receiver broadcasts a "$TE ResetReceiver" message to all active
communicationports,toinformallusersoftheimminentreset.
After a reset, the user may have to adapt the communication settings of his/her terminal
programastheymayberesettotheirdefaultvalues.
Example
|     | COM1>       | efup, | myftp.com,   |           | /tst.suf,   | user, | password<CR> |
| --- | ----------- | ----- | ------------ | --------- | ----------- | ----- | ------------ |
|     | $R:         | efup, | myftp.com,   | /tst.suf, |             | user, | password     |
|     | FTPUpgrade, |       | "myftp.com", |           | "/tst.suf", |       | "user",      |
"I301I5B8DG8E7QTT6RZT7IQ"
STOP>
|     | $TE | ResetReceiver |     | Upgrade |     |     |     |
| --- | --- | ------------- | --- | ------- | --- | --- | --- |
STOP>
72

3CommandLineReference
| sgpf setGPIOFunctionality |     | GPPin Mode  | Input | Output    |     |
| ------------------------- | --- | ----------- | ----- | --------- | --- |
| ggpf getGPIOFunctionality |     | GPPin       |       |           |     |
|                           |     | +GP1 Output | none  | LevelLow  |     |
|                           |     | +GP2        |       | LevelHigh |     |
all
RxControl:Navigation>ReceiverOperation>GPIO
Usethesecommandstodefine/inquirethefunctionalityassignedtoeveryGPIOpin.
Currently,onlytheoutputpins(GPx)canbecontrolledbythiscommand,andtheModeand
arguments can only take the values and respectively. The argument
|     | Input |     |     | Output | none |
| --- | ----- | --- | --- | ------ | ---- |
setstheelectricalleveltobeappliedtothepinspecifiedinGPPin.
Output
In housed products, the number of GPIO pins configurable by this command is larger than
thenumberofGPIOpinsavailabletotheuser. Theextrapinsareusedforinternalpurposes,
andtheirsettingsshouldnotbemodified. PleaserefertotheHardwareManualortheUser
ManualofyourproducttocheckwhichGPIOpinsareavailable.
Example
TosetthesignalonGP2toalogical1,use:
|     | COM1>              | sgpf, GP2,   | Output, , LevelHigh |       | <CR>      |
| --- | ------------------ | ------------ | ------------------- | ----- | --------- |
|     | $R: sgpf,          | GP2, Output, | , LevelHigh         |       |           |
|     | GPIOFunctionality, |              | GP2, Output,        | none, | LevelHigh |
COM1>
73

3CommandLineReference
lif lstInternalFile File
Permissions
Identification
Debug
Error
SisError
DiffCorrError
SetupError
IPParameters
RxMessages
Usethiscommandtoretrievethecontentsofoneofthereceiverinternalfiles:
File Description
Permissions Listofpermittedoptionsinyourreceiver.
Identification Information about the different components being part of the
receiver(e.g. serialnumber,firmwareversion,etc.).
Debug Program flow information that can help support engineers to
debugcertainissues.
Error Lastinternalerrorreports.
SisError Lastdetectedsignal-in-spaceanomalies.
DiffCorrError Last detected anomalies in the incoming differential correction
streams.
SetupError Lastdetectedanomaliesinthereceiversetup.
IPParameters Hostname,MACandIPaddresses,DNSaddresses,netmaskand
gateway.
RxMessages Eventlogfromthereceiver.Thisisthelistoftherecenteventlog
messages.ThesemessagesarealsoavailableintheRxMessage
SBFblock.
Example
COM1> lif, Permissions <CR>
$R; lif, Permissions
---->
$-- BLOCK 1 / 1
... here follows the permission file ...
COM1>
74

3CommandLineReference
| slm setLEDMode | GPLED | GPLED2 |     |
| -------------- | ----- | ------ | --- |
glm getLEDMode
|     | DIFFCORLED | DIFFCORLED |     |
| --- | ---------- | ---------- | --- |
|     | PVTLED     | PVTLED     |     |
|     | TRACKLED   | TRACKLED   |     |
|     | LOGLED     | LOGLED     |     |
|     | RTKLED     | RTKLED     |     |
RxControl:Navigation>ReceiverOperation>GPIO
Usethiscommandtodefine/inquiretheblinkingmodeoftheGeneralPurposeLED(s).
ThedifferentLEDblinkingmodesaredescribedintheHardwareManualorintheUserMan-
ualofyourreceiver.
Example
|     | COM1> slm, | DIFFCORLED | <CR> |
| --- | ---------- | ---------- | ---- |
|     | $R: slm,   | DIFFCORLED |      |
|     | LEDMode,   | DIFFCORLED |      |
COM1>
75

3CommandLineReference
| lmd lstMIBDescription | File(255) |     |     |     |
| --------------------- | --------- | --- | --- | --- |
Overview
SBFTable
Use this command to retrieve the ASN.1-compliant syntax of the user command interface.
The name of the command refers to the MIB (Management Information Base), which holds
thewholereceiverconfiguration. Thereisaone-to-onerelationshipbetweentheformalMIB
descriptionandtheASCIIcommand-lineinterfaceforallexe-,get-andset-commands.
WhenthevalueOverviewisused,thegeneralsyntaxoftheinterfaceisreturned. Withthe
valueSBFTable,thereceiverwilloutputthelistofsupportedSBFblocksandwhetherthey
canbeoutputatauser-selectablerateornot.ThelstMIBDescriptioncommandcanalso
becalledwitheverysupportedset-,get-orexe-command(thefullnameorthemnemonic)
asargument.
Noformaldescriptionofthelst-commandscanberetrievedwithlstMIBDescription.
Examples
| COM1>    | lmd, Overview | <CR>    |         |            |
| -------- | ------------- | ------- | ------- | ---------- |
| $R; lmd, | Overview      |         |         |            |
| ... Here | comes the     | generic | command | syntax ... |
COM1>
| COM1>    | lmd, grc | <CR> |     |     |
| -------- | -------- | ---- | --- | --- |
| $R; lmd, | grc      |      |     |     |
... Here comes the description of getReceiverCapabilities ...
COM1>
76

3CommandLineReference
grc getReceiverCapabilities
RxControl:Help>ReceiverInterface>PermittedCapabilities
Usethiscommandtoretrievetheso-called"capabilities"ofyourreceiver. Thefirstreturned
valueisthelistofsupportedantenna(s),followedbythelistofsupportedsignals,thelistof
availablecommunicationportsandthelistofenabledfeatures.
Thethreevaluesattheendofthereplylinecorrespondtothedefaultmeasurementinterval,
the default PVT interval and the default integrated INS/GNSS interval respectively. This is
the interval at which the corresponding SBF blocks are output when the OnChange rate is
selectedwiththesetSBFOutputcommand. Thesevaluesareexpressedinmilliseconds.
Eachoftheabove-mentionedlistscontainoneormoreoftheelementsinthetablesbelow.
Antennas Description
Main Thereceiver’smainantenna.
Signals Description
GPSL1CA GPSL1C/Asignal.
GPSL1PY GPSL1P(Y)signal.
GPSL2PY GPSL2P(Y)signal.
GPSL2C GPSL2Csignal.
GPSL5 GPSL5signal.
GLOL1CA GLONASSL1C/Asignal.
GLOL2P GLONASSL2Psignal.
GLOL2CA GLONASSL2C/Asignal.
GLOL3 GLONASSL3signal.
GALL1BC GalileoL1BCsignal.
GALE6BC GalileoE6BCsignal.
GALE5a GalileoE5asignal.
GALE5b GalileoE5bsignal.
GALE5 GalileoE5AltBOCsignal.
GEOL1 SBASL1C/Asignal.
GEOL5 SBASL5signal.
BDSB1I BeiDouB1Isignal.
BDSB2I BeiDouB2Isignal.
BDSB3I BeiDouB3Isignal.
BDSB1C BeiDouB1Csignal.
BDSB2a BeiDouB2asignal.
BDSB2b BeiDouB2bsignal.
QZSL1CA QZSSL1C/Asignal.
77

3CommandLineReference
Signals(Continued) Description
QZSL2C QZSSL2Csignal.
QZSL5 QZSSL5signal.
QZSL1CB QZSSL1C/Bsignal.
LBAND MSSL-Bandsignal.
NAVICL5 NavIC/IRNSSL5signal.
ComPorts Description
COM1 Serialport1.
COM2 Serialport2.
COM3 Serialport3.
COM4 Serialport4.
USB1 USB-devicevirtualserialport1.
USB2 USB-devicevirtualserialport2.
IP10 TCP/IPport1.
IP11 TCP/IPport2.
IP12 TCP/IPport3.
IP13 TCP/IPport4.
IP14 TCP/IPport5.
IP15 TCP/IPport6.
IP16 TCP/IPport7.
IP17 TCP/IPport8.
NTR1 NTRIPport1.
NTR2 NTRIPport2.
NTR3 NTRIPport3.
NTR4 NTRIPport4.
IPS1 IPServerport1.
IPS2 IPServerport2.
IPS3 IPServerport3.
IPS4 IPServerport4.
IPS5 IPServerport5.
IPR1 IPReceiveport1.
IPR2 IPReceiveport2.
IPR3 IPReceiveport3.
IPR4 IPReceiveport4.
IPR5 IPReceiveport5.
78

3CommandLineReference
| Capabilities |     | Description                               |
| ------------ | --- | ----------------------------------------- |
| SBAS         |     | PositioningwithSBAScorrections.           |
| DGNSSRover   |     | PositioningwithDGNSScorrections.          |
| DGNSSBase    |     | GenerationofDGNSScorrections.             |
| RTKRover     |     | PositioningwithRTKcorrections.            |
| RTKBase      |     | GenerationofRTKcorrections.               |
| RTCMv23      |     | Generation/decodingofRTCMv2.3corrections. |
Generation/decodingofRTCMv3.xcorrections.
RTCMv3x
| CMRv20   |     | Generation/decodingofCMRv2.0corrections.         |
| -------- | --- | ------------------------------------------------ |
| TimeSync |     | InternalclocksynchronisationtoexternalPPSsignal. |
GenerationofxPPSoutputsignal.
xPPSOutput
| TimedEvent      |     | Accuratetimemarkofeventsignals. |
| --------------- | --- | ------------------------------- |
| InternalLogging |     | Internallogging.                |
A-PosterioriMultipathEstimator.
APME
| RAIM       |     | ReceiverAutonomousIntegrityMonitoring. |
| ---------- | --- | -------------------------------------- |
| MovingBase |     | UsageofMovingBase.                     |
| MeasAv     |     | Measurementavailability.               |
| IM         |     | Interferencemitigation.                |
Externalfrequencyinput.
FreqSync
| LBAS2 |     | LBAS2fromFugro. |
| ----- | --- | --------------- |
Example
| COM1> grc | <CR> |     |
| --------- | ---- | --- |
$R: grc
ReceiverCapabilities, Main, GPSL1CA+GEOL1, COM1+COM2+COM3+COM4+
USB1+USB2,
| APME+SBAS, | 100, 100, | 100 |
| ---------- | --------- | --- |
COM1>
79

3CommandLineReference
gri getReceiverInterface Item
+RxName
+
SNMPLanguage
+SNMPVersion
all
RxControl:Help>ReceiverInterface>InterfaceVersion
Use this command to retrieve the version of the receiver command-line interface. The
reply to this command is a subset of the reply returned by the lstInternalFile,
Identificationcommand.
Example
COM1> gri <CR>
$R: gri
ReceiverInterface, RxName, AsteRx1
ReceiverInterface, SNMPLanguage, English
ReceiverInterface, SNMPVersion, 20060308
COM1>
80

3CommandLineReference
| era exeRegisteredApplications | Cd Application(12) |     |
| ----------------------------- | ------------------ | --- |
| gra getRegisteredApplications | Cd                 |     |
+COM1 Unknown
+COM2
+COM3
+COM4
+USB1
+USB2
+IP10...IP17
all
RxControl:Communication>Registration
Usethesecommandstodefine/inquirethenameoftheapplicationthatiscurrentlyusinga
givenconnectiondescriptor(Cd-see1.1.5).
Registeringanapplicationnameforaconnectiondoesnotaffectthereceiveroperation,and
isdoneonavoluntarybasis. Applicationregistrationcanbeusefultodevelopersofexternal
applications when more than one application is to communicate with the receiver concur-
rently. Whetherornotthiscommandisused,andthewayitisusedisuptothedevelopers
ofexternalapplications.
Example
| COM1> era,              | com1, MyApp | <CR>            |
| ----------------------- | ----------- | --------------- |
| $R: era,                | com1, MyApp |                 |
| RegisteredApplications, |             | COM1, "MyApp"   |
| RegisteredApplications, |             | COM2, "Unknown" |
| RegisteredApplications, |             | COM3, "Unknown" |
| RegisteredApplications, |             | USB1, "Unknown" |
| RegisteredApplications, |             | USB2, "Unknown" |
COM1>
81

3CommandLineReference
| erst exeResetReceiver | Level | EraseMemory |     |     |     |     |     |     |     |     |
| --------------------- | ----- | ----------- | --- | --- | --- | --- | --- | --- | --- | --- |
grst getResetReceiver
|     | Soft    | none     |     |     |     |     |     |     |     |     |
| --- | ------- | -------- | --- | --- | --- | --- | --- | --- | --- | --- |
|     | Hard    | +Config  |     |     |     |     |     |     |     |     |
|     | Upgrade | +PVTData |     |     |     |     |     |     |     |     |
+SatData
+
HTTPSCertificate
+SISAuthData
all
RxControl:File>ResetReceiver
Usethiscommandtoresetthereceiverandtoerasesomepreviouslystoreddata. Thefirst
argumentspecifieswhichlevelofresetyouwanttoexecute:
Level Description
Soft This is a reset of the receiver’s firmware. After a few seconds,
|     |     |     | the receiver | will restart | operating |         | in     | the same     | configuration | as       |
| --- | --- | --- | ------------ | ------------ | --------- | ------- | ------ | ------------ | ------------- | -------- |
|     |     |     | before       | the command  | was       | issued, | unless | the "Config" |               | value is |
specifiedinthesecondargument.
Thisissimilartoapoweroff/onsequence.Afterhardwarereset,
Hard
thereceiverwillusetheconfigurationsavedinthebootconfig-
urationfile.
Upgrade Set the receiver into upgrade mode. After a few seconds, the
receiverisreadytoacceptanupgradefile(SUFformat)fromany
ofitsconnections.
Thesecondargumentspecifieswhichpartofthenon-volatilememoryshouldbeeraseddur-
ingthereset.ThefollowingtablecontainsthepossiblevaluesfortheEraseMemoryargument:
EraseMemory Description
Config The receiver’s configuration is reset to the factory default, with
thefollowingexceptions.
|     |     |     | The IP | settings | set | by  | the | setIPSettings |     | and |
| --- | --- | --- | ------ | -------- | --- | --- | --- | ------------- | --- | --- |
setIPPortSettingscommandskeeptheirvalue.
|     |     |     | The UHF | table set | by the | setUHFChannelTable |     |     | command | is  |
| --- | --- | --- | ------- | --------- | ------ | ------------------ | --- | --- | ------- | --- |
maintained.
|     |     |     | After reset, | the Current |                   | and | Boot | configuration | files | are     |
| --- | --- | --- | ------------ | ----------- | ----------------- | --- | ---- | ------------- | ----- | ------- |
|     |     |     | erased       | (see the    | exeCopyConfigFile |     |      | command),     |       | but the |
User1andUser2configurationfilesarekeptunchanged.
PVTData ThelatestcomputedPVTdatastoredinnon-volatilememoryis
erased.
SatData All satellite navigation data (ephemeris, almanac, ionosphere
|     |     |     | parameters,UTC,...) |     | storedinnon-volatilememoryiserased. |     |     |     |     |     |
| --- | --- | --- | ------------------- | --- | ----------------------------------- | --- | --- | --- | --- | --- |
HTTPSCertificate Remove current HTTPS certificate. It will be replaced by a self-
signedcertificateatboot.
82

3CommandLineReference
| EraseMemory(Continued) |     | Description |
| ---------------------- | --- | ----------- |
RemovestoredOSNMAdata(PKR-PublicKeys,floatingKROOT)
SISAuthData
Before resetting, the receiver broadcasts a "$TE ResetReceiver" message to all active
communicationports,toinformallusersoftheimminentreset.
After a reset, the user may have to adapt the communication settings of his/her terminal
programastheymayberesettotheirdefaultvalues.
Example
| COM1> erst,    | soft, none | <CR> |
| -------------- | ---------- | ---- |
| $R: erst,      | soft, none |      |
| ResetReceiver, | Soft,      | none |
STOP>
| $TE ResetReceiver | Soft |     |
| ----------------- | ---- | --- |
STOP>
83

3CommandLineReference
suia setUSBInternetAccess Enable
guia getUSBInternetAccess
off
on
RxControl:Communication>NetworkSettings>General
UsethiscommandtoenableordisableoutgoingnetworkaccessoverUSB.
Ifenabled,thereceiverwillattempttoobtainanIPaddressviaDHCPovertheUSBconnec-
tion.ItwillthenbeabletoaccesstheInternetthroughthatconnection,allowing,forexample,
tocommunicatewithaNTRIPserver. NotethatthisrequiresthatInternetsharingisenabled
onthecomputerattachedtothereceiver.
The IP address assigned to the receiver can be retrieved from the lstInternalFile,
IPParameterscommand.
Seealsosection1.1.3.2.
Example
COM1> suia, on<CR>
$R: suia, on
USBInternetAccess, on
COM1>
84

3CommandLineReference
| 3.2.2 | Standby | and Sleep | Configuration |
| ----- | ------- | --------- | ------------- |
epwm exePowerMode Mode
gpwm getPowerMode
StandBy
RxControl:File>PowerMode>ShutDown
Usethiscommandtosetthereceiverinsleeporstandbymode,inwhichitconsumesonlya
fractionofitsnormaloperationalpower.
Wheninstandbymode,thereceivercanbeawokenbysendingtheappropriatesignaltoone
ofitsinputpins(seethereceiverHardwareManualorUserManualfordetails).
Uponwakingup,thereceiverappliestheconfigurationthatisstoredinthebootconfiguration
file(seethelstConfigFilecommand).
Beforeenteringstandbymode,thereceiverbroadcastsa"$TE PowerMode"messagetoall
activecommunicationports,toinformallusersoftheimminenthalt.
Example
| COM1>      | epwm, Standby | <CR> |     |
| ---------- | ------------- | ---- | --- |
| $R: epwm,  | Standby       |      |     |
| PowerMode, | StandBy       |      |     |
STOP>
| $TE PowerMode | Standby |     |     |
| ------------- | ------- | --- | --- |
STOP>
85

3CommandLineReference
| 3.2.3 User | Management |     |
| ---------- | ---------- | --- |
lcu lstCurrentUser
Usethiscommandtocheckwhichuseriscurrentlyloggedinonthisport,ifany. Seealsothe
logincommand.
Example
lcu <CR>
COM1>
$R! lstCurrentUser
| Not logged   | in.          |      |
| ------------ | ------------ | ---- |
| COM1> login, | admin, admin | <CR> |
$R! LogIn
| User admin | logged in. |     |
| ---------- | ---------- | --- |
| COM1> lcu  | <CR>       |     |
$R! lstCurrentUser
| Logged in | as admin. |     |
| --------- | --------- | --- |
COM1>
86

3CommandLineReference
| sdal setDefaultAccessLevel |     | Web FileTransfer | Ip  | Com Usb |     |
| -------------------------- | --- | ---------------- | --- | ------- | --- |
gdal getDefaultAccessLevel
|     |     | none none     | none   | none none     |     |
| --- | --- | ------------- | ------ | ------------- | --- |
|     |     | Viewer Viewer | Viewer | Viewer Viewer |     |
|     |     | User User     | User   | User User     |     |
RxControl:File>UserManagement
Thiscommanddefineswhatananonymoususerisauthorizedtodowhenconnectedtothe
receiver. Ananonymoususerisonewhohasnotloggedinwiththelogincommand.
Theanonymousauthorizationlevelcanbesetindependentlyforthedifferentinterfaces.
ForallargumentsexceptFileTransfer,settingtheauthorizationleveltoUsergrantsfullcon-
trol of the receiver to the anonymous user connected through the corresponding connec-
tion. The level allows the anonymous user to view the receiver configuration with-
Viewer
out changing it (i.e. to only issue get-commands). none prevents anonymous users from
viewingorchangingtheconfiguration.
FortheFileTransferargument,Viewermeansthattheanonymoususerisallowedtodown-
loadlogfilesfromthereceiverusingFTP,butnottodeletethem.Usermeansthattheanony-
moususercanbothdownloadanddeletefiles,andnonedisablesanonymousaccesses.
Toperformactionsnotallowedtoanonymoususers,youfirstneedtoauthenticateyourself
byenteringaUserNameandPasswordthroughthelogincommand.
SeealsothecommandssetUserAccessLeveltolearnhowtodefineuseraccounts.
Thiscommanddoesnotchangethestatusofexistingconnections. Forexample,forComor
Usbconnections,itwillonlytakeeffectafterareset.
Example
|     | COM1>               | sdal, none, | none, none, | none, none<CR> |      |
| --- | ------------------- | ----------- | ----------- | -------------- | ---- |
|     | $R: sdal,           | none, none, | none, none, | none           |      |
|     | DefaultAccessLevel, |             | none, none, | none, none,    | none |
COM1>
87

3CommandLineReference
| login LogIn | UserName(16) | Password(32) |     |     |
| ----------- | ------------ | ------------ | --- | --- |
Usethiscommandtoauthenticateyourself. Wheninitiallyconnectingtothereceiver,auser
is considered "anonymous". The level of control granted to anonymous users is defined by
thecommandsetDefaultAccessLevel.
To perform actions not allowed to anonymous users, you need to authenticate yourself by
enteringaUserNameandPasswordthroughthelogincommand.
Thelistofusernamesandpasswordsandtheirrespectiveaccesslevelcanbemanagedwith
the setUserAccessLevel command. Login fails if the provided or is
UserName Password
notinthatlist.
The command returns to unauthenticated (anonymous) access. The
logout
lstCurrentUser command can be invoked to find out which user is logged in on
thecurrentport.
Itisnotnecessarytologoutbeforelogginginasadifferentuser.
Examples
Tologinasuser"admin"withpassword"admin",use
|     | COM1> login, | admin, | admin <CR> |     |
| --- | ------------ | ------ | ---------- | --- |
$R! LogIn
|     | User admin | logged | in. |     |
| --- | ---------- | ------ | --- | --- |
COM1>
Logginginwithawrongusernameorpasswordgivesanerror:
|     | COM1> login, | foo,           | foo <CR>     |     |
| --- | ------------ | -------------- | ------------ | --- |
|     | $R? LogIn:   | Wrong username | or password! |     |
COM1>
Iftheuserdoesnothavesufficientaccessright,somecommandsmaygiveanerror:
|     | COM1> sso,     | Stream1, | COM1, MeasEpoch, | sec1 <CR> |
| --- | -------------- | -------- | ---------------- | --------- |
|     | $R? SBFOutput: | Not      | authorized!      |           |
COM1>
88

3CommandLineReference
logout LogOut
Usethiscommandtoreturntoanonymousaccess. Itisthereverseof login.
Example
Thefollowingsequenceofcommandslogsinasuser"admin"withpassword"admin",recon-
figuresSBFoutput,andlogsoutagain:
| COM1> | login, | admin, | admin | <CR> |     |
| ----- | ------ | ------ | ----- | ---- | --- |
$R! LogIn
| User       | admin    | logged   | in.   |               |           |
| ---------- | -------- | -------- | ----- | ------------- | --------- |
| COM1>      | sso,     | Stream1, | COM1, | PVTCartesian, | sec1 <CR> |
| $R: sso,   | Stream1, |          | COM1, | PVTCartesian, | sec1      |
| SBFOutput, |          | Stream1, | COM1, | PVTCartesian, | sec1      |
| COM1>      | logout   | <CR>     |       |               |           |
$R! LogOut
| User | admin | logged | out. |     |     |
| ---- | ----- | ------ | ---- | --- | --- |
COM1>
89

3CommandLineReference
sual setUserAccessLevel UserID UserName(16) Password(32) UserLevel SSHKey(232)
gual getUserAccessLevel UserID
+User1...User8 Viewer
all User
RxControl:File>UserManagement
Use these commands to manage the user accounts and their access rights on the receiver.
Uptoeightuseraccountscanbedefined(User1toUser8).
EachuserisidentifiedwithaUserNameandPassword,andhasacertainlevelofacces(User-
Level). If UserLevel is User, the user hasfull control of the receiver. If it is Viewer, theuser
canonlyissueget-commands.
TheSSHKey argumentcanbeusedtoassociateanSSHpublickeytoauser. ECDSA,Ed25519
and RSA PEM-encoded (base64) public keys conforming to RFC 4716 are supported. The
number of bits in the key must be such that the corresponding base64 public key does not
exceed 232 characters. RSA keys need to be at least 1024 bits long. Whenever possible,
ECDSAorEd25519keysarerecommendedforenhancedsecurity.
When an SSH key is defined with the SSHKey argument, a user can download log files using
SFTPorrsyncwithouttheneedforenteringapassword,providedthematchingprivatekey
isknownbythekeyagentrunningonhismachine.
Todeleteanuseraccount,usetheemptystring""asUserNameandPassword.
Note that the receiver encrypts the password so that it cannot be read back with the com-
mandgetUserAccessLevel.
Example
COM1> sual, User3, Mildred, mypwd, Viewer, AAAAE2VjZH ...
a9YSdPMw==<CR>
$R: sual, User3, Mildred, mypwd, Viewer, AAAAE2VjZH ... a9YSdPMw==
UserAccessLevel, User3, Mildred, mypwd, Viewer, AAAAE2VjZH ...
a9YSdPMw==
COM1>
90

3CommandLineReference
3.2.4 Tracking and Measurement Generation
scco setCalibCommonDelay CommonDelay
gcco getCalibCommonDelay
-10000.000
...0.000
...10000.000
ns
RxControl:Navigation>AdvancedUserSettings>DelayCalibration
setCalibCommonDelay and setCalibSignalDelay are expert-level commands that
canbeusedtocompensatepseudorangesforsignaldelaysinthereceptionchain(antenna,
cable,amplifiers,receiverfrontend,...).
setCalibCommonDelay sets a common delay affecting all GNSS signals and
setCalibSignalDelay sets additional signal-specific delays. The partitioning of de-
lays between the two commands is at the user’s discretion. The common delay could for
examplerepresenttheaveragedelayofallsignals,andthesignal-specificdelaywouldthen
containtheper-signaldeviationfromtheaverage.
Thedelaysarecompensatedatthesource,whengeneratingthepseudoranges. Allpseudo-
rangesoutputbythereceiverandusedinternallyarecorrectedforthesumofthecommon
andthesignal-specificdelays.
Providing non-zero delays primarily affects the receiver time determination (receiver clock
bias and PPS generation). In particular, setting CommonDelay to X nanoseconds will cause
the PPS pulse to come X nanoseconds earlier. Note that the same effect can be obtained
with the Delay argument of the setPPSParameters command. The difference is that the
lattercommandonlymovesthePPSpulsewithoutaffectingthepseudoranges.
Using these commands is completely optional. They should only be used by expert users
whounderstandtheconsequencesofmodifyingthedefaultvalues.Providingincorrectdelay
valuescansignificantlydegradetheperformanceofthereceiver.
Example
COM1> scco, 65.4<CR>
$R: scco, 65.4
CalibCommonDelay, 65.400
COM1>
91

3CommandLineReference
scsi setCalibSignalDelay Signal SignalDelay
gcsi getCalibSignalDelay Signal
+GPSL1CA -1000.000
...0.000
+GPSL1PY
...1000.000
+GPSL2PY ns
+GPSL2C
+GPSL5
+GLOL1CA
+GLOL2P
+GLOL2CA
+GLOL3
+GALL1BC
+GALE6BC
+GALE5a
+GALE5b
+GALE5
+GEOL1
+GEOL5
+BDSB1I
+BDSB2I
+BDSB3I
+BDSB1C
+BDSB2a
+BDSB2b
+QZSL1CA
+QZSL2C
+QZSL5
+QZSL1CB
+NAVICL5
all
RxControl:Navigation>AdvancedUserSettings>DelayCalibration
setCalibSignalDelay and setCalibCommonDelay are expert-level commands that
canbeusedtocompensatepseudorangesforsignaldelaysinthereceptionchain(antenna,
cable,amplifiers,receiverfrontend,...).
RefertothesetCalibCommonDelaycommandforthecommanddescription.
Using these commands is completely optional. They should only be used by expert users
whounderstandtheconsequencesofmodifyingthedefaultvalues.Providingincorrectdelay
valuescansignificantlydegradetheperformanceofthereceiver.
Example
COM1> scsi, GPSL5+GALE5a, -2.56<CR>
$R: scsi, GPSL5+GALE5a, -2.56
CalibSignalDelay, GPSL5+GALE5a, -2.560
COM1>
92

3CommandLineReference
| sca setChannelAllocation |     | Channel Satellite | Search | Doppler    | Window         |
| ------------------------ | --- | ----------------- | ------ | ---------- | -------------- |
| gca getChannelAllocation |     | Channel           |        |            |                |
|                          |     | +Ch01...Ch60 auto | auto   | -50000     | ...01 ...16000 |
|                          |     |                   |        | ...50000Hz | ...100000Hz    |
|                          |     | all G01...G32     | manual |            |                |
F01...F14
E01...E36
S120...S158
C01...C63
J01...J07
I01...I14
RxControl:Navigation>AdvancedUserSettings>ChannelAllocation
Usethesecommandstodefine/inquirethesatellite-to-channelallocationofthereceiver.
TheactionofthesetChannelAllocationcommandistoforcetheallocationofapartic-
ularsatelliteonthesetofchannelsidentifiedwiththeChannelargument,therebyoverruling
the automatic channel allocation performed by the receiver. It is possible to allocate the
same satellite to more than one channel. If you assign a satellite to a given channel, any
otherchannelthatwasautomaticallyallocatedtothesamesatellitewillbestoppedandwill
bereallocated.
The values Gxx, Exx, Fxx, Cxx, Ixx, Jxx and Sxxx for the Satellite argument represent
GPS, Galileo, GLONASS, BeiDou, NavIC/IRNSS, QZSS and SBAS satellites respectively. For
GLONASS, the frequency number (with an offset of 8) should be provided, and not the slot
number (hence the "F"). Setting the Satellite argument to auto brings the channel back in
auto-allocationmode.
TheusercanspecifytheDopplerwindowinwhichthereceiverhastosearchforthesatellite.
ThisisdonebysettingtheSearchargumenttomanual. Inthatcase,theDopplerandWindow
argumentscanbeprovided:thereceiverwillsearchforthesignalwithinanintervalofWindow
HzcentredonDopplerHz. ThevaluetobeprovidedintheDopplerargumentistheexpected
Doppler at the GPS L1 carrier frequency (1575.42MHz). This value includes the geometric
Doppler and the receiver and satellite frequency biases. Specifying a Doppler window can
speedupthesearchprocessinsomecircumstances. Asatellitealreadyintrackingthatfalls
outsideoftheprescribedwindowwillremainintracking.
If is set to auto, the receiver applies its usual search procedure, as it would do for
Search
auto-allocatedsatellites,andtheDoppler andWindow argumentsareignored.
Be aware that this command may disturb the normal operation of the receiver and is in-
tendedonlyforexpert-levelusers.
Note that, when manually allocating a large number of channels to a single constellation,
it is possible that some channels are left idle if the receiver does not have enough tracking
hardwareofthetyperequiredfortheselectedconstellation.
Examples
|     | COM1>              | sca, Ch05, | G01 <CR>   |       |          |
| --- | ------------------ | ---------- | ---------- | ----- | -------- |
|     | $R: sca,           | Ch05, G01  |            |       |          |
|     | ChannelAllocation, |            | Ch05, G01, | auto, | 0, 16000 |
COM1>
|     | COM1>    | gca, Ch05 <CR> |     |     |     |
| --- | -------- | -------------- | --- | --- | --- |
|     | $R: gca, | Ch05           |     |     |     |
93

3CommandLineReference
| ChannelAllocation, | Ch05, G01, | auto, | 0, 16000 |
| ------------------ | ---------- | ----- | -------- |
COM1>
94

3CommandLineReference
scm setCN0Mask Signal Mask
gcm getCN0Mask Signal
+GPSL1CA 0...10...60dB-
Hz
+Reserved1
+Reserved2
+GPSL2C
+GPSL5
+GLOL1CA
+GLOL2P
+GLOL2CA
+GLOL3
+GALL1BC
+GALE6BC
+GALE5a
+GALE5b
+GALE5
+GEOL1
+GEOL5
+BDSB1I
+BDSB2I
+BDSB3I
+BDSB1C
+BDSB2a
+BDSB2b
+QZSL1CA
+QZSL2C
+QZSL5
+QZSL1CB
+NAVICL5
all
RxControl:Navigation>ReceiverOperation>Masks
Usethesecommandstodefine/inquirethecarrier-to-noiseratiomaskforthegenerationof
measurements.Thereceiverdoesnotgeneratemeasurementsforthosesignalsofwhichthe
C/N isunderthespecifiedmask,anddoesnotincludethesesignalsinthePVTcomputation.
0
However, it continues to track these signals and to decode and use the navigation data as
longaspossible,regardlessoftheC/N mask.
0
Themaskcanbesetindependentlyforeachofthesignaltypessupportedbythereceiver,ex-
ceptfortheGPSP-code,ofwhichthemaskisfixedat1dB-Hz(thisisbecauseofthecodeless
trackingschemeneededforGPSP-code).
Examples
COM1> scm, GEOL1, 30 <CR>
$R: scm, GEOL1, 30
CN0Mask, GEOL1, 30
COM1>
COM1> gcm, GEOL1 <CR>
$R: gcm, GEOL1
CN0Mask, GEOL1, 30
COM1>
95

3CommandLineReference
| smm setMultipathMitigation Code | Carrier |     |
| ------------------------------- | ------- | --- |
gmm getMultipathMitigation
off off
on on
RxControl:Navigation>ReceiverOperation>TrackingandMeasurements>Multipath
Usethesecommandstodefine/inquirewhethermultipathmitigationisenabledornot.
The arguments Code and Carrier enable or disable the A-Posteriori Multipath Estimator
(APME) for the code and carrier phase measurements respectively. APME is a technique by
which the receiver continuously estimates the multipath error and corrects the measure-
mentsaccordingly.
Thismultipathestimationprocessslightlyincreasesthethermalnoiseonthepseudoranges.
However,thisincreaseismorethancompensatedbythedramaticdecreaseofthemultipath
noise.
Examples
| COM1> smm,           | on, off | <CR>    |
| -------------------- | ------- | ------- |
| $R: smm,             | on, off |         |
| MultipathMitigation, |         | on, off |
COM1>
| COM1> gmm | <CR> |     |
| --------- | ---- | --- |
$R: gmm
| MultipathMitigation, |     | on, off |
| -------------------- | --- | ------- |
COM1>
96

3CommandLineReference
sst setSatelliteTracking Satellite
gst getSatelliteTracking
none
+G01...G32
+R01...R30
+E01...E36
+S120...S158
+C01...C63
+J01...J07
+I01...I14
+GPS
+GLONASS
+GALILEO
+SBAS
+BEIDOU
+QZSS
+NAVIC
all
RxControl:Navigation>AdvancedUserSettings>Tracking>SatelliteTracking
Usethesecommandstodefine/inquirewhichsatellitesareallowedtobetrackedbythere-
ceiver. Itispossibletoenableordisableasinglesatellite(e.g. G01forGPSPRN1),orawhole
constellation. Gxx, Exx, Rxx, Cxx, Ixx, Jxx and Sxxx refer to a GPS, Galileo, GLONASS,
BeiDou,NavIC/IRNSS,QZSSorSBASsatelliterespectively. GLONASSsatellitesmustberefer-
encedbytheirslotnumberinthiscommand.
Forasatellitetobeeffectivelytrackedbythereceiver,makesurethatatleastoneofitssignals
isenabledinthesetSignalTrackingcommand.
A satellite which is disabled by this command is not considered anymore in the automatic
channelallocationmechanism,butitcanstillbeforcedtoagivenchannel,andtracked,using
thesetChannelAllocationcommand.
Tracking a satellite does not automatically mean that the satellite will be included in the
PVT computation. The inclusion of a satellite in the PVT computation is controlled by the
setSatelliteUsagecommand.
Examples
ToonlyenablethetrackingofGPSsatellites,use:
COM1> sst, GPS <CR>
$R: sst, GPS
SatelliteTracking, G01+G02+G03+G04+G05+G06+G07+G08+G09+G10+G11
+G12+G13+G14+G15+G16+G17+G18+G19+G20+G21+G22+G23+G24+G25+G26+G27
+G28+G29+G30+G31+G32
COM1>
ToaddallSBASsatellitesinthelistofsatellitestobetracked,use:
COM1> sst, +SBAS <CR>
$R: sst, +SBAS
SatelliteTracking, G01+G02+G03+G04+G05+G06+G07+G08+G09+G10+G11
+G12+G13+G14+G15+G16+G17+G18+G19+G20+G21+G22+G23+G24+G25+G26+G27
...
COM1>
97

3CommandLineReference
ToremoveSBASPRN120fromthelistofallowedsatellites,use:
COM1> sst, -S120 <CR>
$R: sst, -S120
SatelliteTracking, G01+G02+G03+G04+G05+G06+G07+G08+G09+G10+G11
+G12+G13+G14+G15+G16+G17+G18+G19+G20+G21+G22+G23+G24+G25+G26+G27
...
COM1>
98

3CommandLineReference
snt setSignalTracking Signal
gnt getSignalTracking
+GPSL1CA
+GPSL1PY
+GPSL2PY
+GPSL2C
+GPSL5
+GLOL1CA
+GLOL2P
+GLOL2CA
+GLOL3
+GALL1BC
+GALE6BC
+GALE5a
+GALE5b
+GALE5
+GEOL1
+GEOL5
+BDSB1I
+BDSB2I
+BDSB3I
+BDSB1C
+BDSB2a
+BDSB2b
+QZSL1CA
+QZSL2C
+QZSL5
+QZSL1CB
+NAVICL5
+GPS
+GLONASS
+GALILEO
+SBAS
+BEIDOU
+QZSS
+NAVIC
all
RxControl:Navigation>AdvancedUserSettings>Tracking>SignalTracking
Use these commands to define/inquire which signals are allowed to be tracked by the re-
ceiver. The signals can be addressed individually, or all signals from a constellation can be
addressedatonce. Forexample,GALILEOisanaliasforallGalileosignals.
Notethatsomesignalscanonlybeenabledtogetherwithothersignals:
• enablingGPSL1PYhasnoeffectunlessGPSL1CAandGPSL2PYareenabledaswell;
• enablingGPSL2PYhasnoeffectunlessGPSL1CAisenabledaswell;
• enablingGLOL2PhasnoeffectunlessGLOL2CAisenabledaswell;
• enablingGLOL3hasnoeffectunlessGLOL1CAisenabledaswell;
Invokingthiscommandcausesalltrackingloopstostopandrestart.
Examples
Toconfigurethereceiverinasingle-frequencyL1GPS+SBASmode,use:
COM1> snt, GPSL1CA+GEOL1 <CR>
$R: snt, GPSL1CA+GEOL1
SignalTracking, GPSL1CA+GEOL1
COM1>
99

3CommandLineReference
COM1> gnt <CR>
$R: gnt
SignalTracking, GPSL1CA+GEOL1
COM1>
100

3CommandLineReference
ssi setSmoothingInterval Signal Interval Alignment
gsi getSmoothingInterval Signal
+GPSL1CA 0...1000s 0...1000s
+GPSL2PY
+GPSL2C
+GPSL5
+GLOL1CA
+GLOL2P
+GLOL2CA
+GLOL3
+GALL1BC
+GALE6BC
+GALE5a
+GALE5b
+GALE5
+GEOL1
+GEOL5
+BDSB1I
+BDSB2I
+BDSB3I
+BDSB1C
+BDSB2a
+BDSB2b
+QZSL1CA
+QZSL2C
+QZSL5
+QZSL1CB
+NAVICL5
all
RxControl:Navigation>ReceiverOperation>TrackingandMeasurements>Smoothing
Usethesecommandstodefine/inquirethecodemeasurementsmoothinginterval.
The Interval argument defines the length of the smoothing filter that is used to smooth the
codemeasurementsbythecarrierphasemeasurements. Itispossibletodefineadifferent
intervalforeachsignaltype. IfIntervalissetto0,thecodemeasurementsarenotsmoothed.
Thesmoothingintervalcanvaryfrom1to1000seconds.
To prevent transient effect from perturbing the smoothing filter, smoothing is disabled
during the first ten seconds of tracking, i.e. when the lock time is lower than 10s.
Likewise, the smoothing effectively starts with a delay of 10 seconds after entering the
setSmoothingIntervalcommand.
Codesmoothingallowsreducingthepseudorangesnoiseandmultipath. Ithasnoinfluence
on the carrier phase and Doppler measurements. The smoothing filter has an incremental
effect;thenoiseofthefilteredpseudorangeswilldecreaseovertimeandreachitsminimum
afterIntervalseconds. Forsomeapplications,itmaybenecessarytowaituntilthistransient
effectisoverbeforeincludingthemeasurementinthePVTcomputation. Thisisthepurpose
oftheAlignment argument. IfAlignment isnotsetto0,measurementstakenduringthefirst
Alignment+10 seconds of tracking will be discarded. The effective amount of Alignment is
neverlargerthanInterval,eveniftheusersetsittoalargervalue.
Examples
COM1> ssi, GPSL1CA, 300 <CR>
$R: ssi, GPSL1CA, 300
SmoothingInterval, GPSL1CA, 300, 0
COM1>
101

3CommandLineReference
| COM1> gsi,         | GPSL1CA | <CR>     |        |
| ------------------ | ------- | -------- | ------ |
| $R: gsi,           | GPSL1CA |          |        |
| SmoothingInterval, |         | GPSL1CA, | 300, 0 |
COM1>
102

3CommandLineReference
stlp setTrackingLoopParameters Signal DLLBandwidth PLLBandwidth MaxTpDLL MaxTpPLL Adaptive
gtlp getTrackingLoopParameters Signal
+GPSL1CA 0.01 ...0.251 ...15 ...1001...100...5001 ...10 ...200off
...5.00Hz Hz ms ms
+Reserved1 on
+Reserved2
+GPSL2C
+GPSL5
+GLOL1CA
+GLOL2P
+GLOL2CA
+GLOL3
+GALL1BC
+GALE6BC
+GALE5a
+GALE5b
+GALE5
+GEOL1
+GEOL5
+BDSB1I
+BDSB2I
+BDSB3I
+BDSB1C
+BDSB2a
+BDSB2b
+QZSL1CA
+QZSL2C
+QZSL5
+QZSL1CB
+NAVICL5
all
RxControl:Navigation>AdvancedUserSettings>Tracking>TrackingLoopParameters
Usethesecommandstodefine/inquirethetrackingloopparametersforeachindividualsig-
naltype.
The DLLBandwidth and PLLBandwidth arguments define the single-sided DLL and PLL noise
bandwidth,inHz.
The MaxTpDLL argument defines the maximum DLL pre-detection time, in millisecond. The
actualpre-detectiontimeappliedbythereceiver(TpDLL)dependsonthepresenceofapilot
component. For signals having a pilot component (e.g. GPS L2C), TpDLL = MaxTpDLL. For
signals without pilot component (e.g. GPS L1CA), TpDLL is the largest divider of the symbol
durationsmallerthanorequaltoMaxTpDLL.
The MaxTpPLL argument defines the maximal PLL pre-detection time, in millisecond. The
actual pre-detection time in the receiver (TpPLL) is computed in the same way as indicated
fortheMaxTpDLLargument.
Setting the Adaptive argument to on allows the receiver to dynamically change the loop pa-
rametersinordertooptimizeperformanceinspecificconditions.
Afterenteringthiscommand,allactivetrackingloopsstopandrestartwiththenewsettings.
This command should only be used by expert users who understand the consequences of
modifyingthedefaultvalues. Insomecircumstances,changingthetrackingparametersmay
result in the impossibility for the receiver to track a specific signal, or may significantly in-
creasetheprocessorload. ItisrecommendedthattheproductofTpPLL(inmilliseconds)and
PLLBandwidth(inHz)bekeptbetween100and200.
Notethatdecreasingthepre-detectiontimesincreasestheloadontheprocessor.
103

3CommandLineReference
Example
| COM1>                   | stlp, GPSL1CA, | 0.20, | 12,      | , , off | <CR>         |     |
| ----------------------- | -------------- | ----- | -------- | ------- | ------------ | --- |
| $R: stlp,               | GPSL1CA,       | 0.20, | 12,      | , , off |              |     |
| TrackingLoopParameters, |                |       | GPSL1CA, | 0.20,   | 12, 100, 10, | off |
COM1>
104

3CommandLineReference
|                | 3.2.5 | Frontend | and Interference | Mitigation |
| -------------- | ----- | -------- | ---------------- | ---------- |
| sam setAGCMode | Band  | Mode     | Gain             |            |
| gam getAGCMode | Band  |          |                  |            |
|                | +L1   | auto     | 0...35...70dB    |            |
|                | +B3E6 | frozen   |                  |            |
|                | +L2   | manual   |                  |            |
+L5
+LBand
all
RxControl:Navigation>AdvancedUserSettings>FrontendandInterferenceMitigation>FrontendSettings
Use these commands to define/inquire the operation mode of the Automatic Gain Control
(AGC) in the receiver frontend. The AGC is responsible for amplifying the input RF signal to
anappropriatelevel.
By default (Mode is set to auto), the AGC automatically adjusts its gain in function of the
inputsignalpower. Infrozenmode,theAGCgainiskeptconstantatitscurrentvalue(after
aten-secondstabilisationperiod)anddoesnotfollowanysubsequentvariationoftheinput
signal power. In mode, the user can set the gain to a fixed value specified by the
manual
|     | Gainargument. | TheGainargumentisignoredinautoandfrozenmodes. |     |     |
| --- | ------------- | --------------------------------------------- | --- | --- |
Thefirstargument(Band)specifiesforwhichfrequencybandthesettingsapply.
Example
|     | COM1>    | sam, all, manual, | 30<CR> |     |
| --- | -------- | ----------------- | ------ | --- |
|     | $R: sam, | all, manual,      | 30     |     |
|     | AGCMode, | all, manual,      | 30     |     |
COM1>
105

3CommandLineReference
| sbbs setBBSamplingMode Mode |     |     |     |     |
| --------------------------- | --- | --- | --- | --- |
gbbs getBBSamplingMode
BeforeIM
AfterIM
RxControl:Navigation>AdvancedUserSettings>FrontendandInterferenceMitigation>FrontendSettings
Use this command to configure the baseband samples (ADC samples) logged in the
BBSamplesSBFblock.
Thefollowingsamplingmodesaredefined:
| Mode |     | Description |     |     |
| ---- | --- | ----------- | --- | --- |
BeforeIM ThesamplesintheBBSamplesSBFblockaretakenbeforeinter-
|     |     | ference mitigation | (see the setNotchFiltering | command). |
| --- | --- | ------------------ | -------------------------- | --------- |
Allfrequencybandsaresampledinturn.
ThesamplesintheBBSamplesSBFblockaretakenafterinter-
AfterIM
|     |     | ference mitigation | (see the setNotchFiltering | command). |
| --- | --- | ------------------ | -------------------------- | --------- |
Allfrequencybandsaresampledinturn.
Example
| COM1> sbbs,     | BeforeIM | <CR> |     |     |
| --------------- | -------- | ---- | --- | --- |
| $R: sbbs,       | BeforeIM |      |     |     |
| BBSamplingMode, | BeforeIM |      |     |     |
COM1>
106

3CommandLineReference
| snf setNotchFiltering |     | Notch   |     | Mode | CenterFreq |     | Bandwidth    |     |     |
| --------------------- | --- | ------- | --- | ---- | ---------- | --- | ------------ | --- | --- |
| gnf getNotchFiltering |     | Notch   |     |      |            |     |              |     |     |
|                       |     | +Notch1 |     | auto | 1100.000   |     | 30...1600kHz |     |     |
...1700.000
|     |     | +Notch2 |     | off |     |     |     |     |     |
| --- | --- | ------- | --- | --- | --- | --- | --- | --- | --- |
MHz
|     |     | +Notch3 |     | manual |     |     |     |     |     |
| --- | --- | ------- | --- | ------ | --- | --- | --- | --- | --- |
all
RxControl:Navigation>AdvancedUserSettings>FrontendandInterferenceMitigation>FrontendSettings
Usethesecommandstosetthepositionofthenotchfilter(s)inthereceiver’sfrontend.Notch
filtersareusedtocancelnarrowbandinterferences.
The argument is used to enable or disable the notch filter specified in the first argu-
Mode
ment. When set to auto, the receiver performs automatic detection of the region of the
spectrumaffectedbyinterferenceifany. Inmanualmode, theuserforcesacertainregion
of the spectrum to be blanked by the notch filter. That region must be specified by the ar-
guments and Bandwidth. is the double-sided bandwidth centered at
|     |             | CenterFreq                                      |     |     |     |     | Bandwidth |     |     |
| --- | ----------- | ----------------------------------------------- | --- | --- | --- | --- | --------- | --- | --- |
|     | CenterFreq. | SpecifyingaregionoutsideofaGNSSbandhasnoeffect. |     |     |     |     |           |     |     |
In some cases, changing the operating mode of the notch filters (i.e. modifying the Mode
argument)cancausethetrackingloopstoreset.
Example
|     | COM1>           | snf, | Notch1, |         | manual, |         | 1227.0, | 30<CR>    |     |
| --- | --------------- | ---- | ------- | ------- | ------- | ------- | ------- | --------- | --- |
|     | $R:             | snf, | Notch1, | manual, |         | 1227.0, |         | 30        |     |
|     | NotchFiltering, |      |         | Notch1, |         | manual, |         | 1227.000, | 30  |
COM1>
107

3CommandLineReference
swbi setWBIMitigation Mode
gwbi getWBIMitigation
off
on
RxControl:Navigation>AdvancedUserSettings>FrontendandInterferenceMitigation>FrontendSettings
Usethiscommandtoenableordisablethemitigationofwidebandinterferences, including
swept-frequencyorpulsedinterferences. Whenenabled(argumentModesettoon),thein-
terference mitigation is done automatically and can be monitored with the RFStatus SBF
block.
Invokingthiscommandcausesalltrackingloopstostopandrestart.
Example
COM1> swbi, off<CR>
$R: swbi, off
WBIMitigation, on
COM1>
108

3CommandLineReference
| 3.2.6 | Navigation | Filter |     |     |     |     |
| ----- | ---------- | ------ | --- | --- | --- | --- |
sao setAntennaOffset Antenna DeltaE DeltaN DeltaU Type(20) SerialNr(20) SetupID
| gao getAntennaOffset | Antenna |     |     |     |     |     |
| -------------------- | ------- | --- | --- | --- | --- | --- |
+Main -1000.0000 -1000.0000 -1000.0000 Unknown Unknown 0...255
|     |     | ...0.0000 ...0.0000 | ...0.0000 |     |     |     |
| --- | --- | ------------------- | --------- | --- | --- | --- |
all
|     |     | ...1000.0000 ...1000.0000 | ...1000.0000 |     |     |     |
| --- | --- | ------------------------- | ------------ | --- | --- | --- |
|     |     | m m                       | m            |     |     |     |
RxControl:Navigation>ReceiverSetup>Antennas
Usethesecommandstodefine/inquiretheparametersthatareassociatedwiththeantenna
connectedtoyourreceiver.
TheargumentsDeltaE,DeltaNandDeltaUaretheoffsetsoftheantennareferencepoint(ARP,
see section 2.5 ) with respect to the marker, in the East, North and Up (ENU) directions re-
spectively, expressed in meters. All absolute positions reported by the receiver are marker
positions, obtained by subtracting this offset from the ARP. The purpose is to take into ac-
countthefactthattheantennamaynotbelocateddirectlyonthesurveyingpointofinterest.
UsetheargumentTypetospecifythetypeofyourantenna. Forbestpositionalaccuracy,itis
recommendedtoselectatypefromthelistreturnedbythecommandlstAntennaInfo,
Overview. This is the list of antennas for which the receiver can compensate for phase
center variation (see section 2.5). If does not match any entry in the list returned by
Type
lstAntennaInfo, Overview, the receiver will assume that the phase center variation
is zero at all elevations and frequency bands, and the position will not be as accurate. If
theantennanamecontainswhitespaces,ithastobeenclosedbetweendoublequotes. For
proper name matching, it is important to keep the exact same number of whitespaces and
| thesamecaseasthenamereturnedbylstAntennaInfo, |     |     |     |     | Overview. |     |
| --------------------------------------------- | --- | --- | --- | --- | --------- | --- |
TheargumentSerialNristheserialnumberofyourparticularantenna. Itmaycontainletters
as well as digits (do not forget to enclose the string between double quotes if it contains
whitespaces).
The argument is the antenna setup ID as defined in the RTCM standard. It is a pa-
SetupID
rameterforusebytheserviceprovidertoindicatetheparticularreferencestation-antenna
combination. Thenumbershouldbeincreasedwheneverachangeoccursatthestationthat
affects the antenna phase center variations. Setting SetupID to zero means that the values
ofastandardmodeltypecalibrationshouldbeused. Thevalueenteredforthisargumentis
usedtosetthesetupIDfieldinthemessagetype23ofRTCM2.3,andinmessagetypes1007,
1008and1033ofRTCM3. Ithasotherwisenoeffectonthereceiveroperation.
Example
COM1> sao, Main, 0.1, 0.0, 1.3, "AERAT2775_159 SPKE", 5684, 0<CR>
| $R: sao,       | Main, | 0.1, 0.0, 1.3, | "AERAT2775_159 |         | SPKE", 5684,   | 0   |
| -------------- | ----- | -------------- | -------------- | ------- | -------------- | --- |
| AntennaOffset, |       | Main, 0.1000,  | 0.0000,        | 1.3000, | "AERAT2775_159 |     |
| SPKE",         | 5684, | 0              |                |         |                |     |
COM1>
109

3CommandLineReference
sdca setDiffCorrMaxAge DGNSSCorr RTKCorr PPPCorr Iono
gdca getDiffCorrMaxAge
0.0 ...400.00.0 ...20.00.0 ...1200.00.0 ...600.0
...3600.0s ...3600.0s ...3600.0s ...3600.0s
RxControl:Navigation>PositioningMode>PPPandDifferentialCorrections
Usethesecommandstodefine/inquirethemaximumageacceptableforagivendifferential
correctiontype. Acorrectionisappliedonlyifitsage(akalatency)isunderthetimeoutspeci-
fiedwiththiscommandandifitisalsounderthetimeoutspecifiedwiththeMaxAgeargument
ofthesetDiffCorrUsagecommand. Inotherwords,thecommandsetDiffCorrUsage
setsaglobalmaximumtimeoutvalue,whilethecommandsetDiffCorrMaxAgecanforce
shortertimeoutvaluesforcertaincorrectiontypes.
TheargumentDGNSSCorrdefinesthetimeoutoftherangecorrectionswhenthePVTiscom-
putedinDGNSSmode.
TheargumentRTKCorr definesthetimeoutofthebasestationcodeandcarrierphasemea-
surementswhenthePVTiscomputedinRTKmode.
TheargumentPPPCorr definesthetimeoutofthewide-areasatelliteclockandorbitcorrec-
tionsusedinPPPmode(onlyapplicableifyourreceiversupportsPPPpositioningmode).
The argument Iono defines the timeout of the ionospheric corrections (such as transmitted
inRTCM2.xMT15)usedinDGNSSPVTmode.
Ifthetimeoutissetto0,thereceiverwillneverapplythecorrespondingcorrection.
NotethatthiscommanddoesnotapplytothecorrectionstransmittedbySBASsatellites.For
these corrections, the receiver always applies the timeout values prescribed in the DO229
standard.
Example
COM1> sdca, 10 <CR>
$R: sdca, 10
DiffCorrMaxAge, 10.0, 20.0, 300.0, 300.0
COM1>
110

3CommandLineReference
sdcu setDiffCorrUsage Mode MaxAge BaseSelection BaseID MovingBase MaxBase MaxBaseline
gdcu getDiffCorrUsage
LowLatency 0.1...3600.0s auto 0...4095 off 1...10 0...2500000m
manual on
RxControl:Navigation>PositioningMode>PPPandDifferentialCorrections
Use these commands to define/inquire the usage of incoming differential corrections in
DGNSSorRTKrovermode.
The Mode argument defines the type of differential solution that will be computed by the
receiver. If LowLatency is selected, the PVT is computed at the moment local measure-
ments of the receiver are available and the most recently received differential corrections
areextrapolatedtothecurrenttime.
TheMaxAgeargumentdefinesthemaximumageofthedifferentialcorrectionstobeconsid-
eredvalid. MaxAgeappliestoalltypesofcorrections(DGNSS,RTK,satelliteorbit,etc),except
for those received from a SBAS satellite. See also the command setDiffCorrMaxAge to
setdifferentmaximumagesfordifferentcorrectiontypes.
TheBaseSelectionargumentdefineshowthereceivershouldselectthebasestation(s)tobe
used.IfautoisselectedandthereceiverisinDGNSS-rovermode,itwilluseallavailablebase
stations. IfautoisselectedandthereceiverisinRTK-rovermode,itwillautomaticallyselect
thenearestbasestation.Ifmanualisselected,thereceiverwillonlyusethecorrectionsfrom
thebasestationdefinedbytheBaseIDargument(inbothDGNSSandRTKmodes).
TheMovingBaseargumentdefineswhetherthebasestationisstaticormoving.
MaxBasesetsthemaximumnumberofbasestationstoincludeinthePVTsolution.
MaxBaselinesetsthemaximumbaselinelength: basestationslocatedbeyondthemaximum
baselinelengthareexcludedfromthePVTsolution.
Example
COM1> sdcu, LowLatency, 5.0, manual, 1011, off, 1, 10000<CR>
$R: sdcu, LowLatency, 5.0, manual, 1011, off, 1, 10000
DiffCorrUsage, LowLatency, 5.0, manual, 1011, off, 1, 10000
COM1>
111

3CommandLineReference
| sem setElevationMask |     | Engine    |     | Mask            |     |     |
| -------------------- | --- | --------- | --- | --------------- | --- | --- |
| gem getElevationMask |     | Engine    |     |                 |     |     |
|                      |     | +Tracking |     | -90...0...90deg |     |     |
+PVT
all
RxControl:Navigation>ReceiverOperation>Masks
Use these commands to set or get the elevation mask in degrees. There are two masks
|     | defined: | atrackingmaskandaPVTmask. |     |     |     |     |
| --- | -------- | ------------------------- | --- | --- | --- | --- |
Satellitesunderthetrackingelevationmaskarenottracked,andthereforethereisnomea-
surement, nor navigation data available from them. The tracking elevation mask does not
applytoSBASsatellites: SBASsatellitesaregenerallyusedtosupplycorrectionsanditisun-
desirable to make the availability of SBAS corrections dependent on the satellite elevation.
Thetrackingelevationmaskdoesnotapplytosatellitesthataremanuallyassignedwiththe
setChannelAllocationcommand.
Satellite under the PVT mask are not included in the PVT solution, though they still provide
measurementsandtheirnavigationdataisstilldecodedandused. ThePVTelevationmask
do apply to the SBAS satellites: the ranges to SBAS satellites under the elevation mask are
not used in the PVT, but the SBAS corrections are still decoded and potentially used in the
PVT.
Althoughpossible,itdoesnotmakesensetoselectahigherelevationmaskforthetracking
thanforthePVT,as,obviously,asatellitewhichisnottrackedcannotbeincludedinthePVT.
Themaskcanbenegativetoallowthereceivertotracksatellitesbelowthehorizon. Thiscan
happen in case the receiver is located at high altitudes or if the signal is refracted through
theatmosphere.
Example
|     | COM1>          | sem, | Tracking, |           | 15<CR> |     |
| --- | -------------- | ---- | --------- | --------- | ------ | --- |
|     | $R:            | sem, | Tracking, |           | 15     |     |
|     | ElevationMask, |      |           | Tracking, |        | 15  |
COM1>
112

3CommandLineReference
| sgu setGeoidUndulation |     | Mode | Undulation |     |
| ---------------------- | --- | ---- | ---------- | --- |
ggu getGeoidUndulation
|     |     | auto | -250.000 |     |
| --- | --- | ---- | -------- | --- |
...0.000
manual
|     |     |     | ...250.000 m |     |
| --- | --- | --- | ------------ | --- |
RxControl:Navigation>ReceiverOperation>Position>EarthModels
Use these commands to define/inquire the geoid undulation at the receiver position. The
geoidundulationspecifiesthelocaldifferencebetweenthegeoidandtheWGS84ellipsoid.
IfModeissettoauto,thereceivercomputesthegeoidundulationwithrespecttotheWGS84
ellipsoid using the model defined in ‘Technical Characteristics of the NAVSTAR GPS, NATO,
June 1991’, regardless of the datum specified with the setGeodeticDatum command. In
automode,theUndulationargumentisignored.
The geoid undulation is included in the PVTCartesian and the PVTGeodetic SBF blocks
andintheNMEApositionmessages.
Examples
|     | COM1>            | sgu, manual, | 25.3    | <CR> |
| --- | ---------------- | ------------ | ------- | ---- |
|     | $R: sgu,         | manual,      | 25.3    |      |
|     | GeoidUndulation, |              | manual, | 25.3 |
COM1>
|     | COM1> | ggu <CR> |     |     |
| --- | ----- | -------- | --- | --- |
$R: ggu
|     | GeoidUndulation, |     | manual, | 25.3 |
| --- | ---------------- | --- | ------- | ---- |
COM1>
113

3CommandLineReference
| shm setHealthMask |     | Engine    | Mask |     |     |
| ----------------- | --- | --------- | ---- | --- | --- |
| ghm getHealthMask |     | Engine    |      |     |     |
|                   |     | +Tracking | off  |     |     |
|                   |     | +PVT      | on   |     |     |
all
RxControl:Navigation>ReceiverOperation>Masks
Use these commands to define/inquire whether measurements (pseudoranges, carrier
phases...) should be produced for unhealthy satellite signals (i.e. signals for which the un-
healthy flag is set in the satellite navigation message), and whether these measurements
shouldbeincludedinthePVTsolution.
IfMaskisonfortheTrackingengine,GNSSmeasurementsareonlygeneratedforhealthy
signalsorwhenthehealthisunknown. Signalsflaggedunhealthyremaininternallytracked
and their navigation data is still decoded and processed, but the corresponding measure-
mentsarediscarded.
If Mask is on for the PVT engine, measurements from unhealthy signals or from signals of
which the health is unknown are not included in the PVT. Setting this mask to must
off
be done with caution: including a non-healthy signal in the PVT computation may lead to
unpredictablebehaviourofthereceiver.
Examples
Totrackunhealthysatellites/signals,use:
|     | COM1>       | shm, | Tracking, |     | off <CR> |
| --- | ----------- | ---- | --------- | --- | -------- |
|     | $R:         | shm, | Tracking, | off |          |
|     | HealthMask, |      | Tracking, |     | off      |
COM1>
|     | COM1> | ghm | <CR> |     |     |
| --- | ----- | --- | ---- | --- | --- |
$R: ghm
|     | HealthMask, |     | Tracking, |     | off |
| --- | ----------- | --- | --------- | --- | --- |
|     | HealthMask, |     | PVT,      | on  |     |
COM1>
114

3CommandLineReference
sim setIonosphereModel Model
gim getIonosphereModel
auto
off
KlobucharGPS
SBAS
MultiFreq
KlobucharBDS
RxControl:Navigation>ReceiverOperation>Position>Atmosphere
Usethesecommandstodefine/inquirethetypeofmodelusedtocorrectionosphericerrors
inthePVTcomputation. Thefollowingmodelsareavailable:
| Model | Description |            |     |          |       |       |        |           |     |
| ----- | ----------- | ---------- | --- | -------- | ----- | ----- | ------ | --------- | --- |
|       | With this   | selection, | the | receiver | will, | based | on the | available | in- |
auto
|     | formation, | automatically |     | select | the best | model | on  | a satellite | to  |
| --- | ---------- | ------------- | --- | ------ | -------- | ----- | --- | ----------- | --- |
satellitebasis.
| off | Thereceiverwillnotcorrectmeasurementsfortheionospheric |          |              |     |        |          |              |     |      |
| --- | ------------------------------------------------------ | -------- | ------------ | --- | ------ | -------- | ------------ | --- | ---- |
|     | delay.                                                 | This may | be desirable |     | if the | receiver | is connected |     | to a |
GNSSsignalsimulator.
KlobucharGPS ThismodelusestheparametersastransmittedbytheGPSsatel-
litestocomputetheionosphericdelays.
| SBAS | ThismodelcomplieswiththeDO229standard: |             |     |         |             |     | itusesthenear |            |     |
| ---- | -------------------------------------- | ----------- | --- | ------- | ----------- | --- | ------------- | ---------- | --- |
|      | real-time                              | ionospheric |     | delays  | transmitted | by  | the SBAS      | satellites |     |
|      | in MT18                                | and MT26.   | If  | no such | message     | has | been          | received,  | the |
Klobucharmodelisselectedautomatically.
MultiFreq This model uses a combination of measurements on different
|     | carriers | to accurately |     | estimate | ionospheric |     | delays. | It requires |     |
| --- | -------- | ------------- | --- | -------- | ----------- | --- | ------- | ----------- | --- |
theavailabilityofatleastdual-frequencymeasurements.
KlobucharBDS This model uses the parameters as transmitted by the BeiDou
satellitestocomputetheionosphericdelays.
Unlessthemodelissettoauto,thereceiverusesthesamemodelforallsatellites,e.g. ifthe
Klobucharmodelisrequested,theKlobucharparameterstransmittedbyGPSsatellitesare
usedforalltrackedsatellites,regardlessoftheirconstellation.
Ifnotenoughdataisavailabletoapplytheprescribedmodeltoagivensatellite(forinstance
if only single-frequency measurements are available and the model is set to MultiFreq),
thesatelliteinquestionwillbediscardedfromthePVT.Undermostcircumstances,itisrec-
ommendedtoleavethemodeltoauto.
Examples
Todisablethecompensationforionosphericdelays,use:
COM1> sim, off <CR>
$R: sim, off
| IonosphereModel, off |     |     |     |     |     |     |     |     |     |
| -------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
COM1>
115

3CommandLineReference
COM1> gim <CR>
$R: gim
IonosphereModel, off
COM1>
116

3CommandLineReference
| smv setMagneticVariance | Mode | Variation |     |
| ----------------------- | ---- | --------- | --- |
gmv getMagneticVariance
|     | auto | -180.0 ...0.0 |     |
| --- | ---- | ------------- | --- |
...180.0deg
manual
RxControl:Navigation>ReceiverOperation>Position>EarthModels
Use these commands to define the magnetic variation (a.k.a. magnetic declination) at the
currentposition. Themagneticvariationspecifiesthelocaloffsetofthedirectiontothemag-
neticnorthwithrespecttothegeographicnorth. Thevariationispositivewhenthemagnetic
northiseastofthegeographicnorth.
Bydefault(theargumentModeissettoauto),thereceiverautomaticallycomputesthevaria-
tionaccordingtothe12thgenerationoftheInternationalGeomagneticReferenceField(IGRF)
model,usingtheIGRF2015coefficientscorrectedforthesecularvariation.
NotethatthemagneticvariationisusedsolelyinthegenerationofNMEAmessages.
Examples
| COM1>             | smv, manual, | 1.1 <CR> |     |
| ----------------- | ------------ | -------- | --- |
| $R: smv,          | manual,      | 1.1      |     |
| MagneticVariance, |              | manual,  | 1.1 |
COM1>
| COM1> | gmv <CR> |     |     |
| ----- | -------- | --- | --- |
$R: gmv
| MagneticVariance, |     | manual, | 1.1 |
| ----------------- | --- | ------- | --- |
COM1>
117

3CommandLineReference
snrc setNetworkRTKConfig NetworkType
gnrc getNetworkRTKConfig
auto
VRS
RxControl:Navigation>PositioningMode>PPPandDifferentialCorrections
Usethesecommandstodefine/inquirethetypeoftheRTKnetworkprovidingthedifferential
corrections.
In most cases, it is recommended to leave the Type argument to auto to let the receiver
autodetect the network type. For some types of VRS networks (especially for those having
long baselines between the base stations), optimal performance is obtained by forcing the
typetoVRS.
Example
COM1> snrc, VRS <CR>
$R: snrc, VRS
NetworkRTKConfig, VRS
COM1>
118

3CommandLineReference
| spm setPVTMode |     | Mode |     | RoverMode |     | RefPos |     |     |     |
| -------------- | --- | ---- | --- | --------- | --- | ------ | --- | --- | --- |
gpm getPVTMode
|     |     | Static |     | +StandAlone |     | auto       |     |     |     |
| --- | --- | ------ | --- | ----------- | --- | ---------- | --- | --- | --- |
|     |     | Rover  |     | +SBAS       |     | Geodetic1  |     |     |     |
|     |     |        |     | +DGNSS      |     | Geodetic2  |     |     |     |
|     |     |        |     | +RTKFloat   |     | Geodetic3  |     |     |     |
|     |     |        |     | +RTKFixed   |     | Geodetic4  |     |     |     |
|     |     |        |     | +PPP        |     | Geodetic5  |     |     |     |
|     |     |        |     | +RTK        |     | Cartesian1 |     |     |     |
|     |     |        |     | all         |     | Cartesian2 |     |     |     |
Cartesian3
Cartesian4
Cartesian5
RxControl:Navigation>PositioningMode>PVTMode
Use these commands to define/inquire the main PVT mode of the receiver. The argument
Modespecifiesthegeneralpositioningmode. IfRoverisselected,thereceiverassumesthat
itismovinganditcomputesthebestPVTallowedbytheRoverModeargument. If Staticis
selected, the receiver assumes that it is static and it reports a constant position. The static
positioncanbespecifiedbytheuserorcomputedbythereceiver,accordingtothesettings
oftheRefPosargument.
TheargumentRoverModespecifiestheallowedPVTmodeswhenthereceiverisoperatingin
Rovermode. Differentmodescancombinedwiththe"+"operator. Refertosection2.4for
adescriptionofthePVTmodes. ThevalueRTKisanaliasforRTKFloat+RTKFixed. When
more than one mode is enabled in RoverMode, the receiver automatically selects the mode
thatprovidesthemostaccuratesolutionwiththeavailabledata.
TheRefPosargumentdefinesthereferencepositionoftheantennaARP.Thisistheposition
that is encoded in the RINEX header (after application of the marker-ARP offset specified
with the setAntennaOffset command) and in the relevant RTCM and CMR differential
correctionmessages.
IfRefPosissettoGeodeticiorCartesiani,thefixedARPcoordinatesmustbeprovidedby
theuserwiththesetStaticPosCartesianorthesetStaticPosGeodeticcommands.
If RefPos is set to auto, the reference ARP position is computed by the receiver. In rover
mode, the reference position is not fixed. This is the setting that must be used on moving
platforms.
Examples
|     | COM1> |          | spm,   | Rover, |                | StandAlone+RTK  |     | <CR> |     |
| --- | ----- | -------- | ------ | ------ | -------------- | --------------- | --- | ---- | --- |
|     | $R:   | spm,     | Rover, |        | StandAlone+RTK |                 |     |      |     |
|     |       | PVTMode, |        | Rover, |                | StandAlone+RTK, |     | auto |     |
COM1>
Tosetupafixedbasestationataknownlocation,usethefollowing:
|     | COM1> |       | sspg, | Geodetic1, |     | 50.5209, |         | 4.4245, | 113.3 <CR> |
| --- | ----- | ----- | ----- | ---------- | --- | -------- | ------- | ------- | ---------- |
|     | $R:   | sspg, |       | Geodetic1, |     | 50.5209, | 4.4245, |         | 113.3      |
StaticPosGeodetic, Geodetic1, 50.52090000, 4.42450000, 113.3000
|     | COM1> |          | spm,    | Static, |     | , Geodetic1     |     | <CR> |           |
| --- | ----- | -------- | ------- | ------- | --- | --------------- | --- | ---- | --------- |
|     | $R:   | spm,     | Static, |         | ,   | Geodetic1       |     |      |           |
|     |       | PVTMode, |         | Static, |     | StandAlone+RTK, |     |      | Geodetic1 |
119

3CommandLineReference
COM1>
120

3CommandLineReference
| srl setRAIMLevels |     | Mode | Pfa |     | Pmd | Reliability |
| ----------------- | --- | ---- | --- | --- | --- | ----------- |
grl getRAIMLevels
|     |     | off | -12...-4...-1 |     | -12...-4...-1 | -12...-3...-1 |
| --- | --- | --- | ------------- | --- | ------------- | ------------- |
on
RxControl:Navigation>ReceiverOperation>Position>Integrity
Usethesecommandstodefine/inquiretheparametersoftheReceiverAutonomousIntegrity
Monitoring(RAIM)algorithminroverPVTmode.
TheModeargumentactsasanon/offswitch: itdetermineswhetherRAIMisactiveornot.
ThePfaargumentsetstheprobabilityoffalsealarmofthew-testusedinthe"identification"
stepoftheRAIMalgorithm.Increasingthisparameterincreasestheintegritybutmayreduce
theavailabilityofthepositionalsolution.
ThePmdargumentsetstheprobabilityofmisseddetection,whichthereceiverusestocom-
putetheMinimalDetectableBiasandhencetheXERLvalues.
TheReliability argumentsetstheprobabilityoffalsealarmoftheOverallModeltestusedin
the"detection"stepoftheRAIMalgorithm.
ThevaluetobeprovidedinthePfa,PmdandReliabilityargumentsarethebase-10logarithms
ofthedesiredprobabilities. Forinstance,ifyouwantaprobabilityoffalsealarmof1e-6,you
havetosetthePfaargumentto-6.
Note that this command has no effect when the receiver is configured in static PVT mode
with the setPVTMode, Static command. In static PVT mode, the RAIM algorithm uses
fixedparametersthatcannotbechangedbytheuser.
Examples
Toconfigurethereceiveroutlierdetectionwithaprobabilityof1e-4(0.01%)thatafalsealarm
willberaised(typeIerror),aprobabilityof1e-4(0.01%)thatanoutlierwillbemissed(typeII
error)andanOverallModelprobabilityoffalsealarmof1e-6(0.0001%),use:
|     | COM1>       | srl, | on,     | -4,     | -4, -6 | <CR> |
| --- | ----------- | ---- | ------- | ------- | ------ | ---- |
|     | $R:         | srl, | on, -4, | -4,     | -6     |      |
|     | RAIMLevels, |      |         | on, -4, | -4,    | -6   |
COM1>
Todisabletheoutlierdetection,use:
|     | COM1>       | srl, | off | <CR> |         |     |
| --- | ----------- | ---- | --- | ---- | ------- | --- |
|     | $R:         | srl, | off |      |         |     |
|     | RAIMLevels, |      |     | off, | -4, -4, | -6  |
COM1>
121

3CommandLineReference
srd setReceiverDynamics Level Motion
grd getReceiverDynamics
Max Static
High Quasistatic
Moderate Pedestrian
Low Automotive
RaceCar
HeavyMachinery
UAV
Unlimited
RxControl:Navigation>ReceiverOperation>Position>Motion
UsethesecommandstosetthetypeofdynamicstheGNSSantennaissubjectedto.
The Level argument sets the balance between noise and dynamics in the GNSS measure-
mentsandthePVTsolution. Ifrapiddisplacements(suchasthosecausedbyshocks,drops,
and oscillations) need to be detected, the Level argument can be set to High. In that case,
high-frequency motion becomes visible at the expense of an increase in the noise. Con-
versely,ifnoisereductionisimportant,theLevel argumentcanbesettoLow. Itisgenerally
recommended to keep the default value (Moderate), where the receiver will sense the dy-
namicsandadaptitselfaccordingly. TheMaxlevelisaspecialsetting, forwhichthenaviga-
tionfilterisdisabledandthereceivercomputesepoch-by-epochindependentPVTsolutions.
NotethattheMaxlevelcanleadtoalongerlatencyofthePVToutput.
TheMotionargumentdefinesthegeneralcharacteristicsofthereceivermotion,suchasthe
expectedspeed, rotation, andvibrationlevel. Thiscanhelpthereceivertooptimizecertain
parametersforyourapplication.
Forexample,whenselectingthePedestrianmotion,signalreacquisitionwillbefasterafter
alongoutage,asthepositionisknownnottohavechangedmuch.
Motion Description
Static Fixedbaseandreferencestations.
Quasistatic Lowspeed,limitedareamotiontypicalofsurveyingapplications.
Pedestrian Low speed (<7m/s) motion. E.g. pedestrians, low-speed land
vehicles,...
Automotive Medium speed (<50m/s) motion. E.g. passenger cars, rail vehi-
cles. Thissettingisgenerallyadequateformostapplications.
RaceCar Highspeedterrestrialvehicle. E.g. racecars,...
HeavyMachinery Constructionequipment,tractors,...
UAV UnmannedAerialVehicle.
Unlimited Unconstrainedmotion.
Example
COM1> srd, High, Automotive<CR>
$R: srd, High, Automotive
ReceiverDynamics, High, Automotive
COM1>
122

3CommandLineReference
ernf exeResetNavFilter Level
grnf getResetNavFilter
+PVT
+AmbRTK
all
RxControl:Navigation>ReceiverInitialization>ResetNavigationFilter
Usethiscommandtoresetthedifferentnavigationfiltersinthereceiver. Theusercanreset
eachnavigationfilterindependentlyortogetherwiththevalueall.
ThefollowingvaluesforLevelaredefined:
Level Description
PVT Reset the whole PVT filter such that all previous positioning in-
formation is discarded, including the RTK ambiguities and the
INS/GNSSintegrationfilterwhenapplicable.
AmbRTK Only reset the ambiguities used in RTK positioning to float sta-
tus.
Example
COM1> ernf, PVT <CR>
$R: ernf, PVT
ResetNavFilter, PVT
COM1>
123

3CommandLineReference
ssu setSatelliteUsage Satellite
gsu getSatelliteUsage
none
+G01...G32
+R01...R24
+R25
+R26
+R27
+R28
+R29
+R30
+E01...E36
+S120...S158
+C01...C63
+J01...J07
+GPS
+GLONASS
+GALILEO
+SBAS
+BEIDOU
+QZSS
all
RxControl:Navigation>AdvancedUserSettings>PVT>SatelliteUsage
Usethesecommandstodefine/inquirewhichsatellitesareallowedtobeincludedinthePVT
computation. Itispossibletoenableordisableasinglesatellite(e.g. G01forGPSPRN1),ora
wholeconstellation. Gxx,Exx,Cxx,SxxxandRxxrefertoaGPS,Galileo,BeiDou,SBASand
GLONASSsatelliterespectively. GLONASSsatellitesmustbereferencedbytheirslotnumber
inthiscommand.
Note that this command only allows the usage of the selected satellites in the PVT. It does
notmeanthatthePVTwilleffectivelyuseallofthem: thePVTenginemayonlyuseasubset
oftheallowedsatellitesdependingonitsinternalqualitychecks.
Examples
ToonlyuseGPSmeasurementsinthePVTcomputation,use:
COM1> ssu, GPS <CR>
$R: ssu, GPS
SatelliteUsage, G01+G02+G03+G04+G05+G06+G07+G08+G09+G10+G11
+G12+G13+G14+G15+G16+G17+G18+G19+G20+G21+G22+G23+G24+G25+G26
+G27+G28+G29+G30+G31+G32
COM1>
ToaddtheusageofSBASmeasurementsinthePVT,use:
COM1> ssu, +SBAS <CR>
$R: ssu, +SBAS
SatelliteUsage, G01+G02+G03+G04+G05+G06+G07+G08+G09+G10+G11
+G12+G13+G14+G15+G16+G17+G18+G19+G20+G21+G22+G23+G24+G25+G26
...
COM1>
ToremovethemeasurementofonesatellitefromthePVT,use:
COM1> ssu, -S120 <CR>
$R: ssu, -S120
124

3CommandLineReference
SatelliteUsage, G01+G02+G03+G04+G05+G06+G07+G08+G09+G10+G11
+G12+G13+G14+G15+G16+G17+G18+G19+G20+G21+G22+G23+G24+G25+G26
...
CM1>
125

3CommandLineReference
ssbc setSBASCorrections Satellite SISMode NavMode DO229Version
gsbc getSBASCorrections
auto Test EnRoute auto
EGNOS Operational PrecApp DO229C
WAAS MixedSystems
MSAS
GAGAN
SDCM
S120...S158
RxControl:Navigation>PositioningMode>SBASCorrections
Use these commands to define/inquire the details on the usage of SBAS data in the PVT
computation.ThiscommanddoesnotdefinewhetherSBAScorrectionsaretobeusedornot
inthePVT(thisisdonebythesetPVTModecommand),butitspecifieshowthesecorrections
shouldbeused.
The Satellite argument defines the provider of SBAS corrections, being either an individual
satelliteorasatellitesystem. If EGNOS,WAAS,MSAS,GAGANorSDCMisselected,thereceiver
restricts the automatic selection of a satellite to those that are part of the EGNOS, WAAS,
MSAS,GAGANorSDCMsystem.WhenautoisselectedfortheSatelliteargument,thereceiver
will automatically select a satellite on the basis of the location of the receiver and on the
availabilityofSBAScorrections.
The SISMode argument defines the interpretation of a "Do Not Use for Safety Applications"
message.
When set to Operational, the receiver will discard all SBAS corrections received from a
satellite upon reception of a MT00 from that satellite. Note that MT02 content encoded in
a MT00 message will be interpreted by the receiver as a MT02 message: only MT00 with
all ’0’ symbols will be interpreted as a true "Do Not Use for Safety Applications". When the
argumentSISModeissettoTest,thereceiverwillignorethereceptionofa"DoNotUsefor
SafetyApplications"message.ThisprovidesthepossibilitytouseasignalfromaSBASsystem
intestmode.
TheSBASstandards,whichhavetheirorigininaviation,makeadistinctionbetweentwoposi-
tioningapplications:en-routeandprecisionapproach.Thechoicebetweenbothapplications
influences the length of the interval during which the SBAS corrections are valid. During a
precisionapproachthevalidityofthedataismuchshorter. Thereceivercanoperateinboth
modes,whichiscontrolledbytheNavModeargument.
InEnRouteorinPrecAppmode,thereceiveronlyusesthesatellitesystemsforwhichSBAS
correctionsareavailable. Forbestpositioningaccuracy,itistypicallypreferabletoincludeall
satellitesinthepositioncomputation,eveniftheyarenotcorrectedbySBAS.Thisisachieved
bytheMixedSystemsmode.
TheDO229VersionargumentcanbeusedtospecifywhichversionoftheDO229standardto
conformto.
Example
ToforcethereceivertousecorrectionsfromPRN122andignoremessageMT00:
COM1> ssbc, S122, Test <CR>
$R: ssbc, S122, Test
SBASCorrections, S122, Test, MixedSystems, auto
126

3CommandLineReference
COM1>
127

3CommandLineReference
| snu setSignalUsage |     | PVT | NavData |     |     |     |
| ------------------ | --- | --- | ------- | --- | --- | --- |
gnu getSignalUsage
|     |     | +GPSL1CA | +GPSL1CA |     |     |     |
| --- | --- | -------- | -------- | --- | --- | --- |
|     |     | +GPSL1PY | +GPSL1PY |     |     |     |
|     |     | +GPSL2PY | +GPSL2PY |     |     |     |
|     |     | +GPSL2C  | +GPSL2C  |     |     |     |
|     |     | +GPSL5   | +GPSL5   |     |     |     |
|     |     | +GLOL1CA | +GLOL1CA |     |     |     |
|     |     | +GLOL2P  | +GLOL2P  |     |     |     |
|     |     | +GLOL2CA | +GLOL2CA |     |     |     |
|     |     | +GLOL3   | +GLOL3   |     |     |     |
|     |     | +GALL1BC | +GALL1BC |     |     |     |
|     |     | +GALE6BC | +GALE6BC |     |     |     |
|     |     | +GALE5a  | +GALE5a  |     |     |     |
|     |     | +GALE5b  | +GALE5b  |     |     |     |
|     |     | +GALE5   | +GALE5   |     |     |     |
|     |     | +GEOL1   | +GEOL1   |     |     |     |
|     |     | +GEOL5   | +GEOL5   |     |     |     |
|     |     | +BDSB1I  | +BDSB1I  |     |     |     |
|     |     | +BDSB2I  | +BDSB2I  |     |     |     |
|     |     | +BDSB3I  | +BDSB3I  |     |     |     |
|     |     | +BDSB1C  | +BDSB1C  |     |     |     |
|     |     | +BDSB2a  | +BDSB2a  |     |     |     |
|     |     | +BDSB2b  | +BDSB2b  |     |     |     |
|     |     | +QZSL1CA | +QZSL1CA |     |     |     |
|     |     | +QZSL2C  | +QZSL2C  |     |     |     |
|     |     | +QZSL5   | +QZSL5   |     |     |     |
|     |     | +QZSL1CB | +QZSL1CB |     |     |     |
|     |     | +NAVICL5 | +NAVICL5 |     |     |     |
|     |     | all      | all      |     |     |     |
RxControl:Navigation>AdvancedUserSettings>PVT>SignalUsage
Usethesecommandstodefine/inquirewhichsignaltypesareusedbythereceiver.
ThePVT argumentliststhesignalsthatcanbeusedbythePVT.Removingasignalfromthe
listwilldisabletheusageofthecorrespondingrange,phase&Dopplermeasurementsinthe
PVTcomputation.
TheNavDataargumentliststhesignalsforwhichthereceiverisallowedtodecodethenav-
igation message. Removing a signal from the list will disable further decoding of the corre-
spondingnavigationdata(ephemeris,ionosphereparameters...).Bewarethatdatadecoded
inthepastwillstillbeused. PastdatacanbeerasedwiththeexeResetReceiver, hard,
SatData+PVTDatacommand.
Example
ToforcethereceivertoonlyusetheL1GPSC/Ameasurementsandnavigationinformation
inthePVTsolution,use:
|     | COM1>        | snu, | GPSL1CA, |          | GPSL1CA | <CR> |
| --- | ------------ | ---- | -------- | -------- | ------- | ---- |
|     | $R:          | snu, | GPSL1CA, | GPSL1CA  |         |      |
|     | SignalUsage, |      |          | GPSL1CA, | GPSL1CA |      |
COM1>
128

3CommandLineReference
| sspc setStaticPosCartesian |     | Position    | X               | Y               | Z Datum             |     |     |     |
| -------------------------- | --- | ----------- | --------------- | --------------- | ------------------- | --- | --- | --- |
| gspc getStaticPosCartesian |     | Position    |                 |                 |                     |     |     |     |
|                            |     | +Cartesian1 | -8000000.0000   | -8000000.0000   | -8000000.0000 WGS84 |     |     |     |
|                            |     |             | ...0.0000       | ...0.0000       | ...0.0000           |     |     |     |
|                            |     | +Cartesian2 |                 |                 | ETRS89              |     |     |     |
|                            |     |             | ...8000000.0000 | ...8000000.0000 | ...8000000.0000     |     |     |     |
|                            |     | +Cartesian3 | m               | m               | m NAD83             |     |     |     |
|                            |     | +Cartesian4 |                 |                 | NAD83_PA            |     |     |     |
|                            |     | +Cartesian5 |                 |                 | NAD83_MA            |     |     |     |
|                            |     | all         |                 |                 | GDA94               |     |     |     |
GDA2020
User1
User2
Other
RxControl:Navigation>PositioningMode>PVTMode
Usethesecommandstodefine/inquireasetofCartesiancoordinates.Thiscommandshould
beusedinconjunctionwiththesetPVTModecommandtospecifyareferenceposition. The
CartesiancoordinatesintheX,Y andZargumentsmustrefertotheantennareferencepoint
(ARP),andnottothemarker.
TheargumentDatumspecifiesthedatumtowhichthecoordinatesrefer. WhenthePVTen-
gine is in static mode (setPVTMode, Static command), the specified datum is reflected
in the Datum field of the position-related SBF blocks (e.g. PVTCartesian). Note that the
receiver does not apply any datum transformation to the X, Y and Z coordinates. In partic-
ular, the coordinates are encoded without change into the relevant differential correction
messages.
|     | Datum |     |     | Description |     |     |     |     |
| --- | ----- | --- | --- | ----------- | --- | --- | --- | --- |
WGS84 WGS84 or ITRFxx (the receiver does not make a distinction be-
tweenthem)
|     | ETRS89   |     |     | EuropeanETRS89(ETRF2000realization)               |     |     |     |     |
| --- | -------- | --- | --- | ------------------------------------------------- | --- | --- | --- | --- |
|     | NAD83    |     |     | NAD83(2011),NorthAmericanDatum(2011)              |     |     |     |     |
|     | NAD83_PA |     |     | NAD83(PA11),NorthAmericanDatum,Pacificplate(2011) |     |     |     |     |
NAD83(MA11),NorthAmericanDatum,Marianasplate(2011)
NAD83_MA
|     | GDA94   |     |     | GDA94(2010),GeocentricDatumofAustralia(2010) |        |                   |                |     |
| --- | ------- | --- | --- | -------------------------------------------- | ------ | ----------------- | -------------- | --- |
|     | GDA2020 |     |     | GDA2020,GeocentricDatumofAustralia2020       |        |                   |                |     |
|     |         |     |     | First user-defined                           | datum. | The corresponding | ellipsoid must | be  |
User1
definedwiththesetUserEllipsoidcommand.
|     | User2 |     |     | Seconduser-defineddatum |     |     |     |     |
| --- | ----- | --- | --- | ----------------------- | --- | --- | --- | --- |
Datumnotinthelistorunknown
Other
Example
TosetupastaticbasestationinCartesiancoordinates:
COM1> sspc, Cartesian1, 4019952.028, 331452.954, 4924307.458 <CR>
|     | $R: sspc,           | Cartesian1,  |              | 4019952.028, | 331452.954,   | 4924307.458  |     |     |
| --- | ------------------- | ------------ | ------------ | ------------ | ------------- | ------------ | --- | --- |
|     | StaticPosCartesian, |              |              | Cartesian1,  | 4019952.0280, | 331452.9540, |     |     |
|     | 4924307.4580,       |              | WGS84        |              |               |              |     |     |
|     | COM1>               | spm, Static, | ,            | Cartesian1   | <CR>          |              |     |     |
|     | $R: spm,            | Static,      | , Cartesian1 |              |               |              |     |     |
129

3CommandLineReference
| PVTMode, | Static, | StandAlone+SBAS+DGNSS+RTKFloat+RTKFixed, |
| -------- | ------- | ---------------------------------------- |
Cartesian1
COM1>
130

3CommandLineReference
| sspg setStaticPosGeodetic |     | Position   | Latitude        |     | Longitude                      | Altitude   | Datum    |     |     |
| ------------------------- | --- | ---------- | --------------- | --- | ------------------------------ | ---------- | -------- | --- | --- |
| gspg getStaticPosGeodetic |     | Position   |                 |     |                                |            |          |     |     |
|                           |     | +Geodetic1 | -90.000000000   |     | -180.000000000                 | -1000.0000 | WGS84    |     |     |
|                           |     |            | ...0.000000000  |     | ...0.000000000                 | ...0.0000  |          |     |     |
|                           |     | +Geodetic2 |                 |     |                                |            | ETRS89   |     |     |
|                           |     |            | ...90.000000000 |     | ...180.000000000...30000.0000m |            |          |     |     |
|                           |     | +Geodetic3 | deg             |     | deg                            |            | NAD83    |     |     |
|                           |     | +Geodetic4 |                 |     |                                |            | NAD83_PA |     |     |
|                           |     | +Geodetic5 |                 |     |                                |            | NAD83_MA |     |     |
|                           |     | all        |                 |     |                                |            | GDA94    |     |     |
GDA2020
User1
User2
Other
RxControl:Navigation>PositioningMode>PVTMode
Usethesecommandstodefine/inquireasetofgeodeticcoordinates. Thiscommandshould
beusedinconjunctionwiththesetPVTModecommandtospecifyareferenceposition. The
geodeticcoordinatesintheLatitude,LongitudeandAltitudeargumentsmustrefertothean-
tennareferencepoint(ARP),andnottothemarker.
The argument Datum specifies the datum to which the coordinates refer. See the
setStaticPosCartesiancommandforashortdescriptionofthesupporteddatums.
Example
Tosetupastaticbasestationingeodeticcoordinates:
|     | COM1>     | sspg, | Geodetic1, |     | 50.86696443, |     | 4.71347657, | 114.880 | <CR> |
| --- | --------- | ----- | ---------- | --- | ------------ | --- | ----------- | ------- | ---- |
|     | $R: sspg, |       | Geodetic1, |     | 50.86696443, |     | 4.71347657, | 114.880 |      |
StaticPosGeodetic, Geodetic1, 50.86696443, 4.71347657, 114.8800,
WGS84
|     | COM1>    | spm,    | Static, | ,                                        | Geodetic1 | <CR> |     |     |     |
| --- | -------- | ------- | ------- | ---------------------------------------- | --------- | ---- | --- | --- | --- |
|     | $R: spm, | Static, |         | , Geodetic1                              |           |      |     |     |     |
|     | PVTMode, |         | Static, | StandAlone+SBAS+DGNSS+RTKFloat+RTKFixed, |           |      |     |     |     |
Geodetic1
COM1>
131

3CommandLineReference
stm setTroposphereModel ZenithModel MappingModel
gtm getTroposphereModel
off Niell
Saastamoinen MOPS
MOPS
RxControl:Navigation>ReceiverOperation>Position>Atmosphere
Usethesecommandstodefine/inquirethetypeofmodelusedtocorrecttroposphericerrors
inthePVTcomputation.
TheZenithModelparameterindicateswhichmodelthereceiverusestocomputethedryand
wetdelaysforradiosignalsat90degreeelevation. Themodelledzenithtroposphericdelay
dependsonassumptionsforthelocalairtotalpressure,thewatervapourpressureandthe
meantemperature. Thefollowingzenithmodelsaredefined:
ZenithModel Description
off Themeasurementswillnotbecorrectedforthetropospherede-
lay. ThismaybedesirableifthereceiverisconnectedtoaGNSS
signalsimulator.
Saastamoinen Saastamoinen, J. (1973). "Contributions to the theory of atmo-
sphericrefraction". Inthreeparts. BulletinGeodesique,No105,
pp. 279-298;No106,pp. 383-397;No. 107,pp. 13-34.
MOPS Minimum Operational Performance Standards for Global Posi-
tioning/Wide Area Augmentation System Airborne Equipment
RTCA/DO-229C,November28,2001.
TheSaastamoinenmodelusesuser-providedvaluesofairtemperature,totalairpressure
referencedtotheMeanSeaLevelandrelativehumidity(seesetTroposphereParameters
command)andestimatesactualvaluesadjustedtothereceiverheight.
TheMOPSmodelneglectstheuser-providedvaluesandinsteadassumesaseasonalmodel
for all the climatic parameters. Local tropospheric conditions are estimated based on the
coordinatesandtimeoftheyear.
TheuseoftheSaastamoinenmodelcanberecommendedifexternalinformationontem-
perature,pressure,humidityisavailable. Otherwiseitisadvisabletorelyonclimatemodels.
The zenith delay is mapped to the current elevation for each satellite using the requested
MappingModel. Thefollowingmappingmodelsaredefined:
MappingModel Description
Niell Niell,A.E.(1996). GlobalMappingFunctionsfortheatmosphere
delay at radio wavelengths, Journal of Geophysical Research,
Vol. 101,No. B2,pp. 3227-3246.
MOPS Minimum Operational Performance Standards for Global Posi-
tioning/Wide Area Augmentation System Airborne Equipment
RTCA/DO-229C,November28,2001.
Examples
132

3CommandLineReference
| COM1> stm,       | MOPS, MOPS | <CR> |
| ---------------- | ---------- | ---- |
| $R: stm,         | MOPS, MOPS |      |
| TroposhereModel, | MOPS,      | MOPS |
COM1>
| COM1> gtm | <CR> |     |
| --------- | ---- | --- |
$R: gtm
| TroposhereModel, | MOPS, | MOPS |
| ---------------- | ----- | ---- |
COM1>
133

3CommandLineReference
| stp setTroposphereParameters |     | Temperature | Pressure Humidity |     |
| ---------------------------- | --- | ----------- | ----------------- | --- |
gtp getTroposphereParameters
-100.0 ...15.0800.00 0...50...100%
|     |     | ...100.0degC | ...1013.25 |     |
| --- | --- | ------------ | ---------- | --- |
...1500.00hPa
RxControl:Navigation>ReceiverOperation>Position>Atmosphere
Usethesecommandstodefine/inquiretheclimateparameterstobeusedwhenthezenith
troposphereisestimatedusingtheSaastamoinenmodel(seethesetTroposphereModel
command).
Thetropospheremodelassumestheclimateparameterstobevalidforareceiverlocatedat
theMeanSeaLevel(MSL).Ifyouwanttouseyourreceiverwithaweatherstation,youhave
|     | toconvertthemeasuredTemperature,PressureandHumidity |     |     | toMSL. |
| --- | --------------------------------------------------- | --- | --- | ------ |
Example
|     | COM1>                  | stp, 25,  | 1013, 60<CR>   |     |
| --- | ---------------------- | --------- | -------------- | --- |
|     | $R: stp,               | 25, 1013, | 60             |     |
|     | TroposphereParameters, |           | 25.0, 1013.00, | 60  |
COM1>
134

3CommandLineReference
3.2.7 Authentication
lopk lstGalOSNMAPublicKeys
UsethiscommandtoretrievethelistofapplicableOSNMApublickeys.
The list contains user-defined public keys, as introduced with setGalOSNMAPublicKeys
command, possibly updated with new keys provided through the Galileo OSNMA protocol
(overtheair).
ThiscommandisverysimilartothecommandgetGalOSNMAPublicKeys,theonlydiffer-
encebeingthatthelatteronlyreportsthelistofuser-definedpublickeys.
Example
COM1> lstGalOSNMAPublicKeys <CR>
$R; lstGalOSNMAPublicKeys
---->
$-- BLOCK 1 / 1
GalOSNMAPublicKeys, Key0, ""
GalOSNMAPublicKeys, Key1, "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE+
Q2wvmvfdQg1sQF6OmCEy8skCSiu79vBnRrKmaPpCJnaMOOvm26Us6ELhebL+
q75MAyWAXJjlyRZZwp68gSAHw=="
...
COM1>
135

3CommandLineReference
sopk setGalOSNMAPublicKeys ID Key(233)
gopk getGalOSNMAPublicKeys ID
+Key0...Key15
all
RxControl:Navigation>AdvancedUserSettings>GalileoOSNMA>PublicKeys
PublickeysforliveOSNMAoperationarehardcodedinthereceiver,astheyarenotexpected
tochangefrequently.InordertohavetheOSNMAfunctionoperatewithlivesignals,theuser
isnotrequiredtoinputanykeys.
However,insimulatedenvironments,differentkeysmaybeneededandtheycanbeprovided
withthiscommand.OSNMAdefines16differentkeyswhichcanbeprovidedindividuallywith
theIDandKey arguments.
TheformatoftheKey argumentisequivalenttoPEM(PrivateMailEnhanced), aBase64en-
codedcertificate,butwithoutthe"—BEGIN—"headerand"—END—"footer.
IfthekeysprovidedwiththiscommanddonotcorrespondtotheGalileokeys,thereceiverwill
notbeabletoauthenticateliveGalileomessages. Makesuretodeletealluser-selectedkeys
(e.g. withthesetGalOSNMAPublicKeys,all,""command)whenleavingthesimulated
environment.
Example
COM1> sopk, Key2,
ME4wEAYHKoZIzj0CAQYFK4EEACEDOgAEnAtF3t3kbYx6tH80MEIuis+
HtLdGNGU8Cj8kUesPfc/OEbNRcbedY5iQHsc+t5bEN0GV6gkLIp0= <CR>
$R: sopk, Key2,
ME4wEAYHKoZIzj0CAQYFK4EEACEDOgAEnAtF3t3kbYx6tH80MEIuis+
HtLdGNGU8Cj8kUesPfc/OEbNRcbedY5iQHsc+t5bEN0GV6gkLIp0=
GalOSNMAPublicKeys, Key2,
"ME4wEAYHKoZIzj0CAQYFK4EEACEDOgAEnAtF3t3kbYx6tH80MEIuis+
HtLdGNGU8Cj8kUesPfc/OEbNRcbedY5iQHsc+t5bEN0GV6gkLIp0="
COM1>
136

3CommandLineReference
sou setGalOSNMAUsage Mode MTRoot(65)
gou getGalOSNMAUsage
off
loose
strict
RxControl:Navigation>AdvancedUserSettings>GalileoOSNMA>Settings
UsethiscommandtoconfiguretheOSNMAprocessingofthereceiver.
Bydefault,theModeargumentissettooffandtheauthenticationfunctionisswitchedoff.
No OSNMA authentication checking is being performed and no authentication results pre-
sented.
Inloosemode, authenticationresultsarereportedintheGALAuthStatusSBFblockand
used for those satellites supported by OSNMA. In case authentication fails for a particular
satellite,itisexcludedfromthePVT.Inallothercases(authenticationsuccessfulorunknown),
itisusedinthePVT.
Instrictmode,onlyprovenauthenticsatellitesareincludedinthePVT.Satellitesforwhich
authenticationisnotavailable(e.g. BeiDousatellites)orwhichhavenotbeenverifiedyetare
excluded. ThereportedPVTsolutionissolelybasedonauthenticatedsatellites.
AnotherdifferencebetweenlooseandstrictmodesistheusageofanNTPtimeserver.
In loose mode, NTP access is optional. In strict mode, it is mandatory. See also the
setNTPClientcommand.
The MTRoot argument allows users to specify the root of the Merkle Tree used to validate
newpublickeys. Theformatisanhexademicalstringrepresentingthebitsofthekey. Thisis
onlyneededinsimulatedenvironments. WhenusingthereceiverforliveOSNMAoperation,
noMerkleRootkeyshouldbespecified(theargumentshouldbeleftblank).
Example
COM1> sou, strict <CR>
$R: sou, strict
GalOSNMAUsage, strict, ""
COM1>
COM1> sou, loose,
AB20435CB64A837C8EACC6FF427416433DFE715F1607D361236A2C163B9E0A5A
<CR>
$R: sou, loose,
"AB20435CB64A837C8EACC6FF427416433DFE715F1607D361236A2C163B9E0A5A
"
GalOSNMAUsage, loose,
"AB20435CB64A837C8EACC6FF427416433DFE715F1607D361236A2C163B9E0A5A
"
COM1>
137

3CommandLineReference
| 3.2.8                  | Attitude |     |        | Determination |              |     |              |     |
| ---------------------- | -------- | --- | ------ | ------------- | ------------ | --- | ------------ | --- |
| sal setAntennaLocation | Antenna  |     |        |               |              |     |              |     |
|                        |          |     | Mode   | DeltaX        | DeltaY       |     | DeltaZ       |     |
| gal getAntennaLocation | Antenna  |     |        |               |              |     |              |     |
|                        | +Base    |     | auto   | -1000.0000    | -1000.0000   |     | -1000.0000   |     |
|                        | all      |     | manual | ...0.0000     | ...0.0000    |     | ...0.0000    |     |
|                        |          |     |        | ...1000.0000  | ...1000.0000 |     | ...1000.0000 |     |
|                        |          |     |        | m             | m            |     | m            |     |
RxControl:Navigation>PositioningMode>GNSSAttitude
Usethiscommandtodefine/inquiretherelativelocationoftheantennasinthevehicleref-
erence frame in the context of attitude determination. See appendix A for a description of
thevehiclereferenceframe.
The attitude of a vehicle (more precisely the heading and pitch angles) can be determined
from the orientation of the baseline between two antennas attached to the vehicle. These
twoantennasmustbeconnectedtotworeceiversconfiguredinmoving-baseRTKoperation.
UsethecommandsetGNSSAttitudetoenableattitudedetermination.
In moving-base attitude, setAntennaLocation should be invoked at the rover receiver
with the Antenna argument set to Base to specify the relative position of the base antenna
withrespecttotheroverantenna.
In auto mode, the receiver determines the attitude angles assuming that the baseline be-
tweentheantennaARPsisparalleltothelongitudinalaxisofthevehicle, andthatthebase
antennaisinfrontoftheroverantenna(i.e. towardsthedirectionofmovement). Thelength
ofthebaselineisautomaticallycomputedbythereceiver,andthebaselinemaybeflexible.
| TheDeltaX,DeltaY |     | andDeltaZ |     | argumentsareignoredinautomode. |     |     |     |     |
| ---------------- | --- | --------- | --- | ------------------------------ | --- | --- | --- | --- |
Inmanualmode,theusercanspecifytheexactpositionofthebaseantennawithrespectto
theroverantennainthevehiclereferenceframe. Selectingmanualmodeimpliesthatthe
baselineisrigid. TheDeltaX,DeltaY andDeltaZ coordinatesareARP-to-ARP.
Example
Inthecaseofmoving-baseattitudedetermination,ifthemoving-baseantennaislocatedone
metertotheleftoftheroverantenna,and10cmbelow,youshoulduse:
|     | sal, | Base, | manual, | 0,  | -1, 0.1 | <CR> |     |     |
| --- | ---- | ----- | ------- | --- | ------- | ---- | --- | --- |
COM1>
| $R:              | sal, Base, |     | manual, | 0, 1,   | 0.1     |     |          |        |
| ---------------- | ---------- | --- | ------- | ------- | ------- | --- | -------- | ------ |
| AntennaLocation, |            |     | Base,   | manual, | 0.0000, |     | -1.0000, | 0.1000 |
COM1>
138

3CommandLineReference
| sto setAttitudeOffset | Heading | Pitch |     |
| --------------------- | ------- | ----- | --- |
gto getAttitudeOffset
|     | -360.000...0.000-90.000 | ...0.000     |     |
| --- | ----------------------- | ------------ | --- |
|     | ...360.000deg           | ...90.000deg |     |
RxControl:Navigation>PositioningMode>GNSSAttitude
Use this command to specify the offsets that the receiver applies to the computed attitude
angles.
The attitude of a vehicle can be determined from the orientation of the baseline between
twoantennasattachedtothevehicle. Bydefault,thereceiverdeterminestheattitudeangles
assuming that the baseline between the antenna ARPs is parallel to the longitudinal axis of
thevehicle.Attitudebiasesappearwhenthisisnotthecase. Theusercanusethiscommand
to provide the value of the biases, such that the receiver can compensate for them before
outputtingtheattitude.
Thereceiversubtractstheprovidedbiasesfromtheattitudeanglesbeforeencodingthemin
NMEAorintheAttEulerSBFblock.
Another way to avoid attitude biases is to provide the accurate position of the antennas in
thevehiclereferenceframe. SeethecommandsetAntennaLocationformoredetails.
Example
|     | COM1> sto,      | 93.2, -0.4<CR> |        |
| --- | --------------- | -------------- | ------ |
|     | $R: sto, 93.2,  | -0.4           |        |
|     | AttitudeOffset, | 93.200,        | -0.400 |
COM1>
139

3CommandLineReference
sga setGNSSAttitude Source
gga getGNSSAttitude
none
MovingBase
RxControl:Navigation>PositioningMode>GNSSAttitude
Usethiscommandtodefine/inquirethewayGNSS-basedattitudeiscomputed.
The attitude of a vehicle (more precisely the heading and pitch angles) can be determined
fromtheorientationofthebaselinebetweentwoantennasattachedtothevehicle. Seealso
thesetAntennaLocationcommand.
TheSourceargumentspecifieshowtocomputetheGNSS-basedattitude:
Source Description
none GNSSattitudecomputationisdisabled.
MovingBase Attitudeiscomputedfromthebaselinebetweenantennascon-
nected to two receivers configured in moving-base RTK opera-
tion(moving-baseattitude).
Example
COM1> sga, MovingBase<CR>
$R: sga, MovingBase
GNSSAttitude, none
COM1>
140

3CommandLineReference
| 3.2.9 | Datum | Definition |     |     |     |     |     |     |
| ----- | ----- | ---------- | --- | --- | --- | --- | --- | --- |
sgd setGeodeticDatum
TargetDatum
ggd getGeodeticDatum
WGS84
ETRS89
NAD83
NAD83_PA
NAD83_MA
GDA94
GDA2020
Default
User1
User2
RxControl:Navigation>ReceiverOperation>Position>Datum
Usethiscommandtodefinethedatumtowhichyouwantthecoordinatestorefer.
| TargetDatum |     |     | Description                         |     |     |     |     |     |
| ----------- | --- | --- | ----------------------------------- | --- | --- | --- | --- | --- |
| WGS84       |     |     | EquivalenttoDefault                 |     |     |     |     |     |
| ETRS89      |     |     | EuropeanETRS89(ETRF2000realization) |     |     |     |     |     |
NAD83(2011),NorthAmericanDatum(2011)
NAD83
| NAD83_PA |     |     | NAD83(PA11),NorthAmericanDatum,Pacificplate(2011)  |     |     |     |     |     |
| -------- | --- | --- | -------------------------------------------------- | --- | --- | --- | --- | --- |
| NAD83_MA |     |     | NAD83(MA11),NorthAmericanDatum,Marianasplate(2011) |     |     |     |     |     |
GDA94(2010),GeocentricDatumofAustralia(2010)
GDA94
| GDA2020 |     |     | GDA2020,GeocentricDatumofAustralia2020 |     |     |     |     |     |
| ------- | --- | --- | -------------------------------------- | --- | --- | --- | --- | --- |
Default Default datum, which depends on the positioning mode as ex-
|     |     |     | plained | below except | when | a built-in local | coordinate | opera- |
| --- | --- | --- | ------- | ------------ | ---- | ---------------- | ---------- | ------ |
tionismanuallyselectedwiththesetLocalCoordOperation
|     |     |     | command. | In that | case, the datum | is set | accordingly | to the se- |
| --- | --- | --- | -------- | ------- | --------------- | ------ | ----------- | ---------- |
lectedcoordinateoperation.
User1 First user-defined datum. The corresponding transformation
|     |     |     | parameters      | must | be specified | by the                 | setUserDatum | and    |
| --- | --- | --- | --------------- | ---- | ------------ | ---------------------- | ------------ | ------ |
|     |     |     | setUserDatumVel |      | commands,    | while thecorresponding |              | ellip- |
soidmustbedefinedbythesetUserEllipsoidcommand.
| User2 |     |     | Seconduser-defineddatum |     |     |     |     |     |
| ----- | --- | --- | ----------------------- | --- | --- | --- | --- | --- |
By default (argument set to Default), the datum depends on the positioning
TargetDatum
mode.ForstandaloneandSBASpositioning,thecoordinatesrefertoaglobaldatum:WGS84
orITRF(recentrealisationsofWGS84andITRFarecloselyalignedandthereceiverconsiders
them equivalent). When using PPP corrections, the coordinates refer to ITRF. When using
DGNSSorRTKcorrectionsfromaregionalDGNSS/RTKprovider,thecoordinatesusuallyrefer
| toaregionaldatum(e.g. |     | ETRS89inEuropeorNAD83inNorthAmerica). |     |     |     |     |     |     |
| --------------------- | --- | ------------------------------------- | --- | --- | --- | --- | --- | --- |
With this command, the user can select the datum the coordinates should refer to. In case
you are using corrections from a regional DGNSS/RTK provider, the datum to be specified
heremustbethedatumusedbyyourcorrectionprovider.
Whenanon-defaultdatumisselected, thereceivertransformsthecoordinatesobtainedin
standalone, SBAS and PPP modes to the specified datum. Positions obtained using local
141

3CommandLineReference
or regional DGNSS/RTK corrections are not transformed, as it is assumed that the selected
datumistheoneusedbytheDGNSS/RTKprovider.
Inthecurrentfirmwareversion,theWGS84valuefortheTargetDatumargumenthasnoeffect,
butitiskeptforbackwardscompatibilityreasons.SettingTargetDatumtoWGS84isequivalent
tosettingittoDefault.
Example
COM1> sgd, ETRS89 <CR>
$R: sgd, ETRS89
GeodeticDatum, ETRS89
COM1>
142

3CommandLineReference
| sud setUserDatum |     | Datum | Tx  | Ty  | Tz  |     | Rx  | Ry  | Rz  | D   |
| ---------------- | --- | ----- | --- | --- | --- | --- | --- | --- | --- | --- |
| gud getUserDatum |     | Datum |     |     |     |     |     |     |     |     |
+User1 -2000000.00 -2000000.00 -2000000.00 -100.0000 -100.0000 -100.0000 -100.00000
...0.00 ...0.00 ...0.00 ...0.0000 ...0.0000 ...0.0000 ...0.00000
+User2
...2000000.00 ...2000000.00 ...2000000.00 ...100.0000 ...100.0000 ...100.0000 ...100.00000
|     |     | all | mm  | mm  | mm  |     | mas | mas | mas | ppb |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
RxControl:Navigation>ReceiverOperation>Position>Datum
Use these commands to define datum transformation parameters from the global
WGS84/ITRFdatumtotheuserdatumidentifiedbythefirstargument.
ThereceiverappliesthelinearizedformoftheHelmertsimilaritytransformation. Thecoor-
dinatesinWGS84/ITRFaretransformedtotheuserdatumusingthefollowingformula:
|     |     |     |    |     |     |     |     |         |     |     |
| --- | --- | --- | ---- | ---- | ----- | --- | --- | ---------- | --- | --- |
|     |     |     | X    | T    | D+1   | −R  | R   | X          |     |     |
|     |     |     |      |      | x     |     | z y |            |     |     |
|     |     |     |    |     |     |     |     |         |     |     |
|     |     |     | Y  | = T | + R | D+1 | −R  | .Y      |     |     |
|     |     |     |      |      | y z   |     | x   |            |     |     |
|     |     |     |    |     |     |     |     |         |     |     |
|     |     |     | Z    | T    | −R    | R   | D+1 | Z          |     |     |
|     |     |     |      |      | z     | y   | x   |            |     |     |
|     |     |     | User |      |       |     |     | WGS84/ITRF |     |     |
where T , T and T are the three translation components, R , R and R are the rotation
|     |     | x   | y z |     |     |     |     | x y | z   |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
angles and D is the scale factor. Note that the rotation angles are expressed in radians in
the above formula, but they must be provided in milliarcsecond (1 mas = 2π/360/3600000
radians)intheargumentsofthecommand. Thesignconventioncorrespondstothatofthe
|     | IERSConventions(2010),TechnicalNoteNo. |     |     |     |     | 36. |     |     |     |     |
| --- | -------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
The time derivative of the transformation parameters can be specified with the command
setUserDatumVel.
Forthereceivertoapplythetransformationparameters,thecorrespondinguserdatummust
beselectedinthesetGeodeticDatumcommand.
Example
|     | COM1> | sud, | User1, | 52.1, | 49.3, | -58.5, | 0.891, | 5.390, | -8.712, |     |
| --- | ----- | ---- | ------ | ----- | ----- | ------ | ------ | ------ | ------- | --- |
1.34<CR>
$R: sud, User1, 52.1, 49.3, -58.5, 0.891, 5.390, -8.712, 1.34
UserDatum, User1, 52.10, 49.30, -58.50, 0.8910, 5.3900, -8.7120,
1.34000
COM1>
143

3CommandLineReference
sudv setUserDatumVel Datum TxVel TyVel TzVel RxVel RyVel RzVel DVel RefYear
gudv getUserDatumVel Datum
+User1 -2000.00 ...0.00-2000.00 ...0.00-2000.00 ...0.00-10.0000 -10.0000 -10.0000 -1.00000 1900.00
...2000.00mm/yr...20000.00 ...2000.00mm/yr...0.0000 ...0.0000 ...0.0000 ...0.00000 ...2000.00
+User2
mm/yr ...10.0000 ...10.0000 ...10.0000 ...1.00000ppb/yr...2100.00 yr
all mas/yr mas/yr mas/yr
RxControl:Navigation>ReceiverOperation>Position>Datum
Use these commands to define the time derivative of the seven datum transformation pa-
rametersdefinedwiththesetUserDatumcommand.
For instance, TxVel is the yearly change of the X-translation component. At the epoch
specified with RefYear (in decimal years), the X-translation component is Tx as defined in
setUserDatum. Oneyearlater,theX-translationcomponentisTx+TxVel,etc.
Refer to the setUserDatum command for a description of the datum transformation for-
mulaimplementedinthereceiver.
Example
COM1> sudv, User1, 0.1, 0.1, -1.8, 0.081, 0.49, -0.792, 0.08,
2000<CR>
$R: sudv, User1, 0.1, 0.1, -1.8, 0.081, 0.49, -0.792, 0.08, 2000
UserDatumVel, User1, 0.10, 0.10, -1.80, 0.0810, 0.4900, -0.7920,
0.08000, 2000.00
COM1>
144

3CommandLineReference
| sue setUserEllipsoid |     | Datum  |                | A   | Invf             |     |     |
| -------------------- | --- | ------ | -------------- | --- | ---------------- | --- | --- |
| gue getUserEllipsoid |     | Datum  |                |     |                  |     |     |
|                      |     | +User1 | 6300000.000    |     | 290.000000000    |     |     |
|                      |     |        | ...6378137.000 |     | ...298.257223563 |     |     |
+User2
|     |     |     | ...6400000.000 |     | ...305.000000000 |     |     |
| --- | --- | --- | -------------- | --- | ---------------- | --- | --- |
|     |     | all | m              |     |                  |     |     |
RxControl:Navigation>ReceiverOperation>Position>Datum
UsethesecommandstodefinetheellipsoidassociatedwiththeUser1orUser2datum.
aisthereferenceellispoidsemi-majoraxisandInvf istheinverseoftheflattening.
SeealsothesetGeodeticDatumandthesetUserDatumcommands.
Example
|     | COM1>          | sue, | User1, |          | 6378388,     | 297 <CR> |               |
| --- | -------------- | ---- | ------ | -------- | ------------ | -------- | ------------- |
|     | $R:            | sue, | User1, | 6378388, |              | 297      |               |
|     | UserEllipsoid, |      |        | User1,   | 6378388.000, |          | 297.000000000 |
COM1>
145

3CommandLineReference
| 3.2.10                       |     | Transformation |        |     |        | to  | Local | Coordinates |         |         |                 |
| ---------------------------- | --- | -------------- | ------ | --- | ------ | --- | ----- | ----------- | ------- | ------- | --------------- |
| smth setENHTransfoHorizontal |     | TransfoID      |        |     |        |     |       |             |         |         |                 |
|                              |     |                | DeltaE |     | DeltaN | E0  |       | N0          | AlphaEE | AlphaEN | AlphaNE AlphaNN |
| gmth getENHTransfoHorizontal |     | TransfoID      |        |     |        |     |       |             |         |         |                 |
+lt1 -250.0000 -250.0000 -8000000.0000 -8000000.0000 -1000.0000 -1000.0000 -1000.0000 -1000.0000
all ...0.0000 ...0.0000 ...0.0000 ...0.0000 ...0.0000 ...0.0000 ...0.0000 ...0.0000
...250.0000 ...250.0000 ...8000000.0000...8000000.0000...1000.0000 ...1000.0000 ...1000.0000 ...1000.0000
|     |     |     | m   |     | m   | m   |     | m   | ppm | ppm | ppm ppm |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ------- |
RxControl:Navigation>ReceiverOperation>Position>LocalTransformations
This command defines how to adjust the easting and northing coordinates if a
plane grid coordinate adjustment is enabled with the ENHTransfo argument of the
setLocalCoordOperationcommand.
Ifenabled,thereceiverappliesthefollowingtransformationaslaststepinthecomputation
oftheeastingandnorthing,priortooutputtingtheminthePosProjectedSBFblock:
|     |     |     | (cid:32) (cid:33) | (cid:32) | (cid:33) (cid:32) | (cid:33) | (cid:32) | (cid:33) | (cid:32) | (cid:33) |     |
| --- | --- | --- | ----------------- | -------- | ----------------- | -------- | -------- | -------- | -------- | -------- | --- |
|     |     |     | E                 | E        |                   | δE       | α        | α        | E −E     |          |     |
|     |     |     | T                 | =        | S +               | +        | EE       | EN       | . S      | 0        |     |
|     |     |     | N                 | N        |                   | δN       | α        | α        | N −N     |          |     |
|     |     |     | T                 |          | S                 |          | NE       | NN       | S        | 0        |     |
whereE andN aretheeastingandnorthingpriortothetransformation,andtheotherpa-
|     | S   | S   |     |     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
rametersaretheargumentsofthiscommand. Notethatthealphaargumentsareexpressed
inppm.
Example
COM1> smth, lt1, 10.904, 10.904, 156.341, 1.3, 1.34, 1.34, 1.34,
1.34<CR>
$R: smth, lt1, 10.904, 10.904, 156.341, 1.3, 1.34, 1.34, 1.34, 1.34
ENHTransfoHorizontal, lt1, 10.9040, 10.9040, 156.3410, 1.3000,
|     | 1.3400, |     | 1.3400, | 1.3400, |     | 1.3400 |     |     |     |     |     |
| --- | ------- | --- | ------- | ------- | --- | ------ | --- | --- | --- | --- | --- |
COM1>
146

3CommandLineReference
smtv setENHTransfoVertical TransfoID DeltaH E0 N0 AlphaHE AlphaHN
| gmtv getENHTransfoVertical | TransfoID |     |           |     |               |               |            |            |     |     |
| -------------------------- | --------- | --- | --------- | --- | ------------- | ------------- | ---------- | ---------- | --- | --- |
|                            | +lt1      |     | -250.0000 |     | -8000000.0000 | -8000000.0000 | -1000.0000 | -1000.0000 |     |     |
|                            |           |     | ...0.0000 |     | ...0.0000     | ...0.0000     | ...0.0000  | ...0.0000  |     |     |
all
|     |     |     | ...250.0000 |     | ...8000000.0000 | ...8000000.0000 | ...1000.0000 | ...1000.0000 |     |     |
| --- | --- | --- | ----------- | --- | --------------- | --------------- | ------------ | ------------ | --- | --- |
|     |     |     | m           |     | m               | m               | ppm          | ppm          |     |     |
RxControl:Navigation>ReceiverOperation>Position>LocalTransformations
Thiscommanddefineshowtoadjusttheheightcoordinateifaplanegridcoordinateadjust-
| ment is | enabled | with | the |            |     | argument | of the |                        |     | com- |
| ------- | ------- | ---- | --- | ---------- | --- | -------- | ------ | ---------------------- | --- | ---- |
|         |         |      |     | ENHTransfo |     |          |        | setLocalCoordOperation |     |      |
mand.
Ifenabled,thereceiverappliesthefollowingtransformationaslaststepinthecomputation
oftheheight,priortooutputtingitintheAltfieldofthePosProjectedSBFblock:
|     |     |     | H   | = H | +δH +α | (E  | −E )+α | (N −N ) |     |     |
| --- | --- | --- | --- | --- | ------ | --- | ------ | ------- | --- | --- |
|     |     |     | T   | S   |        | HE  | S 0    | HN S 0  |     |     |
whereE ,N andH aretheeasting,northingandheightbeforetransformation,inmeters,
S S S
and the other parameters are the arguments of this command. Note that the and
alphaHE
alphaHNargumentsareexpressedinppm.
Example
| COM1>               | smtv, | lt1, | 10.904, |      | 156.341, |      | 1.3,      | 1.34, 1.34<CR> |         |     |
| ------------------- | ----- | ---- | ------- | ---- | -------- | ---- | --------- | -------------- | ------- | --- |
| $R: smtv,           |       | lt1, | 10.904, |      | 156.341, | 1.3, | 1.34,     | 1.34           |         |     |
| ENHTransfoVertical, |       |      |         | lt1, | 10.9040, |      | 156.3410, | 1.3000,        | 1.3400, |     |
1.3400
COM1>
147

3CommandLineReference
slco setLocalCoordOperation OpName(100) ENHTransfo
glco getLocalCoordOperation
NETWORK none
lt1
RxControl:Navigation>ReceiverOperation>Position>LocalTransformations
Use this command to define the set of operations needed to obtain coordinates in a local
coordinatereferencesystem(CRS).ThecoordinatesinthelocalCRScanbegeodeticcoordi-
nates(latitude,longitudeandlocalheight)reportedinthePosLocalSBFblock,and/orplane
gridcoordinates(easting,northing)reportedinthePosProjectedSBFblock.
The list of possible operations, i.e. the list of valid values for the OpName argument, is re-
turned by the lstLocalCoordOperations command. The list contains at least two en-
tries: NONE,whichdisablesthelocaloperations, andNETWORK,whichinstructsthereceiver
tousetheoperationsetprovidedbytheDGNSS/RTKserviceprovider. Inaddition,anumber
ofbuilt-inoperationsarealsoavailable. TheNETWORKoperationisthedefault.
If the OpName argument does not match any entry in the list returned by
lstLocalCoordOperations,NONEisassumed.
WhenselectingtheNETWORKmode,itisrecommendedtospecifytheregionaldatuminwhich
thenetworkoperates,usingthesetGeodeticDatumcommand. Thisallowsthereceiverto
continuetooutputlocalcoordinatesduringRTK/DGNSSoutageswithoutdatumshiftissues.
Thisisnotneededwhenselectingoneofthebuilt-inoperations.
In some cases, a final adjustment is still needed to obtain accurate plane grid coordinates.
TheENHTransfoargumentcanbeusedforthatpurpose. Itselectsalocaltransformationto
beappliedasfinalstepinthecomputationoftheeasting,northingandlocalheight. Thecor-
respondingtransformationparametersmustbesetwiththesetENHTransfoHorizontal
andsetENHTransfoVerticalcommands. Bydefault,thisfinaladjustmentisdisabled.
Example
COM1> slco, NONE, lt1<CR>
$R: slco, NONE, lt1
LocalCoordOperation, NONE, lt1
COM1>
148

3CommandLineReference
| llc lstLocalCoordOperations | Operation |     |     |     |     |
| --------------------------- | --------- | --- | --- | --- | --- |
Overview
Use this command with the argument set to to get a list of all built-in
|     |     |     | Operation Overview |     |     |
| --- | --- | --- | ------------------ | --- | --- |
localcoordinateoperations. SeealsothesetLocalCoordOperationcommand.
Example
| COM1>    | llc, Overview | <CR> |                     |            |     |
| -------- | ------------- | ---- | ------------------- | ---------- | --- |
| $R; llc, | Overview      |      |                     |            |     |
| ... Here | comes the     | list | of known coordinate | operations | ... |
COM1>
149

3CommandLineReference
3.2.11 Timing and Time Management
scst setClockSyncThreshold Threshold StartupSync
gcst getClockSyncThreshold
ClockSteering off
usec500 on
msec1
msec2
msec3
msec4
msec5
RxControl:Navigation>ReceiverOperation>Timing
Use these commands to define/inquire the maximum allowed offset between the receiver
internalclockandthesystemtimedefinedbythesetTimingSystemcommand.
If the argument ClockSteering is selected, the receiver internal clock is continuously
steered to the system time to within a couple of nanoseconds. Clock steering accuracy is
dependentonthesatellitevisibility,anditisrecommendedtoonlyenableitunderopen-sky
conditions.
Ifanyotherargumentisselected,theinternalclockisleftfreerunning. Synchronizationwith
the system time is done through regular millisecond clock jumps. More specifically, when
the receiver detects that the time offset is larger than Threshold, it initiates a clock jump of
anintegernumberofmillisecondstore-synchroniseitsinternalclockwiththesystemtime.
TheseclockjumpshavenoinfluenceonthegenerationofthexPPSpulses: thexPPSpulses
arealwaysmaintainedwithinafewnanosecondsfromtherequestedtime,regardlessofthe
valueoftheThresholdargument.
The StartupSync argument can be used to force the receiver to start with a small clock bias
value (less than 100ns). This setting will only have effect at the next reset or reboot of the
receiver. So, when enabling startup synchronization (StartupSync set to on), do not forget
tosavetheconfigurationinthebootconfigurationfilewiththeexeCopyConfigFilecom-
mand.
Thisargumenthasnoeffectwhenclocksteeringisenabled.
Refertosection2.3foramoredetaileddescriptionofthetimekeepinginyourreceiver.
Example
COM1> scst, msec1, off<CR>
$R: scst, msec1, off
ClockSyncThreshold, msec1, on
COM1>
150

3CommandLineReference
| sep setEventParameters |     | Event   |     | Polarity | Delay       |     |     |     |
| ---------------------- | --- | ------- | --- | -------- | ----------- | --- | --- | --- |
| gep getEventParameters |     | Event   |     |          |             |     |     |     |
|                        |     | +EventA |     | Low2High | -500.000000 |     |     |     |
...0.000000
|     |     | +EventB |     | High2Low |     |     |     |     |
| --- | --- | ------- | --- | -------- | --- | --- | --- | --- |
...500.000000
|     |     | all |     |     | ms  |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
RxControl:Navigation>ReceiverOperation>Timing
Use these commands to define/inquire the polarity of the electrical transition on which the
receiverwillreactonitsEventinput(s). Thepolarityofeacheventpincanbesetindividually
|     | orsimultaneouslybyusingthevalueallfortheEvent |     |     |     |     |     | argument. |     |
| --- | --------------------------------------------- | --- | --- | --- | --- | --- | --------- | --- |
Thecommandalsoallowsdefiningatimedelayforeachevent. Thiscanbehandywhenthe
electrical transition at the event pin is not synchronous with the actual event that needs to
betimed. Forexample,iftheelectricaltransitionoccurs100millisecondspriortotheactual
eventofinterest,theDelay argumentmustbesetto100. ispositivewhentheeventof
Delay
interestoccursaftertheelectricaltransition,andnegativeotherwise.
The event time (corrected by the specified delay) is available in the ExtEvent SBF
|     | block. | The | position | at that | time | is available | in the | and |
| --- | ------ | --- | -------- | ------- | ---- | ------------ | ------ | --- |
ExtEventPVTCartesian
ExtEventPVTGeodetic SBF blocks and the attitude angles in the ExtEventAttEuler
SBFblock. Bewarethat, whenusinglargeDelay valuesinhigh-dynamicsconditions, thepo-
sitionaccuracymaydegrade.
Notethat,whenaneventpinisconfiguredinTimeSyncmodewiththesetTimeSyncSource
command,thefunctionalityofthepinchanges:theDelayargumenthasnoeffect,andnoSBF
blocks are generated upon electrical transitions. See the setTimeSyncSource command
fordetails.
Example
|     | COM1>            | sep, | EventA, |           | High2Low, | 10<CR>    |           |     |
| --- | ---------------- | ---- | ------- | --------- | --------- | --------- | --------- | --- |
|     | $R: sep,         |      | EventA, | High2Low, |           | 10        |           |     |
|     | EventParameters, |      |         | EventA,   |           | High2Low, | 10.000000 |     |
COM1>
151

3CommandLineReference
| snc setNtpClient | Mode | Server(40) |
| ---------------- | ---- | ---------- |
gnc getNtpClient
|     | on  | default |
| --- | --- | ------- |
off
RxControl:Navigation>ReceiverOperation>Timing
Use this command to configure the retrieval of the time from an external NTP time server.
Gettingthetimefromanexternalsourcecanhelpthereceivertoperformsomesanitychecks
on the signal received from the GNSS satellites. It is fully optional, except in case of strict
OSNMAoperation(seethesetGalOSNMAUsagecommand).
IfModeison,thereceiverwillattempttogetthecurrenttimefromtheNTPserverspecified
| withtheServer |     | argument. |
| ------------- | --- | --------- |
TheServer argumentacceptsahostnameorarawIPaddress. Ifsetto"default",aserver
isautomaticallyselectedbythereceiver.
AccessingtheNTPserverrequiresthereceivertohaveaccesstotheInternet. Ifthereceiver
isnotconnectedtoanetwork,theaccessfailswithnoerrormessage.
Example
| COM1> | snc,       | on, pool.ntp.org<CR> |
| ----- | ---------- | -------------------- |
| $R:   | snc, on,   | pool.ntp.org         |
|       | NtpClient, | on, pool.ntp.org     |
COM1>
152

3CommandLineReference
sntp setNTPServer Enable
gntp getNTPServer
off
on
RxControl:Navigation>ReceiverOperation>Timing
Usethiscommandtoenableordisablethebuilt-inNTP(NetworkTimeProtocol)server.
Whenenabled,theNTPserveracceptsUDPtimestamprequestsonportnumber123.
Example
COM1> sntp, on<CR>
$R: sntp, on
NTPServer, on
COM1>
153

3CommandLineReference
spps setPPSParameters Interval Polarity Delay TimeScale MaxSyncAge PulseWidth
gpps getPPSParameters
off Low2High -1000000.00 GPS 0...60...3600s0.000001
...0.00 ...5.000000
msec10 High2Low Galileo
...1000000.00ns ...1000.000000
msec20 BeiDou ms
msec50 GLONASS
msec100 UTC
msec200 RxClock
msec250
msec500
sec1
sec2
sec4
sec5
sec10
sec30
sec60
RxControl:Navigation>ReceiverOperation>Timing
Usethesecommandstodefine/inquiretheparametersofthex-pulse-per-second(xPPS)out-
put. Refertosection1.18foradditionalinformationonthexPPSfunctionality.
The Interval argument specifies the time interval between the pulses. A special value "off"
isdefinedtodisablethexPPSsignal.
ThePolarity argumentdefinesthepolarityofthexPPSsignal.
The Delay argument can be used to compensate for the overall signal delays in the system
(includingantenna,antennacableandxPPScable).SettingDelaytoahighervaluecausesthe
xPPSpulsetobegeneratedearlier. Forexample,iftheantennacableisreplacedbyalonger
one, the overall signal delay could be increased by, say, 20 ns. If Delay is left unchanged,
the xPPS pulse will come 20 ns too late. To re-synchronize the xPPS pulse, Delay has to be
increased by 20 ns. Note that the Delay argument of setPPSParameters only changes
the position of the xPPS pulse with no other effect on the receiver. An alternative way of
compensatingforsignaldelaysisbyusingthesetCalibCommonDelaycommand.Withthat
command, the delay is compensated at pseudorange level, indirectly affecting the position
ofthexPPSpulse.
ThexPPSpulsesarealignedwiththetimesystemsetwiththeTimeScaleargument. RxClock
correspondstothereceivertimescale. WhensettingTimeScaletoRxClock,thexPPSpulses
aresynchronouswiththeinternalmeasurementepochs.
The xPPS timing information is derived primarily from the satellites of the system selected
withtheTimeScaleargument. Ifthereisnosatellitefromthatsystemavailable,thereceiver
willuseinformationfromotherconstellationstomaintainthecontinuityofthepulses. Ifall
satellitesignalsareblocked,thexPPSpulseswillcontinuetobegeneratedforadurationset
with the MaxSyncAge argument. If MaxSyncAge is set to 0, or if TimeScale is set to RxClock,
thistimeoutisdisabled.
ThePulseWidthargumentsetsthedurationofthePPSpulse.Notethatthereceiverwillalways
stopthepulseshortlybeforethestartofthenextpulse,eveniftherequestedPulseWidthis
longerthantheintervalbetweenpulses.
Notethat,whenIntervalisoff,thePPSbehavesasageneral-purposeoutput. Itslevelislow
ifPolarity isLow2High,andhighifitisHigh2Low. Theotherargumentshavenoeffect.
154

3CommandLineReference
Example
| COM1>          | spps, sec1, | High2Low, | 23.40,    | GPS,   | 60, 0.1<CR>       |
| -------------- | ----------- | --------- | --------- | ------ | ----------------- |
| $R: spps,      | sec1,       | High2Low, | 23.40,    | GPS,   | 60, 0.1           |
| PPSParameters, |             | sec1,     | High2Low, | 23.40, | GPS, 60, 0.100000 |
COM1>
155

3CommandLineReference
sptp setPTPServer Enable
gptp getPTPServer
off
on
RxControl:Navigation>ReceiverOperation>Timing
Usethiscommandtoenableordisablethebuilt-inPTP(PreciseTimeProtocol)server.
When enabled, the PTP server will broadcast the time on the local network using the UDP
transportprotocol.
Example
COM1> sptp, on<CR>
$R: sptp, on
PTPServer, on
COM1>
156

3CommandLineReference
stss setTimeSyncSource Source
gtss getTimeSyncSource
none
EventA
EventB
RxControl:Navigation>ReceiverOperation>Timing
UsethiscommandtosetwhicheventinputpintobeusedasTimeSyncinput.
WhenaneventpinisconfiguredasTimeSyncinput,thereceiverwillsynchronizeitsinternal
timebasetotheelectricaltransitionsonthatpin. Insteadofreportingthetimeofelectrical
transitions on the event pin in the ExtEvent SBF block, the receiver will synchronize itself
tothetransitions.
The transition polarity (rising or falling edge) is set with the setEventParameters com-
mand.
AtypicalusecaseoftheTimeSyncinputisinconjunctionwiththeREFINinput:thereceiveris
fedwitha10MHzfrequencyreferenceonitsREFINinput,andtoaone-per-secondtimepulse
on its TimeSync input. The 10 MHz frequency and the one-per-second time pulse originate
fromthesameclock.
Example
COM1> stss, EventB<CR>
$R: stss, EventB
TimeSyncSource, EventB
COM1>
157

3CommandLineReference
sts setTimingSystem System
gts getTimingSystem
Galileo
GPS
BeiDou
auto
RxControl:Navigation>ReceiverOperation>Timing
Usethesecommandstodefine/inquirethereferencetimesystemforthecomputationofthe
receiverclockbias.
As part of the PVT computation, the receiver determines the offset between its own time
(receiver time) and the time of the GNSS system specified with the System argument. This
offset is reported in the RxClkBias field of the PVTCartesian and PVTGeodetic SBF
blocks.
Note that at least one satellite of the selected system must be visible and tracked by the
receiver. OtherwisenoPVTwillbecomputed.
WhentheSystemargumentissettoauto,thereceiverautomaticallyselectstheGNSSsystem
accordingtotheavailabilityofsatellites. Thisistherecommendedsetting.
Example
COM1> sts, GPS<CR>
$R: sts, GPS
TimingSystem, GPS
COM1>
158

3CommandLineReference
3.2.12 Station Settings
smp setMarkerParameters MarkerName(60) MarkerNumber(20)MarkerType(20) StationCode(10) MonumentIdx ReceiverIdx CountryCode(3)
gmp getMarkerParameters
SEPT Unknown Unknown 0...9 0...9
RxControl:Navigation>ReceiverSetup>StationSettings
Usethesecommandstodefine/inquirethemarkerandstationparameters.
The set of allowed characters for the MarkerName argument and for the StationCode argu-
mentislimitedto:
_0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz
TheStationCodeargumentisthesitecodeassociatedtothestation(typicallyfourcharacters).
MonumentIdxcanbeusedtoidentifythemonumentwhentherearemultiplemonumentsat
the same station. ReceiverIdx can be used to identify the receiver when there are multiple
receiversatthesamemonument. Athree-letterISOcountrycodecanbespecifiedwiththe
CountryCodeargument.
If internal logging is enabled in one of the IGS file naming modes, the file name depends
on the settings of the setMarkerParameters command. Refer to the description of the
loggingcommands(setFileNaming,setRINEXLogging)fordetails.
TheparameterssetbythiscommandarecopiedintotheReceiverSetupSBFblock,which
definesthefilenameandtheheadercontentswhenconvertingSBFfilesintoRINEXwiththe
sbf2rinprogram.
Example
COM1> smp, Test, 356, GEODETIC, TST1, 0, 0, BEL<CR>
$R: smp, Test, 356, GEODETIC, TST1, 0, 0, BEL
MarkerParameters, Test, 356, GEODETIC, TST1, 0, 0, BEL
COM1>
159

3CommandLineReference
| soc setObserverComment | Comment(120) |     |     |     |
| ---------------------- | ------------ | --- | --- | --- |
goc getObserverComment
Unknown
RxControl:Navigation>ReceiverSetup>StationSettings
Usethesecommandstodefine/inquirethecontentoftheCommentSBFblock.
Examples
| COM1>            | soc, "Data  | taken with  | choke ring    | antenna"<CR>  |
| ---------------- | ----------- | ----------- | ------------- | ------------- |
| $R: soc,         | "Data taken | with choke  | ring antenna" |               |
| ObserverComment, |             | "Data taken | with choke    | ring antenna" |
COM1>
| COM1> | goc <CR> |     |     |     |
| ----- | -------- | --- | --- | --- |
$R: goc
| ObserverComment, |     | "Data taken | with choke | ring antenna" |
| ---------------- | --- | ----------- | ---------- | ------------- |
COM1>
160

3CommandLineReference
| sop setObserverParameters | Observer(20) Agency(40) |     |     |
| ------------------------- | ----------------------- | --- | --- |
gop getObserverParameters
|     | Unknown Unknown |     |     |
| --- | --------------- | --- | --- |
RxControl:Navigation>ReceiverSetup>StationSettings
Usethesecommandstodefine/inquiretheobservernameorID,andhis/heragency. These
parametersarecopiedintheReceiverSetupSBFblockandintheheaderofRINEXobser-
vationfiles.
ThelengthoftheargumentscomplieswiththeRINEXformatdefinition.
Examples
| COM1>               | sop, TestObserver, | TestAgency      | <CR>         |
| ------------------- | ------------------ | --------------- | ------------ |
| $R: sop,            | TestObserver,      | TestAgency      |              |
| ObserverParameters, |                    | "TestObserver", | "TestAgency" |
COM1>
| COM1> | gop <CR> |     |     |
| ----- | -------- | --- | --- |
$R: gop
| ObserverParameters, |     | "TestObserver", | "TestAgency" |
| ------------------- | --- | --------------- | ------------ |
COM1>
161

3CommandLineReference
| 3.2.13                            | General | Input/Output |
| --------------------------------- | ------- | ------------ |
| scia setCheckInternetAvailability | Mode    |              |
gcia getCheckInternetAvailability
off
on
RxControl:Communication>NetworkSettings>General
ThiscommandenablesordisablesthecontinuouscheckingofInternetaccess. Whenactive,
the check is done every 1 minute. Therefore, it may take up to 1 minute for changes in
Internetavailabilitytobereported.
Example
| COM1> scia, | on <CR> |     |
| ----------- | ------- | --- |
| $R: scia,   | on      |     |
CheckInternetAvailability, on
COM1>
162

3CommandLineReference
scs setCOMSettings Cd Rate DataBits Parity StopBits FlowControl
gcs getCOMSettings Cd
|     | +COM1 | baud1200  | bits8 |     | No  | bit1 | none    |
| --- | ----- | --------- | ----- | --- | --- | ---- | ------- |
|     | +COM2 | baud2400  |       |     |     |      | RTS|CTS |
|     | +COM3 | baud4800  |       |     |     |      |         |
|     | +COM4 | baud9600  |       |     |     |      |         |
|     | all   | baud19200 |       |     |     |      |         |
baud38400
baud57600
baud115200
baud230400
baud460800
baud500000
baud576000
baud921600
baud1000000
baud1152000
baud1500000
baud2000000
baud2500000
baud3000000
baud3500000
baud4000000
RxControl:Communication>COMPortSettings
Use these commands to define/inquire the communication settings of the receiver’s COM
ports. Bydefault,allCOMportsaresettoabaudrateof115200baud,using8data-bits,no
parity,1stop-bitandnoflowcontrol.
Dependingonyourreceiverhardware,itmaybethatnotallCOMportssupportflowcontrol.
PleaserefertothereceiverHardwareManualorUserManualtocheckwhichCOMportsare
equippedwiththeRTS/CTSlines.
Whenmodifyingthesettingsofthecurrentconnection,makesuretoalsomodifythesettings
ofyourterminalemulationprogramaccordingly.
Example
| COM1>        | scs, | COM1, baud19200, |            |        | bits8, | No,   | bit1, RTS|CTS<CR> |
| ------------ | ---- | ---------------- | ---------- | ------ | ------ | ----- | ----------------- |
| $R:          | scs, | COM1, baud19200, |            | bits8, | No,    | bit1, | RTS|CTS           |
| COMSettings, |      | COM1,            | baud19200, |        | bits8, | No,   | bit1, RTS|CTS     |
COM1>
163

3CommandLineReference
scda setCrossDomainWebAccess Mode
gcda getCrossDomainWebAccess
off
on
RxControl:Communication>NetworkSettings>General
Thiscommandenablesordisablestrueopenaccessacrossdomainboundariesaccordingto
theCORSspecification(Cross-OriginResourceSharing).
SettingtheModeargumenttoonenablesthecross-domainaccesstothereceiverwebserver,
and as such it allows external client applications (e.g. your own web application) to access
receiverdataviaHTTPrequests.PleasecontactSeptentriosupportforadditionalinformation
onthereceiver’sJavaScriptlibraries.
Example
COM1> scda, on <CR>
$R: scda, on
CrossDomainWebAccess, on
COM1>
164

3CommandLineReference
| sdcm setDaisyChainMode | DC   | Mode  |
| ---------------------- | ---- | ----- |
| gdcm getDaisyChainMode | DC   |       |
|                        | +DC1 | Raw   |
|                        | +DC2 | ASCII |
all
RxControl:Communication>Input/OutputSelection
Use this command to define how data is transferred in a daisy chain configured with the
setDataInOutcommand.
By default (Mode is Raw), incoming bytes are transferred in small chunks from the input to
theoutputconnector.
Insomecases,itispreferredtotransmitcompleteASCIIstringsatonce. Thiscanbedoneby
configuringthedaisychaininASCIImode. Astringisconsideredcompletewhenacarriage-
returnand/oraline-feedcharacterisreceived.
Example
| COM1>           | sdcm, | DC1, ASCII<CR> |
| --------------- | ----- | -------------- |
| $R: sdcm,       | DC1,  | ASCII          |
| DaisyChainMode, |       | DC1, ASCII     |
COM1>
165

3CommandLineReference
| sdio setDataInOut | Cd           | Input   | Output        | Show      |
| ----------------- | ------------ | ------- | ------------- | --------- |
| gdio getDataInOut | Cd           |         |               |           |
|                   | +DSK1        | none    | none          | (off)     |
|                   | +COM1        | CMD     | +RTCMv2       | (on)      |
|                   | +COM2        | RTCMv2  | +RTCMv3       | (waiting) |
|                   | +COM3        | RTCMv3  | +CMRv2        |           |
|                   | +COM4        | CMRv2   | +SBF          |           |
|                   | +USB1        | DC1     | +NMEA         |           |
|                   | +USB2        | DC2     | +ASCIIDisplay |           |
|                   | +IP10...IP17 | ASCIIIN | +DC1          |           |
|                   | +NTR1        | auto    | +DC2          |           |
|                   | +NTR2        |         | +Encapsulate  |           |
|                   | +NTR3        |         | +LBandBeam1   |           |
|                   | +NTR4        |         | +LBandBeam2   |           |
+IPS1
+IPS2
+IPS3
+IPS4
+IPS5
+IPR1
+IPR2
+IPR3
+IPR4
+IPR5
all
RxControl:Communication>Input/OutputSelection
Usethesecommandstodefine/inquirethetypeofdatathatthereceivershouldaccept/send
onagivenconnectiondescriptor(Cd-see1.1.5).
TheInputargumentisusedtotellthereceiverhowtointerpretincomingbytesontheconnec-
tionCd. Ifaconnectionistobeusedforreceivingusercommandsordifferentialcorrections
in RTCM or CMR format, it is recommended to leave it in the default auto input mode. In
thismode,thereceiverautomaticallydetectstheinputformat.
It is also possible to set the input format explicitly. CMD means that the connection is to
be used for user command input exclusively. RTCMv2, RTCMv3 and CMRv2 can be used to
manuallyselectthedifferentialcorrectionformat,overridingtheautodetection. ASCIIINis
usedforconnectionsreceivingfree-formattedASCIImessages,e.g. fromanexternalmeteo
sensor.
Inautomode,thereceiverautomaticallydetectstheCMD,RTCMv2,RTCMv3,orCMRv2for-
mats. Theotherinputformatsmustbespecifiedexplicitly.
A connection that is not configured in CMD mode or auto mode will be blocked for user
commands. Therearetwowaystore-enablethecommandinputonablockedconnection.
The first way is to reconfigure the connection by entering the command setDataInOut
fromanotherconnection. Thesecondwayistosendthe"escapesequence"consistingofa
successionoften"S"characterstotheblockedconnectionwithinatimeintervalshorterthan
5seconds.
A connection that is configured in mode will initially accept user commands and dif-
auto
ferential corrections. However, as soon as differential corrections have been detected, the
connectionisblockedforusercommandsuntiltheescapesequenceisreceived.
The argument is used to select the types of data allowed as output. The receiver
Output
supportsoutputtingdifferentdatatypesonthesameconnection. TheASCIIDisplayisa
166

3CommandLineReference
textual report of the tracking and PVT status at a fixed rate of 1Hz. It can be used to get a
quickoverviewofthereceiveroperation.
The LBandBeami option is to output the stream of bytes decoded from an L-Band beam
(not available for some proprietary streams). The Encapsulate option has the effect of
encapsulating all non-SBF output into the SBF block. For instance,
EncapsulatedOutput
setting the argument to NMEA+Encapsulate instructs the receiver to encapsulate
Output
allNMEAmessagesintotheEncapsulatedOutputSBFblock.
When opening an connection, the and modes are always reset to their
IPxx Input Output
defaultvalue.
DC1andDC2representtwointernalpipesthatcanbeusedtocreateadaisy-chain. Setthe
Input argument to DCi to connect the input of pipe i to the specified connection. Set the
OutputargumenttoDCitoconnecttheoutputofpipeitothespecifiedconnection.Thedaisy-
chain can operate in binary or ASCII mode, as configured with the setDaisyChainMode
command.
AftertheCd,InputandOutputarguments,anextraread-onlyShowargumentwillbereturned
inthecommandreply.Thislastargumentcantakethevalueon,offorwaiting,depending
onwhethertheconnectiondescriptorisopen,close,orwaitingforaconnection.
The Input argument is ignored for output-only connections, and the Output argument is ig-
| noredforinput-onlyconnections. |     | Seesection1.1.5fordetails. |
| ------------------------------ | --- | -------------------------- |
Notethatnotallinputconnectionscanacceptusercommands,checksection1.1.5fordetails.
Examples
| COM1>      | sdio, COM1, | CMD <CR>       |
| ---------- | ----------- | -------------- |
| $R: sdio,  | COM1, CMD   |                |
| DataInOut, | COM1,       | CMD, SBF, (on) |
COM1>
OnreceiversthathavethreeCOMports,tosetupatwo-waydaisy-chainbetweenCOM2and
COM3,i.e. tohaveallincomingbytesfromCOM2redirectedtoCOM3andallincomingbytes
fromCOM3redirectedtoCOM2,enterthefollowingcommandsfromaconnectiondifferent
thanCOM2andCOM3:
| COM1>      | sdio, COM2, | DC1, DC2 <CR>  |
| ---------- | ----------- | -------------- |
| $R: sdio,  | COM2, DC1,  | DC2            |
| DataInOut, | COM2,       | DC1, DC2, (on) |
| COM1>      | sdio, COM3, | DC2, DC1 <CR>  |
| $R: sdio,  | COM3, DC2,  | DC1            |
| DataInOut, | COM3,       | DC2, DC1, (on) |
COM1>
167

3CommandLineReference
| sdds setDynamicDNS |     | Provider | UserName(40) | Password(40) | Hostname(40) | Bind |     |     |     |
| ------------------ | --- | -------- | ------------ | ------------ | ------------ | ---- | --- | --- | --- |
gdds getDynamicDNS
|     |     | off        |     |     |     | auto     |     |     |     |
| --- | --- | ---------- | --- | --- | --- | -------- | --- | --- | --- |
|     |     | dyndns.org |     |     |     | Ethernet |     |     |     |
no-ip.com
RxControl:Communication>NetworkSettings>DynDNS
Thiscommandconfiguresthebuilt-indynamicDNSclient(DynDNSorDDNS).
Before using DynDNS, you will need to create an account and define a hostname for your
receiveratoneofthesupportedDynDNSproviders.Thelistofsupportedprovidersisshown
below.
|     | Provider |     |     |     | Description |     |     |     |     |
| --- | -------- | --- | --- | --- | ----------- | --- | --- | --- | --- |
DynDNSdisabled
off
|     | dyndns.org |          |           |     | dyndns.org  |           |          |          |       |
| --- | ---------- | -------- | --------- | --- | ----------- | --------- | -------- | -------- | ----- |
|     | no-ip.com  |          |           |     | no-ip.com   |           |          |          |       |
|     | The        | argument | specifies |     | your DynDNS | provider, | the      | and      | argu- |
|     |            | Provider |           |     |             |           | UserName | Password |       |
mentsspecifytheaccountcredentialsatthisprovider,andtheHostnameisthefullhostname
associatedtoyourreceiver. SettingtheProvider tooffdisabledtheDynDNSfunctionality.
Onreceiverswithmultipleactivenetworkinterfaces, thereceiverregistersthepublicIPad-
dress of the interface with the highest priority (Ethernet first, then WiFi), unless a specific
interfaceisforcedwiththeBindargument.
The receiver checks every 2 minutes if the public IP address has changed, and updates the
DynDNSserverifneeded. InadditionaforcedDynDNSserverupdateisperformedevery30
days. ThisisdonetopreventtheexpirationofaDynDNSentry.
The DynDNS settings configured by this command are applied immediately and are
kept upon a power cycle and even after a reset to factory default (see command
exeResetReceiver).
NotethatthiscommandisnotshownintheoutputofthelstConfigFilecommand.
Example
COM1> sdds, dyndns.org, Bart, MyPwd, rx1.dyndns-free.com, auto<CR>
|     | $R:         | sdds, dyndns.org, |             | Bart, | MyPwd, | rx1.dyndns-free.com,        |     | auto |     |
| --- | ----------- | ----------------- | ----------- | ----- | ------ | --------------------------- | --- | ---- | --- |
|     | DynamicDNS, |                   | dyndns.org, |       | Bart,  | MyPwd, rx1.dyndns-free.com, |     |      |     |
Ethernet
COM1>
168

3CommandLineReference
eecm exeEchoMessage Cd Message(242) EndOfLine
gecm getEchoMessage
DSK1 A:Unknown none
COM1 +CR
COM2 +LF
COM3 all
COM4
USB1
USB2
IP10...IP17
IPS1
IPS2
IPS3
IPS4
IPS5
IPR1
IPR2
IPR3
IPR4
IPR5
DC1
DC2
RxControl:Communication>OutputSettings>EchoMessage
Usethiscommandtosendamessagetooneoftheconnectionsofthereceiver.
TheMessageargumentdefinesthemessagethatshouldbesentontheCd port. Ifthegiven
message starts with "A:", the remainder of the message is considered an ASCII string that
willbeforwardedwithoutchangestotherequestedconnection. Ifthegivenmessagestarts
with "H:", the remainder of the message is considered a hexadecimal representation of a
successionofbytestobesenttotherequestedconnection. Inthiscase,thestringshouldbe
asuccessionof2-characterhexadecimalvaluesseparatedbyasinglewhitespace.
Makesuretoenclosethestringbetweendoublequotesifitcontainswhitespaces. Themax-
imumlengthoftheMessageargument(includingtheA:orH:prefix)is242characters.
The EndOfLine argument defines which end-of-line character should be sent after the mes-
sage. ThatargumentisignoredwhentheMessageargumentstartswithH:.
To send a message at a regular interval instead of once, use the command
setPeriodicEcho.
WhentheCdargumentisDC1orDC2,themessageisinjectedintooneoftheinternaldaisy-
chainpipes. SeethesetDataInOutcommandfordetails.
Examples
Tosendthestring"Helloworld!"toCOM2,use:
COM1> eecm, COM2, "A:Hello world!", none <CR>
$R: eecm, COM2, "A:Hello world!", none
EchoMessage, COM2, "A:Hello world!", none
COM1>
Tosendthesamestring,thefollowingcommandcanalsobeused:
COM1> eecm, COM2, "H:48 65 6C 6C 6F 20 77 6F 72 6C 64 21", none
<CR>
169

3CommandLineReference
$R: eecm, COM2, "H:48 65 6C 6C 6F 20 77 6F 72 6C 64 21", none
EchoMessage, COM2, "H:48 65 6C 6C 6F 20 77 6F 72 6C 64 21", none
COM1>
170

3CommandLineReference
shs setHttpsSettings Protocol
ghs getHttpsSettings
+HTTP
+HTTPS
all
RxControl:Communication>NetworkSettings>Security
ThiscommandcanbeusedtoenableordisableHTTPand/orHTTPSaccesstothereceiver.
Bydefault,bothHTTPandHTTPSareenabled.
Secure HTTP access requires the user to provide a certificate to the receiver. This is done
bynavigatingtothe"Communication>WebServer/TLS"pageofthewebinterface,andup-
loading a .pem file containing the certificate. By default, if no user-provided certificate is
available,thereceiverwilluseaself-signedcertificateinstead. Theuser-providedcertificate
canbeerasedwithexeResetReceiver, hard, HTTPSCertificatecommand,revert-
ingtotheself-signedcertificate.
NotethattheHTTPScertificateisalsoapplicabletothebuilt-inNTRIPcasterinTLSmode.See
alsothesetNtripCasterSettingscommand.
Example
COM1> shs, HTTP<CR>
$R: shs, HTTP
HttpsSettings, HTTP
COM1>
171

3CommandLineReference
sipf setIPFiltering Mode AddrList(200)
gipf getIPFiltering
off
on
RxControl:Communication>NetworkSettings>Security
UsethiscommandtoconfiguretheIPfilteringfunctionality.WhenIPfilteringisenabled,only
thespecifiedIPaddressesareallowedtoconnecttothereceiver.
Bydefault,IPfilteringisoff(theModeargumentisoff)andthereceiveracceptsconnections
fromanyIPaddress.
WhenenablingIPfiltering(Modesettoon),theAddrListargumentmustcontainawhitespace-
separatedlistofIPaddresses(IPv4)allowedtoconnecttothereceiver. OnlyIPaddressesare
allowedhere,nothostnames.ToenableawholerangeofIPaddresses,anetmaskcanalsobe
specifiedusingtheso-called"slashnotation",wheretheIPaddressisfollowedbyaforward
slash(/)andthesubnetmasknumberfrom0to32.
Afterenteringthecommand,existingIPconnectionsarekeptactive,butanynewconnection
fromanon-allowedIPaddresswillberejected.
Example
COM1> sipf, on, 192.168.0.7 192.168.2.0/24<CR>
$R: sipf, on, 192.168.0.7 192.168.2.0/24
IPFiltering, on, 192.168.0.7 192.168.2.0/24
COM1>
172

3CommandLineReference
| sipk setIPKeepAlive |     | Enable |     | IdleTime | Interval | MaxCount |
| ------------------- | --- | ------ | --- | -------- | -------- | -------- |
gipk getIPKeepAlive
|     |     | off |     | 15...18000s | 1...3600s | 1...15...3600 |
| --- | --- | --- | --- | ----------- | --------- | ------------- |
on
RxControl:Communication>NetworkSettings>General
UsethesecommandstoconfiguretheTCP/IPKeepAlivemechanism.
Whenenabled,thereceiversendsperiodicKeepAlivemessagesoveridleIPandIPSconnec-
tionstosolicitaresponsefromtheotherend. TheIdleTimeargumentsetstheidletimeafter
which the first KeepAlive is sent. If the connection stays idle (no response received), other
KeepAlivemessagesaresenteveryInterval untilMaxCount KeepAliveshavebeensent,after
whichtheconnectionisclosed.
KeepAlivemessagesareonlysentwhentheconnectionisidleandnodataisbeingtransfered.
KeepinmindthatwhentheIntervalissettoalownumberonahighlatencyconnection,this
mightcauseunnecessarytrafficontheconnectionaswellasprematuredisconnection.
Example
|     | COM1>        |       | sipk, | on, 20, | 20, 20<CR> |     |
| --- | ------------ | ----- | ----- | ------- | ---------- | --- |
|     | $R:          | sipk, | on,   | 20,     | 20, 20     |     |
|     | IPKeepAlive, |       |       | on,     | 20, 20,    | 20  |
COM1>
173

3CommandLineReference
sipp setIPPortSettings Command FTPControl
gipp getIPPortSettings
1 ...287841...21...65535
...65535
RxControl:Communication>NetworkSettings>General
Use these commands to define/inquire the port numbers where the receiver listens for in-
comingTCP/IPconnections.
TheCommandargumentdefinestheportwherethereceiverlistensforusercommands.
TheFTPControlargumentdefinestheFTPcontrolportnumber.
TheIPportnumbersconfiguredbythiscommandkeeptheirvalueuponapowercycleand
evenafteraresettofactorydefault(seecommandexeResetReceiver).
NotethatthiscommandisnotshownintheoutputofthelstConfigFilecommand.
When selecting a port number, make sure to avoid conflicts with other services
(for example select a different port than in the setIPServerSettings and the
setIPReceiveSettingscommands).
Example
COM1> sipp, 12345, 21<CR>
$R: sipp, 12345, 21
IPPortSettings, 12345, 21
COM1>
174

3CommandLineReference
| sirs setIPReceiveSettings |     | Cd Port         | Mode    | TCPAddress(40) |     |     |
| ------------------------- | --- | --------------- | ------- | -------------- | --- | --- |
| girs getIPReceiveSettings |     | Cd              |         |                |     |     |
|                           |     | +IPR1 0...65535 | TCP2Way | 0.0.0.0        |     |     |
|                           |     | +IPR2           | UDP     |                |     |     |
+IPR3
+IPR4
+IPR5
all
RxControl:Communication>NetworkSettings>General
Thiscommandconfiguresthe"IPreceive"ports(IPR).
WhenModeissettoTCP2Way,thereceiverconnectstothespecifiedportofaserverofwhich
theIPaddressorhostnameisprovidedintheTCPAddressargument. Itthenreceivesalldata
sent by this server on that port. The TCP2Way connection is bidirectional, and it is possible
tosenddatatotheserverortoprocesscommandsfromtheserver.
WhenModeissettoUDP,thereceiverlistensforincomingUDPmessagesonitsportidentified
bythePortargument. InUDPmode,theTCPAddressargumentisignored. Notethat,contrary
totheTCPconnection,theUDPconnectionisunidirectional.
IfPort issetto0,thecorrespondingIPRconnectionisdisabled.
|     | This command | is the | counterpart | of the |     | command. |
| --- | ------------ | ------ | ----------- | ------ | --- | -------- |
setIPServerSettings
setIPServerSettings configures the sender side of the communication, while
setIPReceiveSettingsconfiguresthereceiverside.
Whenselectingaportnumber,makesuretoavoidconflictswithotherservices(forexample
selectadifferentportthaninthesetIPPortSettingscommand).
Example
|     | COM1>              | sirs, IPR1,  | 28785, TCP2Way, | 192.168.10.5<CR> |              |     |
| --- | ------------------ | ------------ | --------------- | ---------------- | ------------ | --- |
|     | $R: sirs,          | IPR1, 28785, | TCP2Way,        | 192.168.10.5     |              |     |
|     | IPReceiveSettings, |              | IPR1, 28785,    | TCP2Way,         | 192.168.10.5 |     |
COM1>
175

3CommandLineReference
| siss setIPServerSettings |     | Cd    | Port      |         | Mode | UDPAddress(200) |
| ------------------------ | --- | ----- | --------- | ------- | ---- | --------------- |
| giss getIPServerSettings |     | Cd    |           |         |      |                 |
|                          |     | +IPS1 | 0...65535 | TCP     |      | 255.255.255.255 |
|                          |     | +IPS2 |           | UDP     |      |                 |
|                          |     | +IPS3 |           | TCP2Way |      |                 |
+IPS4
+IPS5
all
RxControl:Communication>NetworkSettings>General
By default (Mode set to TCP), this command defines the TCP/IP port where the receiver’s IP
Servers (IPS) listen for incoming TCP/IP connections. When a client connects to an IPS port,
alloutputdataspecifiedforthatportarestreamedtotheclient.
In TCP mode, the IPS port is unidirectional: it only sends data and incoming bytes are dis-
carded. TheTCP2WaymodeisthesameastheTCPmode,exceptthatthereceiverwillalso
process input data (such as user commands or differential corrections). An IPS port config-
uredinTCP2Waymodecanonlyacceptasingleclientatatime.
WhenModeissettoUDPandUDPAddressissetto255.255.255.255,theIPSworksinUDP
broadcast mode. In that mode, the IPS data stream is delivered to any host on the local
networklisteningtotheIPportspecifiedbythePort argument.
WhenModeissettoUDPandUDPAddresscontainsawhitespace-separatedlistofIPaddresses
or hostnames, the IPS data stream is only delivered to the specified hosts. Remember to
enclosetheUDPAddressargumentbetweendoublequoteswhenitcontainswhitespaces.
Use the setDataInOut command and the various output setting commands (e.g.
setNMEAOutput)todefinethedatastreamtobeoutputbytheIPSconnections. Notethat
theUDPimplementationismeanttobeusedwithsmalldatavolumesandlowupdaterates.
It is the user’s responsibility to only enable short messages at low rate when using UDP, in
ordertopreventthroughputdegradationofthenetwork.
ItispossibletoconfiguresomeIPSconnectionsinUDPmode,andothersinTCPmode. The
UPDAddressargumentisignoredinTCPmode.
Whenselectingaportnumber,makesuretoavoidconflictswithotherservices(forexample
selectadifferentportthaninthesetIPPortSettingscommand).
All IPS connections must use different ports. Set the Port argument to 0 to disable an IPS
connection.
Example
|     | COM1>             | siss, | IPS1,        | 28785, | UDP,   | 255.255.255.255<CR>  |
| --- | ----------------- | ----- | ------------ | ------ | ------ | -------------------- |
|     | $R: siss,         |       | IPS1, 28785, |        | UDP,   | 255.255.255.255      |
|     | IPServerSettings, |       |              | IPS1,  | 28785, | UDP, 255.255.255.255 |
COM1>
176

3CommandLineReference
sips setIPSettings Mode IP(16) Netmask(16) Gateway(16) Domain(63) DNS1(16) DNS2(16) MTU
gips getIPSettings
DHCP 0.0.0.0 255.255.255.0 0.0.0.0 0.0.0.0 0.0.0.0 0...1500
Static
RxControl:Communication>NetworkSettings>General
Use these commands to define the IP (Internet Protocol) settings of the receiver’s Ethernet
port. Bydefault,thereceiverisconfiguredtouseDHCP.
InStaticmode,thereceiverwillnotattempttorequestanaddressviaDHCP.Itwillusethe
specified IP address, netmask, gateway, domain name and DNS. DNS1 is the primary DNS,
andDNS2isthebackupDNS.TheargumentsIP,Netmask,Gateway,Domain,DNS1,andDNS2
areignoredinDHCPmode.
In Static mode, the value of MTU is used as the MTU of the Ethernet port. When MTU is
set to 0, the receiver will use the default MTU. In DHCP mode, setting MTU to 0 will result in
usingtheMTUsuppliedbytheDHCPserver. Whensettoanyothervalue,MTUwilloverride
theDHCPServeroncethelinkisestablished.
The IP settings configured by this command keep their value upon a power cycle and even
afteraresettofactorydefault(seecommandexeResetReceiver).
NotethatthiscommandisnotshownintheoutputofthelstConfigFilecommand.
The command getIPSettings cannot be used to get the current IP address assigned to
thereceiverbytheDHCPserver. ThecurrentIPaddresscanberetrievedfromthecommand
lstInternalFile, IPParameters,orfromtheIPStatusSBFblock.
Example
COM1> sips, Static, 192.168.1.123, 255.255.252.0, 192.168.1.255,
mydomain.local, 192.168.100.3, 192.168.100.4, 1500<CR>
$R: sips, Static, 192.168.1.123, 255.255.252.0, 192.168.1.255,
mydomain.local, 192.168.100.3, 192.168.100.4, 1500
IPSettings, Static, 192.168.1.123, 255.255.252.0, 192.168.1.255,
mydomain.local, 192.168.100.3, 192.168.100.4, 1500
COM1>
177

3CommandLineReference
| spe setPeriodicEcho |     | Cd    | Message(201) | Interval |     |     |     |     |
| ------------------- | --- | ----- | ------------ | -------- | --- | --- | --- | --- |
| gpe getPeriodicEcho |     | Cd    |              |          |     |     |     |     |
|                     |     | +COM1 | A:Unknown    | off      |     |     |     |     |
|                     |     | +COM2 |              | once     |     |     |     |     |
|                     |     | +COM3 |              | msec100  |     |     |     |     |
|                     |     | +COM4 |              | msec200  |     |     |     |     |
|                     |     | all   |              | msec500  |     |     |     |     |
sec1
sec2
sec5
sec10
sec15
sec30
sec60
min2
min5
min10
min15
min30
min60
RxControl:Communication>OutputSettings>PeriodicEchomessage
Usethiscommandtoperiodicallysendamessagetooneoftheconnectionsofthereceiver.
TheMessageargumentdefinesthemessagethatshouldbesentontheCd port. Ifthegiven
messagestartswith"A:",theremainderofthemessageisconsideredanASCIIstringthatwill
beforwardedtotherequestedconnection. Alloccurrencesofthe%%CRcharactersequence
arereplacedbyasinglecarriagereturncharacter(ASCIIcode13d)andalloccurrencesofthe
character sequence are replaced by a single line feed character (ASCII code 10d). If
%%LF
the argument starts with "H:", the remainder of the message is considered a hex-
Message
adecimalrepresentationofasuccessionofbytestobesenttotherequestedconnection. In
thiscase,thestringshouldbeasuccessionof2-characterhexadecimalvaluesseparatedby
asinglewhitespace.
Makesuretoenclosethestringbetweendoublequotesifitcontainswhitespaces. Themax-
imumlengthoftheMessageargument(includingtheA:orH:prefix)is201characters.
TheIntervalargumentdefinestheintervalatwhichthemessageshouldbesent.
To send a message only once, set to once. The only difference with the command
Interval
exeEchoMessageisthatexeEchoMessagecannotbestoredinthebootconfigurationfile,
whilesetPeriodicEchocan. Thiscanbeusedtooutputamessageonceateachresetor
reboot. Thethirdexamplebelowshowshowtodothis.
Examples
Tosendthestring"Hello!<CR><LF>"toCOM2everyminute,use:
|     | COM1>         | spe, | COM2,                     | "A:Hello!%%CR%%LF", |     | sec60 | <CR>  |     |
| --- | ------------- | ---- | ------------------------- | ------------------- | --- | ----- | ----- | --- |
|     | $R:           | spe, | COM2, "A:Hello!%%CR%%LF", |                     |     | sec60 |       |     |
|     | PeriodicEcho, |      | COM2,                     | "A:Hello!%%CR%%LF", |     |       | sec60 |     |
COM1>
Thesamecanbeachievedwiththefollowingcommand:
|     | COM1> | spe, | COM2,       | "H:48 65 | 6C 6C | 6F 21 | 0D 0A", sec60 | <CR> |
| --- | ----- | ---- | ----------- | -------- | ----- | ----- | ------------- | ---- |
|     | $R:   | spe, | COM2, "H:48 | 65 6C    | 6C 6F | 21 0D | 0A", sec60    |      |
178

3CommandLineReference
| PeriodicEcho, |     | COM2, | "H:48 | 65 6C | 6C 6F | 21 0D 0A", sec60 |
| ------------- | --- | ----- | ----- | ----- | ----- | ---------------- |
COM1>
Toletthereceiveroutputthestring"Hello!<CR><LF>"toCOM2ateachreset,usethefollow-
ingcommandsequence:
| COM1>           | spe, COM2, | "A:Hello!%%CR%%LF", |                     |      | once | <CR> |
| --------------- | ---------- | ------------------- | ------------------- | ---- | ---- | ---- |
| $R: spe,        | COM2,      | "A:Hello!%%CR%%LF", |                     |      | once |      |
| PeriodicEcho,   |            | COM2,               | "A:Hello!%%CR%%LF", |      |      | once |
| COM1>           | eccf,      | Current,            | Boot                | <CR> |      |      |
| $R: eccf,       | Current,   |                     | Boot                |      |      |      |
| CopyConfigFile, |            | Current,            |                     | Boot |      |      |
COM1>
179

3CommandLineReference
sp2p setPointToPoint SessionID Mode Cd ClientIP(20) ServerIP(20) Auth Password(40) ConnectTimeout ActivityTimeout
gp2p getPointToPoint SessionID
+P2PP1 Off COM1 192.168.50.2 192.168.50.1 None 60...300s 10 ...600
...32000s
all Server COM2 PAP
COM3 CHAP
COM4
RxControl:Communication>NetworkSettings>P2PProtocol
ThereceiverfeaturesaPoint-to-PointProtocol(P2PP)server,whichemulatesanIPlinkover
aserialport. ToavoidconfusionwithPrecisePointPositioning,thisfeatureisreferredtoas
P2PPinSeptentrioreceivers. ThiscommandconfigurestheP2PPserver.
Inthecurrentversion,thereceiverimplementsasingleP2PPserver,andthefirstargument
(ServerID)canonlytakethevalueP2PP1.
TheModeargumentenablestheP2PPserver(itisdisabledbydefault).
Cd sets the COM port to be used for the point-to-point communication. The baud rate and
hardwareflowcontrolmustbeconfiguredwiththesetCOMSettingscommand.
ClientIP sets the IP address that will be given to the client (i.e. your local computer) when a
connectionisestablished.
ServerIPsetstheIPaddressthatwillbegiventotheserver(i.e. thereceiver)whenaconnec-
tionisestablished.
Auth determines whether the client needs to authenticate itself when establishing the con-
nection. PAPwillusePasswordAuthenticationProtocolandCHAPwilluseChallengeHand-
shakeAuthenticationProtocol. Whenauthenticationisenabled,thePasswordargumentsets
thepasswordthatwillneedtobesupplied.
ConnectTimeoutsetsthemaximumtime,inseconds,thataconnectionattemptmayconsume
beforebeingrefused.
ActivityTimeout sets the maximum time, in seconds, that a connection may be idle (no data
transfer)beforeitisdisconnected.
When a timeout occurs, the receiver will shut down the P2PP server and restart it. When
a server is enabled, and the configuration is correct, the receiver will start the P2PP server
withinamaximumof30seconds.
Example
COM1> sp2p, P2PP1, Off, COM1, 255.255.255.255, 255.255.255.255,
None, P@ssw0rd1, 60, 600<CR>
$R: sp2p, P2PP1, Off, COM1, 255.255.255.255, 255.255.255.255, None,
P@ssw0rd1, 60, 600
PointToPoint, P2PP1, Off, COM1, 255.255.255.255, 255.255.255.255,
CHAP, P@ssw0rd1, 60, 600
COM1>
180

3CommandLineReference
| spfw setPortFirewall |     | Interface |     | OpenPorts | PortList(100) |     |     |
| -------------------- | --- | --------- | --- | --------- | ------------- | --- | --- |
| gpfw getPortFirewall |     | Interface |     |           |               |     |     |
|                      |     | +Ethernet |     | none      |               |     |     |
|                      |     | all       |     | default   |               |     |     |
all
PortList
RxControl:Communication>NetworkSettings>Security
Usethiscommandtoconfigurethereceiverfirewall, i.e. tospecifythelistofIPportswhich
areopentoreceivedata.
Thelistofopenportscanbespecifiedindependentlyforallnetworkinterfaces. Thedefault
(OpenPortsissettodefault)dependsontheinterface,asfollows:
|     | Interface |     |     |     |     | Description             |     |
| --- | --------- | --- | --- | --- | --- | ----------------------- | --- |
|     | Ethernet  |     |     |     |     | Bydefault,allportsopen. |     |
Itispossibletocloseallports(OpenPortsisnone),toopenallports(OpenPortsisall),orto
manually specify a list of ports to open (OpenPorts is PortList). In the latter case, the list
ofportnumbersneedstobespecifiedinthePortList argument. Thedifferentportnumbers
must be separated by whitespaces. The argument is ignored if is not set
PortList OpenPorts
toPortList.
Example
|     | COM1>         |       | spfw,     | Ethernet, |           | PortList, | "21 80 28784"<CR> |
| --- | ------------- | ----- | --------- | --------- | --------- | --------- | ----------------- |
|     | $R:           | spfw, | Ethernet, |           | PortList, |           | "21 80 28784"     |
|     | PortFirewall, |       |           | Ethernet, |           | PortList, | "21 80 28784"     |
COM1>
181

3CommandLineReference
| 3.2.14 | NTRIP | Settings |     |     |     |
| ------ | ----- | -------- | --- | --- | --- |
snmp setNtripCasterMountPoints MountPointID Enable MPName(32) ExtServer UserName(20) Password(40) ClientAuth
| gnmp getNtripCasterMountPoints | MountPointID |     |     |     |       |
| ------------------------------ | ------------ | --- | --- | --- | ----- |
|                                | +MP1         | off | No  |     | none  |
|                                | +MP2         | on  | Yes |     | basic |
+MP3
all
RxControl:Communication>NTRIPSettings>NTRIPCastersettings
Thiscommanddefinesthegeneralcharacteristicsofthemountpointsavailableonthebuilt-
| inNTRIPcaster. | Thecastersupportsuptothreemountpoints. |     |     |     |     |
| -------------- | -------------------------------------- | --- | --- | --- | --- |
TheEnableargumentdisablesordisablesamountpoint.TheMPNameargumentisthemount
point name, as it will appear in the stream record of the caster source table. Make sure to
giveeachenabledmountpointadifferentname.
The ExtServer argument defines if the mount point is allowed to receive a stream from a
remoteNTRIPserver(argumentsettoYes),orifonlylocalstreamsareallowed,i.e. streams
originating from the receiver’s own NTRIP server. The and arguments
|     |     |     |     | UserName | Password |
| --- | --- | --- | --- | -------- | -------- |
arethecredentialsneededfortheremoteservertofeeddata. Theseargumentsareignored
| ifExtServer | issettoNo. |     |     |     |     |
| ----------- | ---------- | --- | --- | --- | --- |
TheClientAuthargumentdefinesthemountpointclientaccessprotection. Ifsettonone,all
clientswillbeabletoconnectwithoutprovidingcredentials.
Notethatthecasterisreseteachtimeasettingischangedwiththiscommand.
Example
| COM1>     | snmp, MP1, | on, MyMP,  | Yes, MyUser, | MyPwd, basic<CR> |     |
| --------- | ---------- | ---------- | ------------ | ---------------- | --- |
| $R: snmp, | MP1, on,   | MyMP, Yes, | MyUser,      | MyPwd, basic     |     |
NtripCasterMountPoints, MP1, on, MyMP, Yes, MyUser, MyPwd, basic
COM1>
182

3CommandLineReference
| smpf setNtripCasterMPFormat |     | MountPointID Format | ManualFt(30) FtDetails(100) |     |     |
| --------------------------- | --- | ------------------- | --------------------------- | --- | --- |
| gmpf getNtripCasterMPFormat |     | MountPointID        |                             |     |     |
|                             |     | +MP1 RTCMv2         |                             |     |     |
|                             |     | +MP2 RTCMv3         |                             |     |     |
|                             |     | +MP3 CMR            |                             |     |     |
|                             |     | all NMEA            |                             |     |     |
RAW
manual
RxControl:Communication>NTRIPSettings>NTRIPCastersettings
Usethiscommandtodefinetheformatofthestreamsavailableonthecastermountpoints.
TheFormat argumentdefinesthestreamformat, aswillbereportedinthe<format>field
of the sourcetable STR records. It is possible to select one of the predefined formats, or to
enter a user-defined format. The latter is done by setting the argument to manual
Format
and by providing the format string with the ManualFt argument. The ManualFt argument is
ignoredwhenFormat isnotsettomanual.
TheFtDetailsargumentsetsthecontentsofthe<format-details>fieldofthesourcetable
STRrecords.
When you need a comma in the ManualFt or FtDetails argument, use the "%%CM" escape se-
quence.Donotforgettoenclosethestringbetweendoublequotesifitcontainswhitespaces.
Notethatthecasterisreseteachtimeastreamformatischangedwiththiscommand.
Whenfeedingastreamtothecaster,makesurethattheformatofthestreamcorresponds
tothesettingsinthiscommand.
Example
COM1> smpf, MP1, manual, RAW%%CMNMEA, "SBF (1s)%%CM NMEA (5s)"<CR>
|     | $R: smpf, | MP1, manual, | RAW%%CMNMEA, | "SBF (1s)%%CM | NMEA (5s)" |
| --- | --------- | ------------ | ------------ | ------------- | ---------- |
NtripCasterMPFormat, MP1, manual, RAW%%CMNMEA, "SBF (1s)%%CM NMEA
(5s)"
COM1>
183

3CommandLineReference
| sncs setNtripCasterSettings |     | Mode Port | Identifier(100) | TlsPort |     |
| --------------------------- | --- | --------- | --------------- | ------- | --- |
gncs getNtripCasterSettings
|     |     | off 0    | ...2101default | 0 ...2102 |     |
| --- | --- | -------- | -------------- | --------- | --- |
|     |     | ...65535 |                | ...65535  |     |
on
RxControl:Communication>NTRIPSettings>NTRIPCastersettings
Usethiscommandtoenableandconfigurethebuilt-inNTRIPcaster.
ThePortargumentspecifiesonwhichIPportthecastercanbeaccessedin"unsecure"mode,
andtheTlsPort specifiesonwhichTLSportthecastercanbeaccessed. TheTLScertificateis
thesameasthehttpscertificate. SeethesetHttpsSettingscommandfordetails.
|     | Notethat,ifPort | andTlsPort | areequal,TLSisdisabled. |     |     |
| --- | --------------- | ---------- | ----------------------- | --- | --- |
TheIdentifierargumentisafreetextthatcanbeusedtodescribethecaster. IfIdentifierisset
to the string "default", it is replaced by the receiver name and serial number. This text will
appearinthe"Identifier"fieldofthecasterrecordintheNTRIPsourcetable.
Example
|     | COM1>                | sncs, on, | 2101, default, | 2102<CR>       |      |
| --- | -------------------- | --------- | -------------- | -------------- | ---- |
|     | $R: sncs,            | on, 2101, | default,       | 2102           |      |
|     | NtripCasterSettings, |           | on,            | 2101, default, | 2102 |
COM1>
184

3CommandLineReference
sncu setNtripCasterUsers UserID UserName(20) Password(40) MountPoints MaxClients
| gncu getNtripCasterUsers | UserID |     |      |        |     |
| ------------------------ | ------ | --- | ---- | ------ | --- |
|                          | +User1 |     | none | 1...10 |     |
|                          | +User2 |     | +MP1 |        |     |
|                          | +User3 |     | +MP2 |        |     |
|                          | +User4 |     | +MP3 |        |     |
|                          | +User5 |     | all  |        |     |
all
RxControl:Communication>NTRIPSettings>NTRIPCastersettings
This command defines the user accounts (user name and password) that clients can use
to connect to the built-in NTRIP caster. The password must contain at least one character
(emptypasswordsarenotsupported). Uptofiveuseraccountscanbedefined.
TheMounPointsargumentdefinesthelistofmountpointsallowedforagivenuseraccount.
The caster can accept up to 10 concurrent client connections in total. The MaxClients argu-
ment can be used to limit the number of clients that are allowed to concurrently connect
usingaparticularaccount.
Todeleteauseraccount,enterthiscommandwithanemptyUserNameargument.
Notethatthecasterisreseteachtimeauseraccountisadded,deletedormodifiedwiththis
command.
Example
| COM1>             | sncu, User1, | MyUser, | MyPwd,      | all, 1<CR>  |     |
| ----------------- | ------------ | ------- | ----------- | ----------- | --- |
| $R: sncu,         | User1,       | MyUser, | MyPwd, all, | 1           |     |
| NtripCasterUsers, |              | User1,  | MyUser,     | MyPwd, all, | 1   |
COM1>
185

3CommandLineReference
snts setNtripSettings Cd Mode Caster(40) Port UserName(20) Password(40) MountPoint(32) Version SendGGA
gnts getNtripSettings Cd
+NTR1 off 0 ...2101 v1 auto
...65535
+NTR2 Server v2 off
+NTR3 Client sec1
+NTR4 sec5
all sec10
sec60
RxControl:Communication>NTRIPSettings>NTRIPServer/Clientsettings
UsethiscommandtospecifytheparametersoftheNTRIPconnectionreferencedbytheCd
argument.
The Mode argument specifies the type of NTRIP connection. In Server mode, the receiver
issendingdatatoanNTRIPcaster. InClientmode,thereceivergetsdatafromtheNTRIP
caster. SetModetoofftodisabletheconnection.
Caster isthehostnameorIPaddressoftheNTRIPcastertoconnectto. Tosenddatatothe
built-inNTRIPcaster,use"localhost"fortheCaster argument. Port,UserName,Passwordand
MountPoint are the IP port number, the user name, the password and the mount point to
beusedwhenconnectingtotheNTRIPcaster. ThedefaultNTRIPportnumberis2101. Note
that the receiver encrypts the password so that it cannot be read back with the command
getNtripSettings.
TheVersionargumentspecifieswhichversionoftheNTRIPprotocoltouse(v1orv2).
TheSendGGAargumentspecifieswhetherornottosendNMEAGGAmessagestotheNTRIP
caster,andatwhichrate. Inautomode(thedefault),thereceiverautomaticallysendsGGA
messagesifrequestedbythecaster. ThisargumentisignoredinNTRIPservermode.
Example
COM1> snts, NTR1, Client, ntrip.com, 2101, USER, PWD, MP1, v2,
auto<CR>
$R: snts, NTR1, Client, ntrip.com, 2101, USER, PWD, MP1, v2, auto
NtripSettings, NTR1, Client, ntrip.com, 2101, USER, PWD, MP1, v2,
auto
COM1>
186

3CommandLineReference
lnst lstNTRIPSourceTable Caster(40) Port
0 ...2101
...65535
UsethiscommandtoretrievethesourcetablefromthespecifiedNTRIPcaster.
CasteristhehostnameorIPaddressoftheNTRIPcastertoconnectto,andPortistheIPport
number. ThedefaultNTRIPportnumberis2101.
Example
COM1> lnst, ntripcaster <CR>
$R; lnst, ntripcaster
---->
$-- BLOCK 1 / 0 C
HTTP/1.1 200 OK
Ntrip-Version: Ntrip/2.0
Ntrip-Flags: st_filter,st_auth,st_match,st_strict
Server: NTRIP Caster/2.0.15
...
$-- BLOCK 1 / 0 C
ENDSOURCETABLE
COM1>
187

3CommandLineReference
| sntt setNtripTlsSettings |     | Cd    | Enable | Fingerprint(96) |     |     |     |
| ------------------------ | --- | ----- | ------ | --------------- | --- | --- | --- |
| gntt getNtripTlsSettings |     | Cd    |        |                 |     |     |     |
|                          |     | +NTR1 | off    |                 |     |     |     |
|                          |     | +NTR2 | on     |                 |     |     |     |
+NTR3
+NTR4
all
RxControl:Communication>NTRIPSettings>NTRIPServer/Clientsettings
Use this command to enable or disable TLS on the NTRIP connection referenced by the
Cd
argument.
Ifthecaster’scertificateisknownbyapublicly-trustedcertificationauthority(CA),thereceiver
will authenticate it by following the usual CA chain of trust, starting from root certificates
present on the receiver. In that case, the Fingerprint argument should be left empty. If the
NTRIPcasterusesaself-signedcertificateoracertificateonlyknownbyaprivateCA,itsSHA-
256fingerprintmustbeprovided. Theself-signedcertificateofthebuilt-incaster(localhost)
ispresentinthetrust-zoneofthereceiver,andsotheFingerprintargumentcanbeleftempty
forNTRIPclientorserverconnectionstolocalhost.
TheexamplesbelowshowdifferentformatsfortheFingerprint argument.
Examples
|     | COM1>             | sntt, | NTR1,     | on, ""<CR> |     |     |     |
| --- | ----------------- | ----- | --------- | ---------- | --- | --- | --- |
|     | $R: sntt,         |       | NTR1, on, | ""         |     |     |     |
|     | NtripTlsSettings, |       |           | NTR1, on,  | ""  |     |     |
COM1>
Loweranduppercasecharactersareallowed:
COM1> sntt, NTR1, on, Aa:Bb:56:78:90:12: ... 78:90:12:34 <CR>
|     | $R: sntt, |     | NTR1, on, | Aa:Bb:56:78:90:12: |     | ... 78:90:12:34 |     |
| --- | --------- | --- | --------- | ------------------ | --- | --------------- | --- |
NtripTlsSettings, NTR1, on, "AA:BB:56:78:90:12: ... 78:90:12:34"
COM1>
When using whitespaces as delimiter, do not forget to enclose the fingerprint in double
quotes:
COM1> sntt, NTR1, on, "Aa Bb 56 78 90 12 ... 78 90 12 34"<CR>
|     | $R: sntt, |     | NTR1, on, | "Aa Bb | 56 78 | 90 12 ... 78 | 90 12 34" |
| --- | --------- | --- | --------- | ------ | ----- | ------------ | --------- |
NtripTlsSettings, NTR1, on, "AA:BB:56:78:90:12: ... 78:90:12:34"
COM1>
Itisalsoallowedtoleaveoutthedelimitersinthefingerprint:
|     | COM1>     | sntt, | NTR1,     | on, AaBb56789012 |     | ... 78901234 | <CR> |
| --- | --------- | ----- | --------- | ---------------- | --- | ------------ | ---- |
|     | $R: sntt, |       | NTR1, on, | AaBb56789012     |     | ... 78901234 |      |
NtripTlsSettings, NTR1, on, "AA:BB:56:78:90:12: ... 78:90:12:34"
COM1>
188

3CommandLineReference
|                  | 3.2.15 | NMEA     | Configuration |
| ---------------- | ------ | -------- | ------------- |
| enoc exeNMEAOnce | Cd     | Messages |               |
gnoc getNMEAOnce
|     | DSK1        | +ALM |     |
| --- | ----------- | ---- | --- |
|     | COM1        | +DTM |     |
|     | COM2        | +GBS |     |
|     | COM3        | +GGA |     |
|     | COM4        | +GLL |     |
|     | USB1        | +GNS |     |
|     | USB2        | +GRS |     |
|     | IP10...IP17 | +GSA |     |
|     | NTR1        | +GST |     |
|     | NTR2        | +GSV |     |
|     | NTR3        | +HDT |     |
|     | NTR4        | +RMC |     |
|     | IPS1        | +ROT |     |
|     | IPS2        | +VTG |     |
|     | IPS3        | +ZDA |     |
|     | IPS4        | +HRP |     |
|     | IPS5        | +LLQ |     |
|     | IPR1        | +RBP |     |
|     | IPR2        | +RBV |     |
|     | IPR3        | +RBD |     |
|     | IPR4        | +AVR |     |
|     | IPR5        | +GGK |     |
+GFA
+GGQ
+LLK
+GMP
+TFM
+SNC
+THS
RxControl:Communication>OutputSettings>NMEAOutputOnce
UsethiscommandtooutputasetofNMEAmessagesonagivenconnection. Thiscommand
differsfromtherelatedsetNMEAOutputcommandinthatitinstructsthereceivertooutput
thespecifiedmessagesonlyonce,insteadofatregularintervals.
The argument defines the connection descriptor (see 1.1.5) on which the message(s)
Cd
should be output and the Messages argument defines the list of messages that should be
output. RefertoappendixCforashortdescriptionoftheNMEAsentences.
Please make sure that the connection specified by is configured to allow NMEA output
Cd
(thisisthedefaultforallconnections). SeethesetDataInOutcommand.
Example
TooutputthereceiverpositiononCOM1,use:
|     | COM1> enoc, | COM1,     | GGA <CR> |
| --- | ----------- | --------- | -------- |
|     | $R: enoc,   | COM1, GGA |          |
|     | NMEAOnce,   | COM1,     | GGA      |
COM1>
189

3CommandLineReference
| sno setNMEAOutput |     | Stream   | Cd      |     | Messages | Interval |     |     |
| ----------------- | --- | -------- | ------- | --- | -------- | -------- | --- | --- |
| gno getNMEAOutput |     | Stream   |         |     |          |          |     |     |
|                   |     | +Stream1 | ...none |     | none     | off      |     |     |
Stream10
|     |     |     | DSK1 |     | +ALM | OnChange |     |     |
| --- | --- | --- | ---- | --- | ---- | -------- | --- | --- |
all
|     |     |     | COM1        |     | +DTM | msec10  |     |     |
| --- | --- | --- | ----------- | --- | ---- | ------- | --- | --- |
|     |     |     | COM2        |     | +GBS | msec20  |     |     |
|     |     |     | COM3        |     | +GGA | msec40  |     |     |
|     |     |     | COM4        |     | +GLL | msec50  |     |     |
|     |     |     | USB1        |     | +GNS | msec100 |     |     |
|     |     |     | USB2        |     | +GRS | msec200 |     |     |
|     |     |     | IP10...IP17 |     | +GSA | msec500 |     |     |
|     |     |     | NTR1        |     | +GST | sec1    |     |     |
|     |     |     | NTR2        |     | +GSV | sec2    |     |     |
|     |     |     | NTR3        |     | +HDT | sec5    |     |     |
|     |     |     | NTR4        |     | +RMC | sec10   |     |     |
|     |     |     | IPS1        |     | +ROT | sec15   |     |     |
|     |     |     | IPS2        |     | +VTG |         |     |     |
sec30
|     |     |     | IPS3 |     | +ZDA |     |     |     |
| --- | --- | --- | ---- | --- | ---- | --- | --- | --- |
sec60
|     |     |     | IPS4 |     | +HRP |     |     |     |
| --- | --- | --- | ---- | --- | ---- | --- | --- | --- |
min2
|     |     |     | IPS5 |     | +LLQ |     |     |     |
| --- | --- | --- | ---- | --- | ---- | --- | --- | --- |
min5
|     |     |     | IPR1 |     | +RBP |     |     |     |
| --- | --- | --- | ---- | --- | ---- | --- | --- | --- |
min10
|     |     |     | IPR2 |     | +RBV |     |     |     |
| --- | --- | --- | ---- | --- | ---- | --- | --- | --- |
min15
|     |     |     | IPR3 |     | +RBD |     |     |     |
| --- | --- | --- | ---- | --- | ---- | --- | --- | --- |
min30
|     |     |     | IPR4 |     | +AVR |     |     |     |
| --- | --- | --- | ---- | --- | ---- | --- | --- | --- |
min60
|     |     |     | IPR5 |     | +GGK |     |     |     |
| --- | --- | --- | ---- | --- | ---- | --- | --- | --- |
+GFA
+GGQ
+LLK
+GMP
+TXTbase
+TFM
+SNC
+THS
RxControl:Communication>OutputSettings>NMEAOutput>NMEAOutputIntervals
Use this command to output a set of NMEA messages on a given connection at a regular
interval. The argument defines the connection descriptor (see 1.1.5) on which the mes-
Cd
sage(s)shouldbeoutputandtheMessagesargumentdefinesthelistofmessagesthatshould
beoutput. RefertoappendixCforashortdescriptionoftheNMEAsentences.
This command is the counterpart of the command for NMEA sentences.
setSBFOutput
Pleaserefertothedescriptionofthatcommandforadescriptionofthearguments.
Examples
TooutputGGAat1HzandRMCat10HzonCOM1,use:
|     | COM1>       | sno, | Stream1, |       | COM1, | GGA,    | sec1    | <CR> |
| --- | ----------- | ---- | -------- | ----- | ----- | ------- | ------- | ---- |
|     | $R:         | sno, | Stream1, | COM1, | GGA,  | sec1    |         |      |
|     | NMEAOutput, |      | Stream1, |       | COM1, | GGA,    | sec1    |      |
|     | COM1>       | sno, | Stream2, |       | COM1, | RMC,    | msec100 | <CR> |
|     | $R:         | sno, | Stream2, | COM1, | RMC,  | msec100 |         |      |
|     | NMEAOutput, |      | Stream2, |       | COM1, | RMC,    | msec100 |      |
COM1>
TogetthelistofNMEAmessagescurrentlyoutput,use:
|     | COM1> | gno | <CR> |     |     |     |     |     |
| --- | ----- | --- | ---- | --- | --- | --- | --- | --- |
$R: gno
|     | NMEAOutput, |     | Stream1, |     | COM1, | GGA, | sec1 |     |
| --- | ----------- | --- | -------- | --- | ----- | ---- | ---- | --- |
190

3CommandLineReference
| NMEAOutput, | Stream2,  | COM1, RMC,  | msec100 |
| ----------- | --------- | ----------- | ------- |
| NMEAOutput, | Stream3,  | none, none, | off     |
| NMEAOutput, | Stream4,  | none, none, | off     |
| NMEAOutput, | Stream5,  | none, none, | off     |
| NMEAOutput, | Stream6,  | none, none, | off     |
| NMEAOutput, | Stream7,  | none, none, | off     |
| NMEAOutput, | Stream8,  | none, none, | off     |
| NMEAOutput, | Stream9,  | none, none, | off     |
| NMEAOutput, | Stream10, | none, none, | off     |
COM1>
191

3CommandLineReference
snp setNMEAPrecision NrExtraDigits Compatibility LocalDatum MinStdDev
gnp getNMEAPrecision
0...2...3 Nominal off 0.000 ...0.001
...1.000m
Mode1 only
Mode2
RxControl:Communication>OutputSettings>NMEAOutput>Customize
Usethesecommandstodefine/inquirethenumberofextradigitsinthelatitude, longitude
and altitude reported in NMEA sentences and to tune certain sentences to be compatible
withthird-partyapplicationsthatarenotfullycompliantwiththeNMEA0183standard.
When NrExtraDigits is 0, the latitude and longitude are reported in degrees with 5 decimal
digit,andaltitudeisreportedinmeterswith2decimaldigit. Thesedefaultnumbersofdigits
lead to a centimeter-level resolution of the position. To represent RTK positions with their
fullprecision(millimeter-level),itisrecommendedtosetNrExtraDigitsto2.
Notethatincreasingthenumberofdigits(settingNrExtraDigitstoanon-zerovalue)maycause
theNMEAstandardtobebroken, asthetotalnumberofcharactersinasentencemayend
upexceedingtheprescribedlimitof82.
When setting the argument Compatibility to Mode1, the GPS Quality Indicator in GGA sen-
tencesissettothevalue"2: DifferentialGPS"forallnon-standalonepositioningmodes,the
ModeIndicatorinGNSsentencesissetto"D:Differential"forallnon-standalonepositioning
modes, and the Course Over Ground in the VTG sentences is not a null field for stationary
receivers.
WhensettingtheargumentCompatibility toMode2,theCourseOverGroundintheVTGsen-
tencesisnotanullfieldforstationaryreceivers.
TheLocalDatumargumentspecifieswhethertransformationparameterssentoutbytheRTK
serviceprovidershouldbeappliedornotinNMEAsentencesGGAandGNS.IfLocalDatumis
off, the transformation parameters are not applied, and the coordinates in GGA and GNS
correspondtothecoordinatesinthePVTGeodeticSBFblock.IfLocalDatumisonlyandthe
relevanttransformationparametershavebeenreceived,thecoordinatesaretransformedto
the local datum and correspond to the PosLocal SBF block. If the transformation param-
etersarenotavailable, thecoordinatesareuntransformed(inparticular, thedatumsetting
ofthesetGeodeticDatumcommandhasnoeffect). TheTFMproprietaryNMEAsentence
canbeusedtodeterminewhichtransformationhasbeenapplied.
The MinStdDev argument defines the minimum standard deviation values that can be en-
coded in the GST sentence. If an actual standard deviation is below the value provided in
MinStdDev,thevalueinMinStdDev isencodedinstead.
Example
COM1> snp, 2, Mode2, off, 0.05<CR>
$R: snp, 2, Mode2, off, 0.05
NMEAPrecision, 2, Mode2, off, 0.050
COM1>
192

3CommandLineReference
snti setNMEATalkerID TalkerID
gnti getNMEATalkerID
auto
GP
GN
RxControl:Communication>OutputSettings>NMEAOutput>Customize
Usethesecommandstodefine/inquirethe"DeviceTalker"forNMEAsentences. Thedevice
talker allows users to identify the type of equipment from which the NMEA sentence was
issued.
When the TalkerID argument is set to auto, the talker will depend on the type of solution
thatisoutput. ForaGNSSsolution,"GN"isusedifsatellitesfrommultipleconstellationsare
used, "GP" for a GPS only solution, "GA" for a Galileo only solution, and "BD" for a BeiDou
onlysolution.
NotethatthecommandisignoredfortheNMEAsentenceswhereitwouldconflictwiththe
standard. For example, the GSV sentence reporting the GPS visibility will always have its
devicetalkersetto"GP"regardlessofthesetNMEATalkerIDcommand.
Example
COM1> snti, GP <CR>
$R: snti, GP
NMEATalkerID, GP
COM1>
193

3CommandLineReference
snv setNMEAVersion Version
gnv getNMEAVersion
v3x
v4x
RxControl:Communication>OutputSettings>NMEAOutput>Customize
UsethiscommandtosettheNMEAversionthereceivershouldcomplywith.
If v3x is selected, the NMEA sentences are formatted according to the 3.01 version of the
standard. If v4xisselected,systemID,signalIDandnavigationalstatusfieldsareaddedin
somesentencesaccordingtoversion4.11oftheNMEAstandard.
Example
COM1> snv, v4x<CR>
$R: snv, v4x
NMEAVersion, v4x
COM1>
194

3CommandLineReference
3.2.16 SBF Configuration
smrf setMeas3MaxRefInterval MaxIntrvl
gmrf getMeas3MaxRefInterval
OnlyRef
msec500
sec1
sec5
sec10
sec30
sec60
RxControl:Communication>OutputSettings>SBFOutput>Customize
Usethiscommandtodefineatwhichintervaltoencodereferenceepochs(i.e. fullmeasure-
ments)intotheMeas3RangesSBFblock.RefertothedescriptionoftheMeas3Rangesblock
foradefinitionofthereferenceepochs.
WhengeneratingtheMeas3RangesSBFblock,thereceiverautomaticallyselectsanoptimal
interval between reference epochs. This command allows the user to define the maximum
interval allowed for his application. Setting the MaxIntrvl argument to OnlyRef forces the
receiver to only encode reference epochs in Meas3Ranges. This will allow to decode all
epochs independently of any previous epoch, at the expense of a larger average SBF block
size.
Example
COM1> smrf, OnlyRef<CR>
$R: smrf, OnlyRef
Meas3MaxRefInterval, OnlyRef
COM1>
195

3CommandLineReference
| ssgp setSBFGroups |     | Group   | Messages      |     |     |     |     |     |
| ----------------- | --- | ------- | ------------- | --- | --- | --- | --- | --- |
| gsgp getSBFGroups |     | Group   |               |     |     |     |     |     |
|                   |     | +Group1 | none          |     |     |     |     |     |
|                   |     | +Group2 | [SBFList]     |     |     |     |     |     |
|                   |     | +Group3 | +Measurements |     |     |     |     |     |
|                   |     | +Group4 | +Meas3        |     |     |     |     |     |
|                   |     | all     | +RawNavBits   |     |     |     |     |     |
+GPS
+GLO
+GAL
+GEO
+BDS
+QZS
+PVTCart
+PVTGeod
+PVTExtra
+Attitude
+Time
+Events
+DiffCorr
+Status
+LBand
+PostProcess
+Rinex
+RinexMeas3
+Support
RxControl:Communication>OutputSettings>SBFGroups
Usethesecommandstodefine/inquireuser-definedgroupsofSBFblocksthatcanbere-used
intheexeSBFOnceandthesetSBFOutputcommands. Thepurposeofdefininggroupsis
toeasethetypingeffortwhenthesamesetofSBFblocksaretobeaddressedregularly.
ThelistofsupportedSBFblocks[SBFList]canbefoundinappendixB.
A number of predefined groups of SBF blocks are available (such as Measurements). See
thecommandsetSBFOutputforadescriptionofthesepredefinedgroups.
Example
TooutputthemessagesMeasEpoch,PVTCartesianandDOPasonegrouponCOM1ata
rateof1Hz,youcouldusethefollowingsequenceofcommands:
|     |     |     | ssgp, Group1, |     | MeasEpoch+PVTCartesian+DOP |     |     | <CR> |
| --- | --- | --- | ------------- | --- | -------------------------- | --- | --- | ---- |
COM1>
|     | $R:        | ssgp, | Group1,       | MeasEpoch+PVTCartesian+DOP |                            |      |           |     |
| --- | ---------- | ----- | ------------- | -------------------------- | -------------------------- | ---- | --------- | --- |
|     | SBFGroups, |       | Group1,       |                            | MeasEpoch+PVTCartesian+DOP |      |           |     |
|     | COM1>      |       | sso, Stream1, |                            | COM1, Group1,              |      | sec1 <CR> |     |
|     | $R:        | sso,  | Stream1,      | COM1,                      | Group1,                    | sec1 |           |     |
|     | SBFOutput, |       | Stream1,      |                            | COM1, Group1,              |      | sec1      |     |
COM1>
196

3CommandLineReference
| esoc exeSBFOnce | Cd  | Messages |     |     |     |     |
| --------------- | --- | -------- | --- | --- | --- | --- |
gsoc getSBFOnce
|     | DSK1        | [SBFList]     |     |     |     |     |
| --- | ----------- | ------------- | --- | --- | --- | --- |
|     | COM1        | +Measurements |     |     |     |     |
|     | COM2        | +Meas3        |     |     |     |     |
|     | COM3        | +GPS          |     |     |     |     |
|     | COM4        | +GLO          |     |     |     |     |
|     | USB1        | +GAL          |     |     |     |     |
|     | USB2        | +GEO          |     |     |     |     |
|     | IP10...IP17 | +BDS          |     |     |     |     |
|     | NTR1        | +QZS          |     |     |     |     |
|     | NTR2        | +PVTCart      |     |     |     |     |
|     | NTR3        | +PVTGeod      |     |     |     |     |
|     | NTR4        | +PVTExtra     |     |     |     |     |
|     | IPS1        | +Attitude     |     |     |     |     |
|     | IPS2        | +Time         |     |     |     |     |
|     | IPS3        | +Status       |     |     |     |     |
|     | IPS4        | +LBand        |     |     |     |     |
|     | IPS5        | +UserGroups   |     |     |     |     |
|     | IPR1        | +PostProcess  |     |     |     |     |
|     | IPR2        | +Rinex        |     |     |     |     |
|     | IPR3        | +RinexMeas3   |     |     |     |     |
|     | IPR4        | +Support      |     |     |     |     |
IPR5
RxControl:Communication>OutputSettings>SBFOutputOnce
UsethiscommandtooutputasetofSBFblocksonagivenconnection.Thiscommanddiffers
from the related setSBFOutput command in that it instructs the receiver to output the
specifiedSBFblocksonlyonce,insteadofatregularintervals.
The argument defines the connection descriptor (see 1.1.5) on which the message(s)
Cd
should be output and the Messages argument defines the list of messages that should be
output. The list of SBF blocks [SBF List] supported by the command can be
exeSBFOnce
foundinappendixB.
Make sure that the connection specified by Cd is configured to allow SBF output (this is the
|     | defaultforallconnections). | SeealsothesetDataInOutcommand. |     |     |     |     |
| --- | -------------------------- | ------------------------------ | --- | --- | --- | --- |
PredefinedgroupsofSBFblocks(suchasMeasurements)canbeaddressedintheMessages
|     | argument. Thesegroupsaredefinedinthetablebelow. |     |     |     |     |     |
| --- | ----------------------------------------------- | --- | --- | --- | --- | --- |
WhenusingthiscommandtooutputablockthatisalsoscheduledwiththesetSBFOutput
command, theblockwillbesenttwice. Notethatthiscancauseduplicatemeasurementor
PVTepochsintheSBFstream.
|     | Messages     |     | Description                    |                |               |          |
| --- | ------------ | --- | ------------------------------ | -------------- | ------------- | -------- |
|     | Measurements |     | +MeasEpoch+MeasExtra+EndOfMeas |                |               |          |
|     | Meas3        |     | +Meas3Ranges                   | +Meas3CN0HiRes | +Meas3Doppler | +Meas3PP |
+Meas3MP
|     | GPS |     | +GPSNav+GPSCNav+GPSAlm+GPSIon+GPSUtc   |     |     |     |
| --- | --- | --- | -------------------------------------- | --- | --- | --- |
|     | GLO |     | +GLONav+GLOAlm+GLOTime                 |     |     |     |
|     | GAL |     | +GALNav+GALAlm+GALIon+GALUtc+GALGstGps |     |     |     |
|     | GEO |     | +GEONav+GEOAlm                         |     |     |     |
+BDSAlm+BDSNav+BDSIon+BDSUtc
BDS
197

3CommandLineReference
| Messages(Continued) |     |     | Description |     |     |     |     |     |     |     |
| ------------------- | --- | --- | ----------- | --- | --- | --- | --- | --- | --- | --- |
+QZSNav+QZSAlm
QZS
PVTCart +PVTCartesian +PosCovCartesian +VelCovCartesian +BaseVec-
torCart
+PVTGeodetic+PosCovGeodetic+VelCovGeodetic+BaseVector-
PVTGeod
Geod+PosLocal
| PVTExtra |     |     | +DOP+PVTSupport+PVTSupportA+EndOfPVT |     |     |     |     |     |     |     |
| -------- | --- | --- | ------------------------------------ | --- | --- | --- | --- | --- | --- | --- |
+AttEuler+AttCovEuler+EndOfAtt
Attitude
| Time |     |     | +ReceiverTime |     |     |     |     |     |     |     |
| ---- | --- | --- | ------------- | --- | --- | --- | --- | --- | --- | --- |
Status +SatVisibility +ChannelStatus +ReceiverStatus +InputLink
|     |     |     | +OutputLink | +IPStatus |     | +NTRIPClientStatus |     |     | +NTRIPServerStatus |     |
| --- | --- | --- | ----------- | --------- | --- | ------------------ | --- | --- | ------------------ | --- |
+QualityInd+DiskStatus+RFStatus+DynDNSStatus+P2PPStatus
| LBand       |     |     | +LBandTrackerStatus+LBandBeams                   |         |         |         |         |     |                |         |
| ----------- | --- | --- | ------------------------------------------------ | ------- | ------- | ------- | ------- | --- | -------------- | ------- |
| UserGroups  |     |     | +Group1+Group2+Group3+Group4                     |         |         |         |         |     |                |         |
| PostProcess |     |     | +MeasEpoch+MeasExtra+GPSNav+GPSIon+GPSUtc+GLONav |         |         |         |         |     |                |         |
|             |     |     | +GLOTime                                         | +GALNav |         | +GALIon | +GALUtc |     | +GALGstGps     | +GEONav |
|             |     |     | +BDSNav                                          | +BDSIon | +BDSUtc |         | +QZSNav |     | +ReceiverSetup | +Com-   |
mands
| Rinex |     |     | +MeasEpoch | +GPSNav |            | +GPSCNav |     | +GPSIon | +GPSUtc | +GLONav |
| ----- | --- | --- | ---------- | ------- | ---------- | -------- | --- | ------- | ------- | ------- |
|       |     |     | +GALNav    | +GALUtc | +GALGstGps |          |     | +GEONav | +BDSNav | +QZSNav |
+PVTGeodetic+ReceiverSetup+Comment
| RinexMeas3 |     |     | +Meas3Ranges+GPSNav+GPSCNav+GPSIon+GPSUtc+GLONav |         |            |     |     |         |         |         |
| ---------- | --- | --- | ------------------------------------------------ | ------- | ---------- | --- | --- | ------- | ------- | ------- |
|            |     |     | +GALNav                                          | +GALUtc | +GALGstGps |     |     | +GEONav | +BDSNav | +QZSNav |
+ReceiverSetup+Comment
| Support |     |     | +MeasEpoch      |         | +MeasExtra      |     | +EndOfMeas |           | +GPSNav  | +GPSAlm      |
| ------- | --- | --- | --------------- | ------- | --------------- | --- | ---------- | --------- | -------- | ------------ |
|         |     |     | +GPSIon         | +GPSUtc | +GLONav         |     | +GLOAlm    |           | +GLOTime | +GALNav      |
|         |     |     | +GALAlm         | +GALIon | +GALUtc         |     | +GALGstGps |           | +GEONav  | +GEOAlm      |
|         |     |     | +BDSAlm         | +BDSNav | +BDSIon         |     | +BDSUtc    |           | +QZSNav  | +PVTGeodetic |
|         |     |     | +PosCovGeodetic |         | +BaseVectorGeod |     |            | +AttEuler | +DOP     | +PVTSup-     |
port+PVTSupportA+EndOfPVT+ChannelStatus+ReceiverStatus
|     |     |     | +InputLink         | +OutputLink         |     | +ReceiverSetup |           |             | +Commands          | +RxMes-     |
| --- | --- | --- | ------------------ | ------------------- | --- | -------------- | --------- | ----------- | ------------------ | ----------- |
|     |     |     | sage               | +LBandTrackerStatus |     |                | +IPStatus |             | +NTRIPClientStatus |             |
|     |     |     | +NTRIPServerStatus |                     |     | +QualityInd    |           | +LBandBeams |                    | +DiskStatus |
+RFStatus+DynDNSStatus+P2PPStatus
Example
TooutputthenextMeasEpochblock,use:
|     | esoc, COM1, | MeasEpoch | <CR> |     |     |     |     |     |     |     |
| --- | ----------- | --------- | ---- | --- | --- | --- | --- | --- | --- | --- |
COM1>
| $R:      | esoc, COM1, | MeasEpoch |     |     |     |     |     |     |     |     |
| -------- | ----------- | --------- | --- | --- | --- | --- | --- | --- | --- | --- |
| SBFOnce, | COM1,       | MeasEpoch |     |     |     |     |     |     |     |     |
COM1>
198

3CommandLineReference
| sso setSBFOutput | Stream   | Cd      | Messages | Interval |     |     |     |
| ---------------- | -------- | ------- | -------- | -------- | --- | --- | --- |
| gso getSBFOutput | Stream   |         |          |          |     |     |     |
|                  | +Stream1 | ...none | none     | off      |     |     |     |
Stream10
|     |     | DSK1 | [SBFList] | OnChange |     |     |     |
| --- | --- | ---- | --------- | -------- | --- | --- | --- |
+Res1
|     |     | COM1 | +Measurements | msec10 |     |     |     |
| --- | --- | ---- | ------------- | ------ | --- | --- | --- |
+Res2
|     |     | COM2 | +Meas3 | msec20 |     |     |     |
| --- | --- | ---- | ------ | ------ | --- | --- | --- |
+Res3
|     |     | COM3 | +RawNavBits | msec40 |     |     |     |
| --- | --- | ---- | ----------- | ------ | --- | --- | --- |
+Res4
|     |     | COM4 | +GPS | msec50 |     |     |     |
| --- | --- | ---- | ---- | ------ | --- | --- | --- |
all
|     |     | USB1        | +GLO      | msec100 |     |     |     |
| --- | --- | ----------- | --------- | ------- | --- | --- | --- |
|     |     | USB2        | +GAL      | msec200 |     |     |     |
|     |     | IP10...IP17 | +GEO      | msec500 |     |     |     |
|     |     | NTR1        | +BDS      | sec1    |     |     |     |
|     |     | NTR2        | +QZS      | sec2    |     |     |     |
|     |     | NTR3        | +PVTCart  | sec5    |     |     |     |
|     |     | NTR4        | +PVTGeod  | sec10   |     |     |     |
|     |     | IPS1        | +PVTExtra | sec15   |     |     |     |
|     |     | IPS2        | +Attitude |         |     |     |     |
sec30
|     |     | IPS3 | +Time |     |     |     |     |
| --- | --- | ---- | ----- | --- | --- | --- | --- |
sec60
|     |     | IPS4 | +Event |     |     |     |     |
| --- | --- | ---- | ------ | --- | --- | --- | --- |
min2
|     |     | IPS5 | +DiffCorr |     |     |     |     |
| --- | --- | ---- | --------- | --- | --- | --- | --- |
min5
|     |     | IPR1 | +Status |     |     |     |     |
| --- | --- | ---- | ------- | --- | --- | --- | --- |
min10
|     |     | IPR2 | +LBand |     |     |     |     |
| --- | --- | ---- | ------ | --- | --- | --- | --- |
min15
|     |     | IPR3 | +UserGroups |     |     |     |     |
| --- | --- | ---- | ----------- | --- | --- | --- | --- |
min30
|     |     | IPR4 | +PostProcess |     |     |     |     |
| --- | --- | ---- | ------------ | --- | --- | --- | --- |
min60
|     |     | IPR5 | +Rinex |     |     |     |     |
| --- | --- | ---- | ------ | --- | --- | --- | --- |
+RinexMeas3
+Support
RxControl:Communication>OutputSettings>SBFOutput>SBFOutput
UsethiscommandtooutputasetofSBFblocksonagivenconnectionataregularinterval.
AStreamisdefinedasalistofmessagesthatshouldbeoutputwiththesameintervalonone
connectiondescriptor(Cd-see1.1.5). Inotherwords,oneStreamisassociatedwithoneCd
andoneInterval,andcontainsalistofSBFblocksdefinedbytheMessagesargument.
ThelistofsupportedSBFblocks[SBFList]canbefoundinappendixB.
PredefinedgroupsofSBFblocks(suchasMeasurements)canbeaddressedintheMessages
|     | argument. Thesegroupsaredefinedinthetablebelow. |     |                                |     |                |               |          |
| --- | ----------------------------------------------- | --- | ------------------------------ | --- | -------------- | ------------- | -------- |
|     | Messages                                        |     | Description                    |     |                |               |          |
|     | Measurements                                    |     | +MeasEpoch+MeasExtra+EndOfMeas |     |                |               |          |
|     |                                                 |     | +Meas3Ranges                   |     | +Meas3CN0HiRes | +Meas3Doppler | +Meas3PP |
Meas3
+Meas3MP
|     | RawNavBits |     | +GPSRawCA+GPSRawL2C+GPSRawL5+GLORawCA+GALRawF- |             |             |           |           |
| --- | ---------- | --- | ---------------------------------------------- | ----------- | ----------- | --------- | --------- |
|     |            |     | NAV                                            | +GALRawINAV | +GALRawCNAV | +GEORawL1 | +GEORawL5 |
+BDSRaw+BDSRawB1C+BDSRawB2a+BDSRawB2b+NAVICRaw
+QZSRawL1CA+QZSRawL2C+QZSRawL5
+GPSNav+GPSCNav+GPSAlm+GPSIon+GPSUtc
GPS
|     | GLO |     | +GLONav+GLOAlm+GLOTime |         |                 |            |          |
| --- | --- | --- | ---------------------- | ------- | --------------- | ---------- | -------- |
|     | GAL |     | +GALNav                | +GALAlm | +GALIon +GALUtc | +GALGstGps | +GALSAR- |
RLM
199

3CommandLineReference
| Messages(Continued) | Description |             |     |              |     |     |               |     |      |
| ------------------- | ----------- | ----------- | --- | ------------ | --- | --- | ------------- | --- | ---- |
|                     | +GEOMT00    | +GEOPRNMask |     | +GEOFastCorr |     |     | +GEOIntegrity |     | +GE- |
GEO
OFastCorrDegr+GEONav+GEODegrFactors+GEONetworkTime
|     | +GEOAlm | +GEOIGPMask |     | +GEOLongTermCorr |     |     | +GEOIonoDelay |     |     |
| --- | ------- | ----------- | --- | ---------------- | --- | --- | ------------- | --- | --- |
+GEOServiceLevel+GEOClockEphCovMatrix
| BDS | +BDSAlm+BDSNav+BDSIon+BDSUtc |                  |     |     |     |                  |     |           |     |
| --- | ---------------------------- | ---------------- | --- | --- | --- | ---------------- | --- | --------- | --- |
| QZS | +QZSNav+QZSAlm               |                  |     |     |     |                  |     |           |     |
|     | +PVTCartesian                | +PosCovCartesian |     |     |     | +VelCovCartesian |     | +BaseVec- |     |
PVTCart
torCart
PVTGeod +PVTGeodetic+PosCovGeodetic+VelCovGeodetic+BaseVector-
Geod+PosLocal
| PVTExtra | +DOP+PVTSupport+PVTSupportA+EndOfPVT |     |     |     |     |     |     |     |     |
| -------- | ------------------------------------ | --- | --- | --- | --- | --- | --- | --- | --- |
| Attitude | +AttEuler+AttCovEuler+EndOfAtt       |     |     |     |     |     |     |     |     |
+ReceiverTime+xPPSOffset
Time
Event +ExtEvent +ExtEventPVTCartesian +ExtEventPVTGeodetic +Ex-
tEventBaseVectGeod+ExtEventAttEuler
+DiffCorrIn+BaseStation+RTCMDatum
DiffCorr
Status +SatVisibility +ChannelStatus +ReceiverStatus +InputLink
|     | +OutputLink | +IPStatus |     | +NTRIPClientStatus |     |     | +NTRIPServerStatus |     |     |
| --- | ----------- | --------- | --- | ------------------ | --- | --- | ------------------ | --- | --- |
+QualityInd+DiskStatus+RFStatus+DynDNSStatus+P2PPStatus
+GALAuthStatus
| LBand | +LBandTrackerStatus |     |     | +LBandBeams |     | +LBandRaw |     | +FugroDDS |     |
| ----- | ------------------- | --- | --- | ----------- | --- | --------- | --- | --------- | --- |
+FugroStatus
| UserGroups | +Group1+Group2+Group3+Group4 |     |     |     |     |     |     |     |     |
| ---------- | ---------------------------- | --- | --- | --- | --- | --- | --- | --- | --- |
PostProcess +MeasEpoch +MeasExtra +GEORawL1 +GPSNav +GPSIon +GP-
SUtc+GLONav+GLOTime+GALNav+GALIon+GALUtc+GALGst-
Gps+GEONav+BDSNav+BDSIon+BDSUtc+QZSNav+DiffCorrIn
+ReceiverSetup+Commands+ExtEvent
| Rinex | +MeasEpoch | +GPSNav |            | +GPSCNav |         | +GPSIon | +GPSUtc | +GLONav |     |
| ----- | ---------- | ------- | ---------- | -------- | ------- | ------- | ------- | ------- | --- |
|       | +GALNav    | +GALUtc | +GALGstGps |          | +GEONav |         | +BDSNav | +QZSNav |     |
+PVTGeodetic+ReceiverSetup+Comment
| RinexMeas3 | +Meas3Ranges+GPSCNav+GPSNav+GPSIon+GPSUtc+GLONav |         |            |     |         |     |         |         |     |
| ---------- | ------------------------------------------------ | ------- | ---------- | --- | ------- | --- | ------- | ------- | --- |
|            | +GALNav                                          | +GALUtc | +GALGstGps |     | +GEONav |     | +BDSNav | +QZSNav |     |
+ReceiverSetup+Comment
200

3CommandLineReference
| Messages(Continued) |     |     |     | Description |     |            |     |            |     |           |     |      |
| ------------------- | --- | --- | --- | ----------- | --- | ---------- | --- | ---------- | --- | --------- | --- | ---- |
|                     |     |     |     | +MeasEpoch  |     | +MeasExtra |     | +EndOfMeas |     | +GPSRawCA |     | +GP- |
Support
|     |     |     |     | SRawL2C    | +GPSRawL5   |            |     | +GLORawCA  |     | +GALRawFNAV |     | +GAL-   |
| --- | --- | --- | --- | ---------- | ----------- | ---------- | --- | ---------- | --- | ----------- | --- | ------- |
|     |     |     |     | RawINAV    | +GALRawCNAV |            |     | +GEORawL1  |     | +GEORawL5   |     | +BDSRaw |
|     |     |     |     | +BDSRawB1C |             | +BDSRawB2a |     | +BDSRawB2b |     | +NAVICRaw   |     | +QZS-   |
RawL1CA+QZSRawL2C+QZSRawL5+GPSNav+GPSAlm+GPSIon
|     |     |     |     | +GPSUtc    | +GLONav      |                     | +GLOAlm      |                 | +GLOTime       | +GALNav         |            | +GALAlm |
| --- | --- | --- | --- | ---------- | ------------ | ------------------- | ------------ | --------------- | -------------- | --------------- | ---------- | ------- |
|     |     |     |     | +GALIon    | +GALUtc      |                     | +GALGstGps   |                 | +GALAuthStatus |                 |            | +GEONav |
|     |     |     |     | +GEOAlm    | +BDSAlm      |                     | +BDSNav      |                 | +BDSIon        | +BDSUtc         |            | +QZSNav |
|     |     |     |     | +QZSAlm    | +PVTGeodetic |                     |              | +PosCovGeodetic |                | +BaseVectorGeod |            |         |
|     |     |     |     | +AttEuler  | +DOP         |                     | +PVTSupport  |                 | +PVTSupportA   |                 | +EndOfPVT  |         |
|     |     |     |     | +ExtEvent  | +DiffCorrIn  |                     | +BaseStation |                 | +ChannelStatus |                 | +Receiver- |         |
|     |     |     |     | Status     | +InputLink   |                     | +OutputLink  |                 | +ReceiverSetup |                 | +Commands  |         |
|     |     |     |     | +RxMessage |              | +LBandTrackerStatus |              |                 | +LBandRaw      |                 | +FugroDDS  |         |
+FugroStatus+IPStatus+NTRIPClientStatus+NTRIPServerStatus
+QualityInd+LBandBeams+DiskStatus+RFStatus+DynDNSSta-
tus+P2PPStatus
TheInterval argumentdefinestherateatwhichtheSBFblocksspecifiedintheMessagesar-
gument are output. If set to off, the SBF blocks are disabled. If set to OnChange, the SBF
blocksareoutputattheirnaturalrenewalrate(seesection4.1.8).Ifaspecificintervalisspec-
ified(e.g. sec1correspondstoanintervalof1second),theSBFblocksaredecimatedfrom
theirrenewalratetothespecifiedinterval. Someblockscanonlybeoutputattheirrenewal
rate(e.g. theGPSNavblock). For theseblocks, thereceiverignoresthe valueoftheInterval
argumentandalwaysassumesOnChange. Thelistofthoseblockscanbefoundinappendix
B(seethe"FlexRate"column).
PleasemakesurethattheconnectionspecifiedbyCdisconfiguredtoallowSBFoutput(this
| isthedefaultforallconnections). |     |     |     | SeethesetDataInOutcommand. |     |     |     |     |     |     |     |     |
| ------------------------------- | --- | --- | --- | -------------------------- | --- | --- | --- | --- | --- | --- | --- | --- |
Res1toRes4arereservedvaluesofStream. Thesestreamsarenotsavedintheconfigura-
tionfilesand,asaconsequence,theywillalwaysberesetatboottime. Formostusers,itis
notrecommendedtousethesestreams.
Example
TooutputtheMeasEpochblockat10HzandthePVTGeodeticblockat1HzonCOM1,use
thefollowingsequence:
| COM1>      | sso,     | Stream1, |       | COM1, MeasEpoch,   |     |         | msec100 | <CR> |     |     |     |     |
| ---------- | -------- | -------- | ----- | ------------------ | --- | ------- | ------- | ---- | --- | --- | --- | --- |
| $R: sso,   | Stream1, |          | COM1, | MeasEpoch,         |     | msec100 |         |      |     |     |     |     |
| SBFOutput, |          | Stream1, |       | COM1, MeasEpoch,   |     |         | msec100 |      |     |     |     |     |
| COM1>      | sso,     | Stream2, |       | COM1, PVTGeodetic, |     |         | sec1    | <CR> |     |     |     |     |
| $R: sso,   | Stream2, |          | COM1, | PVTGeodetic,       |     | sec1    |         |      |     |     |     |     |
| SBFOutput, |          | Stream2, |       | COM1, PVTGeodetic, |     |         | sec1    |      |     |     |     |     |
COM1>
201

3CommandLineReference
|                             | 3.2.17 | RTCM    | v2.x Settings     |     |
| --------------------------- | ------ | ------- | ----------------- | --- |
| sr2c setRTCMv2Compatibility |        | PRCType | GLOToD RTKVersion |     |
gr2c getRTCMv2Compatibility
|     |     | Standard   | Tk v2.1        |     |
| --- | --- | ---------- | -------------- | --- |
|     |     | GroupDelay | Tb v2.2orLater |     |
RxControl:Communication>InputSettings>DifferentialCorrections>RTCMv2
Use these commands to define/inquire the compatibility of the RTCM 2.x input correction
stream. Thiscommandappliestoroverreceiversonlyandshouldbeusedincasetheavail-
ablebasestationcorrectionstreamisnotfullycompatiblewiththelatestversionoftheRTCM
2.xstandard.
ThePRCTypeargumentisusedtohandleadifferenceintheinterpretationofDGNSScorrec-
tions between the version 2.0 of the RTCM standard and later versions. If the base station
issendingRTCMMessageType1basedonversion2.0,thevalueGroupDelaymustbese-
lectedtohaveacorrectusageofincomingcorrections.
The GLOToD argument specifies how to interpret the time-of-day field in the differential
GLONASS correction message (MT31). Select Tb to be compatible with RTCM version up to
2.2,andselectTktobecompatiblewithRTCM2.3andlater.
The argument specifies if the base station encodes RTK correction messages
RTKVersion
(MT18 to MT21) according to version 2.1 of the RTCM standard, or according to version 2.2
orabove.
Example
TomaketoroverreceivercompatiblewithabasestationsendingRTCM2.2corrections,use:
|     | COM1>                | sr2c, , Tb | <CR>      |                 |
| --- | -------------------- | ---------- | --------- | --------------- |
|     | $R: sr2c,            | , Tb       |           |                 |
|     | RTCMv2Compatibility, |            | Standard, | Tb, v2.2orLater |
COM1>
202

3CommandLineReference
sr2h setRTCMv2EphemerisHoldoff TimeGPS TimeGLO
gr2h getRTCMv2EphemerisHoldoff
0...300s 0...300s
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv2
Thiscommandspecifiesthedelayinapplyingnewnavigationdatasetswhengeneratingdif-
ferentialGPSandGLONASScorrectionmessagessuchasMT1andMT31.
The delay can be set independently for GPS and GLONASS satellites with the TimeGPS and
TimeGLOarguments.
Upon reception of a new navigation data set from GPS(GLONASS) satellites (IOD change),
the differential corrections continue to refer to the previous data set for TimeGPS(TimeGLO)
seconds.
Example
COM1> sr2h, 60, 0<CR>
$R: sr2h, 60, 0
RTCMv2EphemerisHoldoff, 60, 0
COM1>
203

3CommandLineReference
sr2f setRTCMv2Formatting ReferenceID GLOToD
gr2f getRTCMv2Formatting
0...1023 Tk
Tb
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv2
Usethesecommandstodefine/inquirethereferencestationIDassignedtothereceiverwhen
operating in base station mode. The reference station ID is transmitted in the first word of
eachoutgoingRTCMv2.xmessage.
The argument GLOToD specifies how to encode the time-of-day field in the differential
GLONASS correction message (MT31). Select Tb to be compatible with RTCM version up to
2.2,andselectTktobecompatiblewithRTCM2.3andlater.
Examples
COM1> sr2f, 345 <CR>
$R: sr2f, 345
RTCMv2Formatting, 345, Tk
COM1>
COM1> gr2f <CR>
$R: gr2f
RTCMv2Formatting, 345, Tk
COM1>
204

3CommandLineReference
| sr2i setRTCMv2Interval |     | Message | ZCount       |     |     |
| ---------------------- | --- | ------- | ------------ | --- | --- |
| gr2i getRTCMv2Interval |     | Message |              |     |     |
|                        |     | +RTCM1  | 1...2...1000 |     |     |
+RTCM3
+RTCM9
+RTCM16
+RTCM17
+RTCM22
+RTCM23|24
+RTCM31
+RTCM32
all
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv2
Usethesecommandstodefine/inquireat whichintervaltheRTCMv2.xmessagesspecified
intheMessageargumentshouldbegenerated. TherelatedsetRTCMv2IntervalObscom-
mandmustbeusedtospecifytheintervalofsomeRTK-relatedmessagessuchasmessages
18and19.
TheintervalforeverymessageisgivenintheZCount argument,inunitsof0.6seconds. For
example,togenerateamessageevery6seconds,ZCount shouldbesetto10.
For the ephemerides message (RTCM17), the ephemerides are sent out one satellite at a
time,ataratespecifiedbythiscommand. Forinstance,ifZCountissetto1andthereare12
ephemeridestosendout,ittakes0.6*12=7.2secondstosendthewholeephemeridesset.
The intervals specified with this command are not connection-specific: all the connections
whichoutputagivenRTCMv2.xmessagewilloutputitwiththesameinterval.
NotethatthiscommandonlydefinestheintervalofRTCMmessages.Tomakethereceiverac-
tuallyoutputthesemessages,usethesetRTCMv2OutputandsetDataInOutcommands.
RefertoappendixDforanoverviewofthesupportedRTCMv2.xmessages.
Examples
|     | COM1>           | sr2i, | RTCM22, | 15      | <CR> |
| --- | --------------- | ----- | ------- | ------- | ---- |
|     | $R: sr2i,       |       | RTCM22, | 15      |      |
|     | RTCMv2Interval, |       |         | RTCM22, | 15   |
COM1>
|     | COM1> | gr2i | <CR> |     |     |
| --- | ----- | ---- | ---- | --- | --- |
$R: gr2i
|     | RTCMv2Interval, |     |     | RTCM1,     | 2   |
| --- | --------------- | --- | --- | ---------- | --- |
|     | RTCMv2Interval, |     |     | RTCM3,     | 2   |
|     | RTCMv2Interval, |     |     | RTCM16,    | 2   |
|     | RTCMv2Interval, |     |     | RTCM22,    | 15  |
|     | RTCMv2Interval, |     |     | RTCM23|24, | 2   |
COM1>
205

3CommandLineReference
| sr2b setRTCMv2IntervalObs | Message Interval    |     |     |
| ------------------------- | ------------------- | --- | --- |
| gr2b getRTCMv2IntervalObs | Message             |     |     |
|                           | +RTCM18|19 1...600s |     |     |
+RTCM20|21
all
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv2
Usethesecommandstodefine/inquireatwhichintervaltheRTCMv2.xmessagesspecifiedin
the Message argument should be generated. The related setRTCMv2Interval command
mustbeusedtospecifytheintervalofothersupportedRCTCMv2.xmessages.
The intervals specified with this command are not connection-specific: all the connections
whichoutputagivenRTCMv2.xmessagewilloutputitwiththesameinterval.
NotethatthiscommandonlydefinestheintervalofRTCMmessages.Tomakethereceiverac-
tuallyoutputthesemessages,usethesetRTCMv2OutputandsetDataInOutcommands.
Examples
| COM1>              | sr2b, RTCM20|21, | 2 <CR>     |     |
| ------------------ | ---------------- | ---------- | --- |
| $R: sr2b,          | RTCM20|21,       | 2          |     |
| RTCMv2IntervalObs, |                  | RTCM20|21, | 2   |
COM1>
| COM1> | gr2b <CR> |     |     |
| ----- | --------- | --- | --- |
$R: gr2b
| RTCMv2IntervalObs, |     | RTCM18|19, | 1   |
| ------------------ | --- | ---------- | --- |
| RTCMv2IntervalObs, |     | RTCM20|21, | 2   |
COM1>
206

3CommandLineReference
| sr2m setRTCMv2Message16 | Message(90) |     |     |
| ----------------------- | ----------- | --- | --- |
gr2m getRTCMv2Message16
Unknown
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv2
Use these commands to define/inquire the string that will be transmitted in the RTCM v2.x
| message16. | TheargumentMessagecancontainupto90characters. |     |     |
| ---------- | --------------------------------------------- | --- | --- |
Notethatthiscommandonlydefinesthecontentofmessage16. Tomakethereceiveractu-
allyoutputthismessage,usethesetRTCMv2OutputandsetDataInOutcommands.
Example
Tosendthestring"Hello"inmessage16overCOM2atthedefaultinterval,usethefollowing
sequence:
| COM1>            | sr2m, Hello | <CR>     |        |
| ---------------- | ----------- | -------- | ------ |
| $R: sr2m,        | Hello       |          |        |
| RTCMv2Message16, |             | "Hello"  |        |
| COM1>            | sr2o, COM2, | RTCM16   | <CR>   |
| $R: sr2o,        | COM2,       | RTCM16   |        |
| RTCMv2Output,    |             | COM2,    | RTCM16 |
| COM1>            | sdio, COM2, | , RTCMv2 | <CR>   |
| $R: sdio,        | COM2,       | , RTCMv2 |        |
| DataInOut,       | COM2,       | auto,    | RTCMv2 |
COM1>
207

3CommandLineReference
| sr2o setRTCMv2Output |     | Cd           | Messages   |     |     |     |
| -------------------- | --- | ------------ | ---------- | --- | --- | --- |
| gr2o getRTCMv2Output |     | Cd           |            |     |     |     |
|                      |     | +COM1        | none       |     |     |     |
|                      |     | +COM2        | +RTCM1     |     |     |     |
|                      |     | +COM3        | +RTCM3     |     |     |     |
|                      |     | +COM4        | +RTCM9     |     |     |     |
|                      |     | +USB1        | +RTCM16    |     |     |     |
|                      |     | +USB2        | +RTCM18|19 |     |     |     |
|                      |     | +IP10...IP17 | +RTCM20|21 |     |     |     |
|                      |     | +NTR1        | +RTCM22    |     |     |     |
|                      |     | +NTR2        | +RTCM23|24 |     |     |     |
|                      |     | +NTR3        | +RTCM31    |     |     |     |
|                      |     | +NTR4        | +RTCM32    |     |     |     |
|                      |     | +IPS1        | +RTCM17    |     |     |     |
|                      |     | +IPS2        | +DGPS      |     |     |     |
|                      |     | +IPS3        | +RTK       |     |     |     |
all
+IPS4
+IPS5
+IPR1
+IPR2
+IPR3
+IPR4
+IPR5
all
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv2
Use these commands to define/inquire which RTCM v2.x messages are enabled for output
onagivenconnectiondescriptor(Cd-see1.1.5). TheMessagesargumentspecifiestheRTCM
messagetypestobeenabled. Somepairsofmessagesarealwaysenabledtogether,suchas
messages 18 and 19. DGPS is an alias for "RTCM1+RTCM3+RTCM31" and RTK is an alias for
"RTCM3+RTCM18|19+RTCM22+RTCM31".
RefertoappendixDforanoverviewofthesupportedRTCMv2.xmessages.
PleasemakesurethattheconnectionspecifiedbyCdisconfiguredtoallowRTCMv2output,
whichcanbedonewiththesetDataInOutcommand. Theintervalatwhicheachmessage
isoutputistobespecifiedwiththesetRTCMv2IntervalorthesetRTCMv2IntervalObs
command.
Example
ToenableRTCMv2.xmessages3,18,19and22onCOM2,usethefollowingsequence:
|     | COM1>         | sr2o, | COM2, | RTCM3+RTCM18|19+RTCM22 |                        | <CR> |
| --- | ------------- | ----- | ----- | ---------------------- | ---------------------- | ---- |
|     | $R:           | sr2o, | COM2, | RTCM3+RTCM18|19+RTCM22 |                        |      |
|     | RTCMv2Output, |       |       | COM2,                  | RTCM3+RTCM18|19+RTCM22 |      |
|     | COM1>         | sdio, | COM2, | , RTCMv2               | <CR>                   |      |
|     | $R:           | sdio, | COM2, | , RTCMv2               |                        |      |
|     | DataInOut,    |       | COM2, | auto,                  | RTCMv2                 |      |
COM1>
208

3CommandLineReference
| sr2u setRTCMv2Usage MsgUsage |     |     |     |     |
| ---------------------------- | --- | --- | --- | --- |
gr2u getRTCMv2Usage
none
+RTCM1
+RTCM3
+RTCM9
+RTCM15
+RTCM18|19
+RTCM20|21
+RTCM22
+RTCM23|24
+RTCM31
+RTCM32
+RTCM34
+RTCM17
+RTCM59
all
RxControl:Communication>InputSettings>DifferentialCorrections>RTCMv2
Use this command to restrict the list of incoming RTCM v2.x messages that the receiver is
allowedtouseinitsdifferentialPVTcomputation.
AshortdescriptionofthesupportedRTCMv2.xmessagescanbefoundinappendixD.
Example
ToonlyacceptRTCM1andRTCM3correctionsfromthebasestation1011,usethefollowing
sequence:
| COM1>          | sr2u, RTCM1+RTCM3 | <CR>      |         |          |
| -------------- | ----------------- | --------- | ------- | -------- |
| $R: sr2u,      | RTCM1+RTCM3       |           |         |          |
| RTCMv2Usage,   | RTCM1+RTCM3       |           |         |          |
| COM1>          | sdcu, , , manual, | 1011 <CR> |         |          |
| $R: sdcu,      | , , manual,       | 1011      |         |          |
| DiffCorrUsage, | LowLatency,       | 3600.0,   | manual, | 1011 ... |
COM1>
209

3CommandLineReference
|                          | 3.2.18 | RTCM |                | v3.x | Settings |
| ------------------------ | ------ | ---- | -------------- | ---- | -------- |
| sr3t setRTCMv3CRSTransfo |        | Mode | TargetName(32) |      |          |
gr3t getRTCMv3CRSTransfo
auto
manual
RxControl:Communication>InputSettings>DifferentialCorrections>RTCMv3
Use this command to specify how to apply the coordinate reference system (CRS) transfor-
mationparameterscontainedinRTCMv3.xmessagetypes1021to1023.
In auto mode (the default), the receiver decodes and applies the coordinate transforma-
tionparametersfrommessagetypes1021-1023. IfyourRTKprovidersendstransformation
parameters for more than one target CRS, the receiver selects the first transformation pa-
rametersitreceives.
In mode, you can force the receiver to only apply the transformation to the tar-
manual
getCRSspecifiedwiththesecondargument. TheTargetNameargumentmustexactlymatch
thenameusedbytheRTKprovider. Theavailabletargetdatumnamescanbefoundinthe
RTCMDatumSBFblock.
Example
ToforceusingthetargetCRSidentifiedas"4258"bytheRTKnetwork,use:
|     | COM1>             | sr3t, manual, |     | "4258"<CR> |        |
| --- | ----------------- | ------------- | --- | ---------- | ------ |
|     | $R: sr3t,         | manual,       |     | "4258"     |        |
|     | RTCMv3CRSTransfo, |               |     | manual,    | "4258" |
COM1>
210

3CommandLineReference
| sr3d setRTCMv3Delay Delay |     |     |     |
| ------------------------- | --- | --- | --- |
gr3d getRTCMv3Delay
0.0...600.0s
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv3
UsethiscommandtoinstructthereceivertogenerateandoutputRTCMv3.xmessageswith
acertaindelay.
ItispossibletoimposeaglobaldelaytoallRTCMv3.xmessagesbysettingtheDelaytoanon-
zerovalue. Thiscanbeusedinsituationswheremultiplebasestationsmustbeconfigured
to transmit their corrections in a time-multiplexed way. For example, base station A would
computeandtransmititscorrectionsatevery10-secondepoch(intheGPStimescale),and
base station B would compute and transmit its corrections 5 seconds after the 10-second
epochs. Inthatcase,receiverBwouldbeconfiguredwiththeDelay argumentsetto5.
SeealsothesetRTCMv3Intervalcommandtoconfigurethemessageinterval.
Example
To generate the RTCM1001 message with an interval of 10 seconds and a time shift of 2
seconds,use:
| COM1>           | sr3i, RTCM1001|2, |             | 10 <CR> |
| --------------- | ----------------- | ----------- | ------- |
| $R: sr3i,       | RTCM1001|2,       |             | 10      |
| RTCMv3Interval, |                   | RTCM1001|2, | 10      |
| COM1>           | sr3d, 2           | <CR>        |         |
| $R: sr3d,       | 2                 |             |         |
| RTCMv3Delay,    |                   | 2           |         |
COM1>
211

3CommandLineReference
sr3f setRTCMv3Formatting ReferenceID MSMSignals GLOL2 RxType(32)
gr3f getRTCMv3Formatting
0...4095 +GPSL1CA L2CA default
+GPSL1PY L2P
+GPSL2PY
+GPSL2C
+GPSL5
+GLOL1CA
+GLOL2P
+GLOL2CA
+GLOL3
+GALL1BC
+GALE6BC
+GALE5a
+GALE5b
+GALE5
+GEOL1
+GEOL5
+BDSB1I
+BDSB2I
+BDSB3I
+BDSB1C
+BDSB2a
+BDSB2b
+QZSL1CA
+QZSL2C
+QZSL5
+NAVICL5
all
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv3
UsethesecommandstoconfiguretheRTCMv3.xmessagecontentswhenoperatinginbase
stationmode.
TheReferenceIDargumentspecifiesthereferencestationIDtransmittedintheheaderofeach
outgoingRTCMv3.xmessage.
TheMSMSignalsargumentspecifiesthesignaltypestobeencodedinMSMmessages. Foran
observable to be actually encoded in MSM, the corresponding signal type must be enabled
withthiscommand,thesignalmustbeenabledfortracking(seethesetSignalTracking
command),andasuitableMSMmessagemustbeenabledwiththesetRTCMv3Outputcom-
mand.
TheGLOL2argumentappliestomessagetypes1011and1012(GLONASSL1andL2observ-
ables). ItspecifieswhichoftheL2PortheL2CAobservablesmustbeencodedinRTCM1011
andRTCM1012.
TheRxTypeargumentcanbeusedtochangethereceivertypethatistransmittedinmessage
1033,i.e. tochangethewaythereceiveridentifiesitselftotheRTCMnetwork. SettingRxType
to"default"revertstothedefaultreceivertype.
Example
COM1> sr3f, 345 <CR>
$R: sr3f, 345
RTCMv3Formatting, 345, GPSL1CA+GPSL2PY+GLOL1CA+GLOL2CA+GALL1BC+
GALE5a+BDSB1I+BDSB2I+QZSL1CA+QZSL2C, L2CA, default
COM1>
212

3CommandLineReference
sr3i setRTCMv3Interval Message Interval
gr3i getRTCMv3Interval Message
+RTCM1001|2 0.1 ...1.0
...600.0s
+RTCM1003|4
+RTCM1005|6
+RTCM1007|8
+RTCM1009|10
+RTCM1011|12
+RTCM1013
+RTCM1019
+RTCM1020
+RTCM1029
+RTCM1033
+RTCM1042
+RTCM1044
+RTCM1045
+RTCM1046
+RTCM1230
+MSM1...MSM7
all
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv3
Usethesecommandstodefine/inquireatwhichintervalRTCMv3.xmessagesshouldbegen-
erated.
The intervals specified with this command are not connection-specific: all the connections
whichoutputagivenRTCMv3.xmessagewilloutputitwiththesameinterval.
UsingMSMifortheMessageargumentsetstheintervalofallMultipleSignalMessagesoftype
i. RefertoappendixDforanoverviewofthesupportedRTCMv3.xmessages.
Fortheephemeridesmessages(e.g. RTCM1019),theephemeridesaresentoutonesatellite
atatime,ataratespecifiedbythiscommand.Forinstance,ifIntervalissetto1andthereare
12 GPS ephemerides to send out, it takes 12 seconds to send the whole GPS ephemerides
set.
Bydefault,RTCMv3.xmessagesaregeneratedatintegermultiplesofthespecifiedintervalin
theGPStimescale.ThecommandsetRTCMv3Delaycanbeusedtointroduceatimeoffset.
NotethatthiscommandonlydefinestheintervalofRTCMmessages.Tomakethereceiverac-
tuallyoutputthesemessages,usethesetRTCMv3OutputandsetDataInOutcommands.
Example
COM1> sr3i, RTCM1001|2, 2 <CR>
$R: sr3i, RTCM1001|2, 2
RTCMv3Interval, RTCM1001|2, 2
COM1>
213

3CommandLineReference
| sr3m setRTCMv3Message1029 | Message(120) |     |     |
| ------------------------- | ------------ | --- | --- |
gr3m getRTCMv3Message1029
Unknown
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv3
Use these commands to define/inquire the string that will be transmitted in the RTCM v3.x
| message1029. | TheargumentMessagecancontainupto120characters. |     |     |
| ------------ | ---------------------------------------------- | --- | --- |
Note that this command only defines the content of message 1029. To make the receiver
actuallyoutputthismessage,usethesetRTCMv3OutputandsetDataInOutcommands.
Example
Tosendthestring"Hello"inmessage1029overCOM2atthedefaultinterval,usethefollow-
ingsequence:
| COM1>              | sr3m, Hello | <CR>     |          |
| ------------------ | ----------- | -------- | -------- |
| $R: sr3m,          | Hello       |          |          |
| RTCMv3Message1029, |             | "Hello"  |          |
| COM1>              | sr3o, COM2, | RTCM1029 | <CR>     |
| $R: sr3o,          | COM2,       | RTCM1029 |          |
| RTCMv3Output,      |             | COM2,    | RTCM1029 |
| COM1>              | sdio, COM2, | , RTCMv3 | <CR>     |
| $R: sdio,          | COM2,       | , RTCMv3 |          |
| DataInOut,         | COM2,       | auto,    | RTCMv3   |
COM1>
214

3CommandLineReference
sr3o setRTCMv3Output Cd Messages
gr3o getRTCMv3Output Cd
+COM1 none
+COM2 +RTCM1001
+COM3 +RTCM1002
+COM4 +RTCM1003
+USB1 +RTCM1004
+USB2 +RTCM1005
+IP10...IP17 +RTCM1006
+NTR1 +RTCM1007 ...
RTCM1013
+NTR2
+RTCM1019
+NTR3
+RTCM1020
+NTR4
+RTCM1029
+IPS1
+RTCM1033
+IPS2
+RTCM1042
+IPS3
+RTCM1044
+IPS4
+RTCM1045
+IPS5
+RTCM1046
+IPR1
+RTCM1071
+IPR2
+RTCM1072
+IPR3
+RTCM1073
+IPR4
+RTCM1074
+IPR5
+RTCM1075
all
+RTCM1076
+RTCM1077
+RTCM1081
+RTCM1082
+RTCM1083
+RTCM1084
+RTCM1085
+RTCM1086
+RTCM1087
+RTCM1091
+RTCM1092
+RTCM1093
+RTCM1094
+RTCM1095
+RTCM1096
+RTCM1097
+RTCM1101 ...
RTCM1107
+RTCM1111 ...
RTCM1117
+RTCM1121
+RTCM1122
+RTCM1123
+RTCM1124
+RTCM1125
+RTCM1126
+RTCM1127
+RTCM1131 ...
RTCM1137
+RTCM1230
+MSM1
+MSM2
+MSM3
+MSM4
+MSM5
+MSM6
+MSM7
+Nav
all
RxControl:Communication>OutputSettings>DifferentialCorrections>RTCMv3
Use these commands to define/inquire which RTCM v3.x messages are enabled for output
onagivenconnectiondescriptor(Cd-see1.1.5). TheMessagesargumentspecifiestheRTCM
messagetypestobeenabled.
215

3CommandLineReference
A short description of the supported RTCM v3.x message types can be found in appendix
D. MSMi enables the Multiple Signal Message - Type i from all constellations. Make sure to
disable the legacy observation messages (MT1001-1004 and MT1009-1012) when enabling
MSMmessagesasitisnotadvisedtomixthem.
PleasemakesurethattheconnectionspecifiedbyCdisconfiguredtoallowRTCMv3output,
whichcanbedonewiththesetDataInOutcommand. Theintervalatwhicheachmessage
isoutputistobespecifiedwiththesetRTCMv3Intervalcommand.
Example
To enable RTCM v3.x messages 1001, 1002, 1005 and 1006 on COM2, use the following se-
quence:
| COM1>         | sr3o, COM2, | RTCM1001+RTCM1002+RTCM1005+RTCM1006 |                                     | <CR> |
| ------------- | ----------- | ----------------------------------- | ----------------------------------- | ---- |
| $R: sr3o,     | COM2,       | RTCM1001+RTCM1002+RTCM1005+RTCM1006 |                                     |      |
| RTCMv3Output, |             | COM2,                               | RTCM1001+RTCM1002+RTCM1005+RTCM1006 |      |
| COM1>         | sdio, COM2, | , RTCMv3                            | <CR>                                |      |
| $R: sdio,     | COM2,       | , RTCMv3                            |                                     |      |
| DataInOut,    | COM2,       | auto,                               | RTCMv3                              |      |
COM1>
216

3CommandLineReference
sr3u setRTCMv3Usage MsgUsage
gr3u getRTCMv3Usage
none
+RTCM1001 ...
RTCM1013
+RTCM1015
+RTCM1016
+RTCM1017
+RTCM1019 ...
RTCM1027
+RTCM1029
+RTCM1033
+RTCM1037
+RTCM1038
+RTCM1039
+RTCM1042
+RTCM1044
+RTCM1045
+RTCM1046
+RTCM1071 ...
RTCM1077
+RTCM1081 ...
RTCM1087
+RTCM1091 ...
RTCM1097
+RTCM1111 ...
RTCM1117
+RTCM1121 ...
RTCM1127
+RTCM1230
+MSM1
+MSM2
+MSM3
+MSM4
+MSM5
+MSM6
+MSM7
+Nav
all
RxControl:Communication>InputSettings>DifferentialCorrections>RTCMv3
Use this command to restrict the list of incoming RTCM v3.x messages that the receiver is
allowedtouseinitsdifferentialPVTcomputation.
AshortdescriptionofthesupportedRTCMv3.xmessagescanbefoundinappendixD.MSMi
isanaliastoenabletheMultipleSignalMessage-Typeifromallconstellationsatonce.
Example
To only accept RTCM1001 and RTCM1002 corrections from the base station 1011, use the
followingsequence:
COM1> sr3u, RTCM1001+RTCM1002 <CR>
$R: sr3u, RTCM1001+RTCM1002
RTCMv3Usage, RTCM1001+RTCM1002
COM1> sdcu, , , manual, 1011 <CR>
$R: sdcu, , , manual, 1011
DiffCorrUsage, LowLatency, 3600.0, manual, 1011 ...
COM1>
217

3CommandLineReference
| 3.2.19                  | CMR v2.0    | Settings |
| ----------------------- | ----------- | -------- |
| sc2f setCMRv2Formatting | ReferenceID |          |
gc2f getCMRv2Formatting
0...31
RxControl:Communication>OutputSettings>DifferentialCorrections>CMRv2
Usethesecommandstodefine/inquirethereferencestationIDassignedtothereceiverwhen
operatinginbasestationmode.ThereferencestationIDistransmittedintheheaderofeach
outgoingCMRv2.0message.
Examples
| COM1> sc2f,      | 12 <CR> |     |
| ---------------- | ------- | --- |
| $R: sc2f,        | 12      |     |
| CMRv2Formatting, | 12      |     |
COM1>
| COM1> gc2f | <CR> |     |
| ---------- | ---- | --- |
$R: gc2f
| CMRv2Formatting, | 12  |     |
| ---------------- | --- | --- |
COM1>
218

3CommandLineReference
| sc2i setCMRv2Interval |     | Message |     | Interval   |     |     |
| --------------------- | --- | ------- | --- | ---------- | --- | --- |
| gc2i getCMRv2Interval |     | Message |     |            |     |     |
|                       |     | +CMR0   |     | 0.1 ...1.0 |     |     |
...600.0s
+CMR1
+CMR2
+CMR3
all
RxControl:Communication>OutputSettings>DifferentialCorrections>CMRv2
Usethesecommandstodefine/inquireatwhichintervalCMRv2.0messagesshouldbegen-
erated.
The intervals specified with this command are not connection-specific: all the connections
whichoutputagivenCMRv2.0messagewilloutputitwiththesameinterval.
Note that this command only defines the interval of CMR messages. To make the receiver
actuallyoutputthesemessages,usethesetCMRv2OutputandsetDataInOutcommands.
RefertoappendixDforanoverviewofthesupportedCMRv2.0messages.
Examples
|     | COM1>          | sc2i, | CMR0, | 2     | <CR> |     |
| --- | -------------- | ----- | ----- | ----- | ---- | --- |
|     | $R:            | sc2i, | CMR0, | 2     |      |     |
|     | CMRv2Interval, |       |       | CMR0, | 2    |     |
COM1>
|     | COM1>          | gc2i                | <CR> |       |                  |         |
| --- | -------------- | ------------------- | ---- | ----- | ---------------- | ------- |
|     | $R:            | gc2i CMRv2Interval, |      |       | CMR0, 2          |         |
|     | CMRv2Interval, |                     |      | CMR1, | 1 CMRv2Interval, | CMR2, 1 |
COM1>
219

3CommandLineReference
| sc2m setCMRv2Message2 |     | ShortID(8) |     | LongID(50) |     | COGO(16) |     |
| --------------------- | --- | ---------- | --- | ---------- | --- | -------- | --- |
gc2m getCMRv2Message2
|     |     | Unknown |     | Unknown |     | Unknown |     |
| --- | --- | ------- | --- | ------- | --- | ------- | --- |
RxControl:Communication>OutputSettings>DifferentialCorrections>CMRv2
Use these commands to define/inquire the strings that will be transmitted in the CMR v2.0
message2.
TheargumentShortIDistheshortstationID.Itcancontainupto8charactersincompliance
withtheCMRstandard. Iflessthan8charactersaredefined,thestringwillberightjustified
andpaddedwithspaces.
TheargumentLongIDisthelongstationID.Itcancontainupto50charactersincompliance
withtheCMRstandard. Iflessthan50charactersaredefined,thestringwillberightjustified
andpaddedwithspaces.
TheargumentCOGOistheCOGOcode. Itcancontainupto16charactersincompliancewith
theCMRstandard. Iflessthan16charactersaredefined,thestringwillberightjustifiedand
paddedwithspaces.
Notethatthiscommandonlydefinesthecontentsofmessage2. Tomakethereceiveractu-
allyoutputthismessage,usethesetCMRv2OutputandsetDataInOutcommands.
Example
Tosendthestring"Hello"asshortstationIDandsendCMR2messagesthroughCOM2,use
thefollowingsequence:
|     | COM1>          | sc2m, | Hello |          | <CR>    |            |           |
| --- | -------------- | ----- | ----- | -------- | ------- | ---------- | --------- |
|     | $R: sc2m,      |       | Hello |          |         |            |           |
|     | CMRv2Message2, |       |       | "Hello", |         | "Unknown", | "Unknown" |
|     | COM1>          | sc2o, | COM2, |          | CMR2    | <CR>       |           |
|     | $R: sc2o,      |       | COM2, | CMR2     |         |            |           |
|     | CMRv2Output,   |       |       | COM2,    | CMR2    |            |           |
|     | COM1>          | sdio, | COM2, |          | , CMRv2 | <CR>       |           |
|     | $R: sdio,      |       | COM2, | ,        | CMRv2   |            |           |
|     | DataInOut,     |       | COM2, |          | auto,   | CMRv2      |           |
COM1>
220

3CommandLineReference
| sc2o setCMRv2Output |     | Cd    | Messages |     |     |
| ------------------- | --- | ----- | -------- | --- | --- |
| gc2o getCMRv2Output |     | Cd    |          |     |     |
|                     |     | +COM1 | none     |     |     |
|                     |     | +COM2 | +CMR0    |     |     |
|                     |     | +COM3 | +CMR1    |     |     |
|                     |     | +COM4 | +CMR2    |     |     |
|                     |     | +USB1 | +CMR3    |     |     |
|                     |     | +USB2 | all      |     |     |
+IP10...IP17
+NTR1
+NTR2
+NTR3
+NTR4
+IPS1
+IPS2
+IPS3
+IPS4
+IPS5
+IPR1
+IPR2
+IPR3
+IPR4
+IPR5
all
RxControl:Communication>OutputSettings>DifferentialCorrections>CMRv2
Use these commands to define/inquire which CMR v2.0 messages are enabled for output
onagivenconnectiondescriptor(Cd-see1.1.5). TheMessagesargumentspecifiestheCMR
message types to be enabled. Refer to appendix D for an overview of the supported CMR
v2.0messages.
Please make sure that the connection specified by Cd is configured to allow CMRv2 output,
whichcanbedonewiththesetDataInOutcommand. Theintervalatwhicheachmessage
isoutputistobespecifiedwiththesetCMRv2Intervalcommand.
Example
ToenableCMRv2.0message0onCOM2,usethefollowingsequence:
|     | COM1>        | sc2o, | COM2, | CMR0    | <CR>       |
| --- | ------------ | ----- | ----- | ------- | ---------- |
|     | $R:          | sc2o, | COM2, | CMR0    |            |
|     | CMRv2Output, |       |       | COM2,   | CMR0       |
|     | COM1>        | sdio, | COM2, | ,       | CMRv2 <CR> |
|     | $R:          | sdio, | COM2, | , CMRv2 |            |
|     | DataInOut,   |       | COM2, | auto,   | CMRv2      |
COM1>
221

3CommandLineReference
| sc2u setCMRv2Usage MsgUsage |     |     |     |     |
| --------------------------- | --- | --- | --- | --- |
gc2u getCMRv2Usage
none
+CMR0
+CMR1
+CMR2
+CMR3
+CMR0p
+CMR0w
all
RxControl:Communication>InputSettings>DifferentialCorrections>CMRv2
Use this command to restrict the list of incoming CMR v2.0 messages that the receiver is
allowedtouseinitsdifferentialPVTcomputation. CMR0pandCMR0wrefertotheCMR+and
CMR-Wvariantsrespectively.
AshortdescriptionofthesupportedCMRv2.0messagescanbefoundinappendixD.
Example
ToonlyacceptCMR0fromthebasestation12,usethefollowingsequence:
|     | sc2u, CMR0 <CR> |     |     |     |
| --- | --------------- | --- | --- | --- |
COM1>
| $R: sc2u,      | CMR0              |         |         |        |
| -------------- | ----------------- | ------- | ------- | ------ |
| CMRv2Usage,    | CMR0              |         |         |        |
| COM1>          | sdcu, , , manual, | 12 <CR> |         |        |
| $R: sdcu,      | , , manual,       | 12      |         |        |
| DiffCorrUsage, | LowLatency,       | 3600.0, | manual, | 12 ... |
COM1>
222

3CommandLineReference
|                        | 3.2.20 | Internal |              | Disk Logging |     |     |     |     |     |
| ---------------------- | ------ | -------- | ------------ | ------------ | --- | --- | --- | --- | --- |
| sdfa setDiskFullAction |        | Disk     | Action       |              |     |     |     |     |     |
| gdfa getDiskFullAction |        | Disk     |              |              |     |     |     |     |     |
|                        |        | +DSK1    | DeleteOldest |              |     |     |     |     |     |
|                        |        | all      | StopLogging  |              |     |     |     |     |     |
RxControl:Logging>InternalLoggingSettings>GlobalLoggingOptions
Usethesecommandstodefine/inquirewhatthereceivershoulddowhenthediskidentified
byDiskisfull.
Thecurrentlysupportedactionsareasfollows:
|     | Action |     |     | Description                                   |     |     |     |     |           |
| --- | ------ | --- | --- | --------------------------------------------- | --- | --- | --- | --- | --------- |
|     |        |     |     | Theoldestfileonthediskisautomaticallyremoved, |     |     |     |     | unlessthe |
DeleteOldest
|     |     |     |     | oldest           | file is also the | current                                | logging file. | In that      | latter case,  |
| --- | --- | --- | --- | ---------------- | ---------------- | -------------------------------------- | ------------- | ------------ | ------------- |
|     |     |     |     | theloggingstops. |                  | Inincrementalfilenamingmode,iftheauto- |               |              |               |
|     |     |     |     | incremented      | file name        | already                                | exists,       | the existing | file is over- |
written.
|     | StopLogging |     |     | Allloggingactivitystopsonthespecifieddisk. |     |     |     |     |     |
| --- | ----------- | --- | --- | ------------------------------------------ | --- | --- | --- | --- | --- |
Examples
|     |     | sdfa, | DSK1, | StopLogging | <CR> |     |     |     |     |
| --- | --- | ----- | ----- | ----------- | ---- | --- | --- | --- | --- |
COM1>
|     | $R:             | sdfa, DSK1, | StopLogging |                   |     |     |     |     |     |
| --- | --------------- | ----------- | ----------- | ----------------- | --- | --- | --- | --- | --- |
|     | DiskFullAction, |             |             | DSK1, StopLogging |     |     |     |     |     |
COM1>
|     | COM1> | gdfa | <CR> |     |     |     |     |     |     |
| --- | ----- | ---- | ---- | --- | --- | --- | --- | --- | --- |
$R: gdfa
|     | DiskFullAction, |     |     | DSK1, StopLogging |     |     |     |     |     |
| --- | --------------- | --- | --- | ----------------- | --- | --- | --- | --- | --- |
COM1>
223

3CommandLineReference
| ldi lstDiskInfo | Disk | Directory(60) |     |     |     |
| --------------- | ---- | ------------- | --- | --- | --- |
DSK1
all
Use this command to retrieve information about the disk identified by the argument.
Disk
The reply to this command contains the disk size and free space in bytes and the list of all
recordedfilesanddirectories.
Thecontentofdirectoriesisnotshownbydefault. Tolistthecontentofadirectory,usethe
secondargumenttospecifythedirectoryname.
Example
|     | COM1> ldi,    | DSK1 <CR> |     |     |     |
| --- | ------------- | --------- | --- | --- | --- |
|     | $R; ldi, dsk1 |           |     |     |     |
---->
|     | $-- BLOCK           | 1 / 0                 |              |                   |     |
| --- | ------------------- | --------------------- | ------------ | ----------------- | --- |
|     | <?xml version="1.0" | encoding="ISO-8859-1" |              | ?>                |     |
|     | <DiskInfo           | version="0.1"gt;      |              |                   |     |
|     | <Disk name="DSK1"   | total="2030927872"    |              | free="2030764032" | >   |
|     | <File               | name="log.sbf"        | size="16384" | />                |     |
|     | <File               | name="leuv2050.07_"   | size="35196" | />                |     |
</Disk>
</DiskInfo>
COM1>
224

3CommandLineReference
sfn setFileNaming Cd NamingType FileName(20)
gfn getFileNaming Cd
+DSK1 FileName log
all Incremental
IGS15M
IGS1H
IGS6H
IGS24H
RxControl:Logging>InternalLoggingSettings>SBFLoggingandUpload
Usethesecommandstodefine/inquirethefilenamingconventionfortheinternalSBF,NMEA
oruser-messagelogfiles.
IfNamingTypeisFileName,thefilenameisgivenbythethirdargumentFileName,followed
by the extension .sbf, .nma or .ecm for SBF, NMEA and user-message files respectively.
User-messagefilescontainmessagesenteredbythecommandexeEchoMessageprefixed
withtheGPSweeknumberandtimeofweekinseconds.
IfNamingTypeisIncremental,thefilenameisgivenbythefirstfivecharactersoftheFile-
Nameargument(rightpaddedwith"_"ifnecessary),followedbyamodulo-1000counterin-
crementing each time logging is stopped and restarted. The file name extension is .sbf,
.nma or .ecm as described above. If the auto-incremented file name already exists on the
disk,thereceivertakesactionasspecifiedbythesetDiskFullActioncommand.
ThesetofallowedcharactersfortheFileNameargumentis:
_0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz
IfNamingTypeisIGS15M,IGS1H,IGS6HorIGS24H,thereceiverautomaticallycreatesanew
file every 15 minutes, every hour, every 6 hours or every 24 hours respectively, and the file
nameadherestotheIGS/RINEX2.11namingconvention.
The 4-character station identifier is the first four letters of the station code as set by the
setMarkerParameterscommand. Ifthestationcodeisempty,thefirstfourlettersofthe
markernameareused.
If desired, it is also possible to add a log session ID prefix to all file names logged in IGS
namingmode. ThisisenabledwiththesetGlobalFileNamingOptionscommand.
In IGS naming mode, the files are put in daily directories, the directory name being of the
formyydddwithyythe2-digityearanddddthedayofyear. IfNamingTypeisFileNameor
Incremental,thefileisputintherootdirectory.
Note that the actual file name on the disk is case insensitive and only contains lower-case
characterseveniftheuserenteredupper-casecharactersintheFileNameargument.
If the naming convention is changed while logging is ongoing, the current file is closed and
theloggingcontinuesinanewfilewiththenameasspecified.
Example
Tohaveafixedfilename"mytest.sbf",use:
COM1> sfn, DSK1, FileName, mytest <CR>
$R: sfn, DSK1, FileName, mytest
225

3CommandLineReference
| FileNaming, | DSK1, FileName, | "mytest" |
| ----------- | --------------- | -------- |
COM1>
226

3CommandLineReference
sfno setGlobalFileNamingOptions BusyTag
gfno getGlobalFileNamingOptions
off
on
RxControl:Logging>InternalLoggingSettings>GlobalLoggingOptions
By default, files names follow the convention described with the logging commands
(setFileNaming,setRINEXLogging).
By setting the BusyTag argument to on, a ".A" suffix is added to all files that are currently
writtentoforeasyidentification. Thesuffixisremovedwhenthefileisclosed.
Example
COM1> sfno, on<CR>
$R: sfno, on
GlobalFileNamingOptions, on
COM1>
227

3CommandLineReference
| emd exeManageDisk | Disk | Action |     |
| ----------------- | ---- | ------ | --- |
gmd getManageDisk
|     | DSK1 | Unmount |     |
| --- | ---- | ------- | --- |
Mount
Format
RxControl:Logging>Disk(s)>DiskManagement
UsethiscommandtomanagethediskidentifiedbytheDiskargument.
SpecifytheactionFormattoformatthedisk(alldatawillbelost).
TheMountandUnmountactionsmountandunmountthediskrespectively.Unmountingan
internaldiskmakesitavailableasamass-storagedevicewhentheUSBcableisconnectedto
aPC,i.e.itmakesthediskappearasadriveonmostfilebrowsers.Whenthediskismounted,
it cannot be accessed as a mass-storage device. Internal logging is only possible when the
diskismounted.SeethesetUMSDOnConnectcommandtoautomaticallyunmountthedisk
uponconnectingtheUSBcable.
Priortoformattingorunmountingthedisk,makesuretostopalldiskactivities. Ifthespeci-
fiedactioncouldnotbeperformed,anerrormessageisreturned.
Example
Toformatthefirstdisk(DSK1),use:
|     | COM1> emd, | DSK1, Format | <CR>         |
| --- | ---------- | ------------ | ------------ |
|     |            | $R: emd,     | DSK1, Format |
|     |            | ManageDisk,  | DSK1, Format |
COM1>
228

3CommandLineReference
lrf lstRecordedFile Disk FileName(60)
DSK1
Usethiscommandtoretrievethecontentsofoneofthelogfilesonthediskidentifiedwith
theDiskargument.
Thereplytothiscommandconsistsinasuccessionofblocksstartingwiththe"$−−BLOCK"
header,andterminatingwiththepseudo-prompt"−−−−>"(seesection Section3.1.3,"Com-
mandReplies"fordetails). Thedecodingprogrammustremovetheseheadersandpseudo-
promptstorecovertheoriginalfilecontents.
Thedownloadspeedishighlyinfluencedbytheprocessorload. Tospeedupthedownload,
it is recommended to stop the signal tracking, which can be done by typing the following
commandbeforestartingthedownload: setSatelliteTracking, none.
The file download can be interrupted by sending ten uppercase "S" characters (simply by
holding the "shift-S" key pressed) to the connection through which the download is taking
place.
Examples
Tooutputthecontentsoftheinternallogfilenamedlog.sbfonthefirstdisk(DSK1),use:
COM1> lrf, DSK1, log.sbf <CR>
$R; lrf, DSK1, log.sbf
... Here comes the content of log.sbf ...
COM1>
Ifthefilelog.sbfdoesnotexist,anerrorisreturned:
COM1> lrf, DSK1, log.sbf <CR>
$R? lstRecordedFile: Argument ’FileName’ could not be handled!
COM1>
229

3CommandLineReference
| erf exeRemoveFile | Disk | FileName(200) |     |     |
| ----------------- | ---- | ------------- | --- | --- |
grf getRemoveFile
|     | DSK1 | none |     |     |
| --- | ---- | ---- | --- | --- |
all
RxControl:Logging>RemoveInternalFile
Use this command to remove one file or an entire directory from the disk identified by the
Diskargument.
If is the name of a file, only that single file is removed from the disk. Files in a
FileName
directorycanbespecifiedusingdirname/filename.
IfFileNameisthenameofadirectory,theentiredirectoryisdeleted,exceptthefilecurrently
writtento,ifany.
IfthereservedstringallisusedfortheFileNameargument,allfilesareremovedfromthe
selecteddisk,exceptthefilecurrentlywrittento,ifany.
If there is no file nor directory named on the disk or if the file is currently written
FileName
to,anerrormessageisreturned.
Examples
Toremovethefile"ATRX2980.03_"fromdirectory"03298",use:
|     | COM1> erf,  | DSK1, 03298/ATRX2980.03_ |                      | <CR> |
| --- | ----------- | ------------------------ | -------------------- | ---- |
|     | $R: erf,    | DSK1, 03298/ATRX2980.03_ |                      |      |
|     | RemoveFile, | DSK1,                    | "03298/ATRX2980.03_" |      |
COM1>
ToremoveallfilesfromDSK1,use:
|     | COM1> erf,  | DSK1, all | <CR> |     |
| --- | ----------- | --------- | ---- | --- |
|     | $R: erf,    | DSK1, all |      |     |
|     | RemoveFile, | DSK1,     | all  |     |
COM1>
230

3CommandLineReference
srxl setRINEXLogging Cd FileDuration ObsInterval SignalTypes ExtraObsTypes RINEXVersion MixedNav
grxl getRINEXLogging Cd
+DSK1 none sec1 none none v211 off
all hour1 sec2 +GPSL1CA +Dx v304ShortName on
hour6 sec5 +GPSL1PY +Sx
hour24 sec10 +GPSL2PY +Channel
minute15 sec15 +GPSL2C all
sec30 +GPSL5
sec60 +GLOL1CA
+GLOL2P
+GLOL2CA
+GLOL3
+GALL1BC
+GALE6BC
+GALE5a
+GALE5b
+GALE5
+GEOL1
+GEOL5
+BDSB1I
+BDSB2I
+BDSB3I
+BDSB1C
+BDSB2a
+BDSB2b
+QZSL1CA
+QZSL2C
+QZSL5
+QZSL1CB
+NAVICL5
all
RxControl:Logging>InternalRINEXLogging>RINEXLoggingOptions
UsethiscommandtoconfigureRINEXfileloggingonthediskidentifiedwiththeCdargument.
The argument FileDuration specifies whether a new RINEX file should be started every 15
minutes,everyhour,6hoursoreveryday. WhenFileDurationissettonone,RINEXloggingis
disabledandallfollowingargumentsareignored.
ObsIntervalspecifiestheintervaloftheobservationrecords.
SignalTypessetsthelistofsignalstoencodeintheRINEXobservationfiles. Themoresignals
areselected,thebiggertheRINEXfiles.
Bydefault,theRINEXfilescontainthecodeandcarrierphaseobservables.TheExtraObsTypes
argument allows to also include the Doppler (obs code Dx), the C/N (obs code Sx), or the
0
channelnumber(obscodeX).
TheargumentRinexVersionselectswhichRINEXversiontouse. v304ShortNamegenerates
av3.04file,butstillusingtheDOSfilenamingconventionofv2.xx.
TheargumentMixedNav specifieswhetherthenavigationdataisstoredinseparatefilesfor
eachconstellation(MixedNav settooff), orinasinglemixedfile(MixedNav settoon). This
argumentisignoredifRINEXVersionisv211. NotethatQZSSandBeiDounavigationdataare
onlyavailableinthemixednavigationfile.
IntheRINEXfilenames,the4-characterstationidentifieristhefirstfourlettersofthestation
codeassetbythesetMarkerParameterscommand. Ifthestationcodeisempty,thefirst
fourlettersofthemarkernameareusedinstead.
231

3CommandLineReference
If desired, it is also possible to add a log session ID prefix to all RINEX file names. This is
enabledwiththesetGlobalFileNamingOptionscommand.
RINEXfilesareputindailydirectories,thedirectorynamebeingoftheformyydddwithyy
the2-digityearanddddthedayofyear.
If a RINEX file is currently being logged when issuing this command, the new settings will
only be applied when the next RINEX file will be started. This occurs at a rate specified by
FileDuration. To force the new settings to be immediately applied, RINEX logging must be
temporarily stopped (FileDuration set to none) and then re-enabled. Changing the RINEX
settings(e.g. changingthelistofsignalstobestoredinRINEX)resultsinthepastdatatobe
overwrittenintheRINEXfile.
Example
TocreatedailyRINEXfileswiththeobservationfilecontainingonlyGPSL1CAdataata30-s
interval,use:
COM1> srxl, DSK1, hour24, sec30, GPSL1CA <CR>
$R: srxl, DSK1, hour24, sec30, GPSL1CA
RINEXLogging, DSK1, hour24, sec30, GPSL1CA, none, v304, on
COM1>
232

3CommandLineReference
suoc setUMSDOnConnect Mode
guoc getUMSDOnConnect
off
on
RxControl:Logging>Disk(s)>DiskAccessoverUSB
UsethiscommandtoenableordisableautomaticactivationoftheUSBmass-storagedevice
(UMSD)uponconnectingtheUSBporttoacomputer.
When the receiver is attached to your computer through an USB cable, the internal disk
(DSK1)canbeaccessedusingastandardfilebrowser,whereitappearsasaremovabledrive
orUSBmass-storagedevice. Thisrequiresthedisktobeunmountedbythereceiversothat
itcanbeaccessedbyyourcomputer’soperatingsystem. Unmountingthediskcanbedone
manuallywiththeexeManageDiskcommand,orcanbedoneautomaticallybythereceiver
eachtimetheUSBcableisattachedtoyourcomputer.
When the Mode argument is on, each time the USB cable is connected, the receiver stops
loggingdataandunmountstheinternaldisk. Thediskbecomesvisibleinyourfilebrowser.
WhentheUSBcableisdisconnected,theinternaldiskisautomaticallyremountedandlogging
resumes.
WhenModeisoff,activationoftheUSBmass-storagedeviceisnotdoneautomaticallyand
requiresmanuallyunmountingtheinternaldiskwiththeexeManageDiskcommand.
Example
COM1> suoc, off<CR>
$R: suoc, off
UMSDOnConnect, off
COM1>
233

3CommandLineReference
3.2.21 FTP Push of Log Files
sfpr setFTPPushRINEX Server(32) Path(64) User(12) Password(24)
gfpr getFTPPushRINEX
anonymous
RxControl:Logging>InternalRINEXLogging>RINEXFTPPushOptions
Use this command to automatically send the onboard RINEX files to a remote FTP server
(FTP Push). The arguments specify the FTP server hostname or IP address, the path to the
remote directory where to put the RINEX files, and the login and password to use. Note
that the receiver encrypts the password so that it cannot be read back with the command
getFTPPushRINEX.
TheRINEXfilesareFTPedwhentheyarecomplete,asprescribedbytheFileDurationsettings
inthesetRINEXLoggingcommand.ThecurrentfilesarealsoFTPedwhentheuserdisables
RINEXlogging.
The files are put in the remote directory specified in the Path argument. Special character
sequences can be used to encode the file date in the path: %y is replaced with the 2-digit
year,%Ywiththe4-digityear,%mwiththemonth,%dwiththedayofthemonth,and%jwith
thedayoftheyear(startingwith001).Toputaliteral"%"inthepath,use%%.Afterexpansion,
Pathmustnotbelongerthan80characters.
IfthedirectoryspecifiedinthePathargumentdoesnotexistontheremoteserver,itiscre-
ated.
If the transfer or the directory creation fails, an error is flagged (enter the command
lstInternalFile, Errortoseetheerrorsandcleartheerrorflag).
Example
COM1> sfpr, ftp.mydomain.com, mydata/%Y%m%d, myname, mypwd <CR>
$R: sfpr, ftp.mydomain.com, mydata/%Y%m%d, myname, mypwd
FTPPushRINEX, "ftp.mydomain.com", "mydata/%Y%m%d",
"myname", "7UU5CL7W1C75DWXX2TEXD3W"
COM1>
234

3CommandLineReference
sfps setFTPPushSBF Server(32) Path(64) User(12) Password(24)
gfps getFTPPushSBF
anonymous
RxControl:Logging>InternalLoggingSettings>SBFLoggingandUpload
UsethiscommandtoautomaticallysendtheonboardSBFfilestoaremoteFTPserver(FTP
push). TheargumentsspecifytheFTPserverhostnameorIPaddress,thepathtotheremote
directorywheretoputtheSBFfiles,andtheloginandpasswordtouse.Notethatthereceiver
encryptsthepasswordsothatitcannotbereadbackwiththecommandgetFTPPushSBF.
FTP push is only available in IGS file naming mode (see the setFileNaming command).
EachtimeanSBFfileisready,itisFTPedtothespecifiedserver. Forexample,inIGS1Hfile
naming mode, files are FTPed every hour. The current log file is also FTPed when the user
disablesinternallogging.
The files are put in the remote directory specified in the Path argument. Special character
sequences can be used to encode the file date in the path: %y is replaced with the 2-digit
year,%Ywiththe4-digityear,%mwiththemonth,%dwiththedayofthemonth,and%jwith
thedayoftheyear(startingwith001).Toputaliteral"%"inthepath,use%%.Afterexpansion,
Pathmustnotbelongerthan80characters.
IfthedirectoryspecifiedinthePathargumentdoesnotexistontheremoteserver,itiscre-
ated.
If the transfer or the directory creation fails, an error is flagged (enter the command
lstInternalFile, Errortoseetheerrorsandcleartheerrorflag).
Example
COM1> sfps, ftp.mydomain.com, mydata/%Y%m%d, myname, mypwd <CR>
$R: sfps, ftp.mydomain.com, mydata/%Y%m%d, myname, mypwd
FTPPushSBF, "ftp.mydomain.com", "mydata/%Y%m%d",
"myname", "7UU5CL7W1C75DWXX2TEXD3W"
COM1>
235

3CommandLineReference
efpt exeFTPPushTest Server(40) Path(64) User(20) Password(40)
gfpt getFTPPushTest
anonymous
RxControl:Logging>TestFTPPushtoServer
UsethiscommandtotestwriteaccesstoaFTPserver.
The arguments specify the FTP server hostname or IP address, the path to the remote di-
rectorywherewriteaccesswillbetested,andtheloginandpasswordtouse. ThePathmay
containvariablefieldsasexplainedinthesetSBFFTPcommand.
Upon receiving this command, the receiver tries to connect to the specified FTP server and
towriteashortfileinthedirectoryspecifiedwiththePathargument. Thefileisthendeleted
fromtheFTPserver.
The process can take several minutes depending on the network latency. At the end,
a report message is posted in the activity log. This message can be retrieved with the
lstInternalFile, RxMessages,andisalsoavailableintheRxMessageSBFblock.
Example
COM1> efpt, myftp.com, mydata/%Y%m%d, myname, mypwd<CR>
$R: efpt, myftp.com, mydata/%Y%m%d, myname, mypwd
FTPPushTest, myftp.com, mydata/%Y%m%d, myname, mypwd
COM1>
236

3CommandLineReference
3.2.22 MSS/L-Band Configuration
llbb lstLBandBeams
Usethiscommandtoretrievethelistofuser-definedandauto-definedL-Bandbeams.
Thelistcontainsuser-definedbeams(User1, User2,...) definedwiththesetLBandBeams
commandandservice-specificbeamswhichareautomaticallyupdatedbytheL-Bandservice
provider. Onlytheenableduser-definedbeamsareshown.
Foreachbeam, thelistcontainsthebeamcarrierfrequencyinHz, thebaudrate, thebeam
nameandtheregioncode.Forservice-specificbeams,thesatellitelongitudeindegrees(from
-180to180,positiveeastofGreenwich)andthegrantstatusarealsoprovided.Thelastentry
showstheSVIDtowhichthebeamismapped.
This command is very similar to the command getLBandBeams, the only difference being
thatthelatteronlyreportsthelistofuser-definedbeams.
Example
COM1> llbb <CR>
$R; llbb
---->
$-- BLOCK 1 / 1
LBandBeams, User1, 1535165000, baud1200, "User", "E", Enabled, L13
...
COM1>
237

3CommandLineReference
slbb setLBandBeams Beam Frequency Rate Name(8) Region(8) Usage
| glbb getLBandBeams Beam |            |         |         |         |          |
| ----------------------- | ---------- | ------- | ------- | ------- | -------- |
| +User1                  | 1525000000 | baud600 | Unknown | Unknown | Disabled |
...1559000000
| +User2 |     | baud1200 |     |     | Enabled |
| ------ | --- | -------- | --- | --- | ------- |
Hz
| all |     | baud2400 |     |     |     |
| --- | --- | -------- | --- | --- | --- |
baud4800
RxControl:L-band>GenericL-BandSettings>SatelliteBeamConfiguration
Thiscommandcanbeusedtodefine/inquiretheparametersofuser-definedL-Bandbeams.
Abeamischaracterizedbyitsfrequencyandbaudrate(theFrequency andRatearguments).
Optionally,abeamnameandregionIDcanalsobeassociatedtoeachbeam,forinformation
only.Abeamcanbeenabledordisabled,assetbytheUsageargument.Onlyenabledbeams
canbelockedto.
Example
COM1> slbb, User1, 1537460000, baud1200, 25East, E, Enabled <CR>
| $R: slbb, | User1, 1537460000, |     | baud1200, | 25East, | E, Enabled |
| --------- | ------------------ | --- | --------- | ------- | ---------- |
LBandBeams, User1, 1537460000, baud1200, "25East", "E", Enabled
COM1>
238

3CommandLineReference
| slcs setLBandCustomServiceID | ServiceID(4) ScramblingVector(N4)DAUsage |     |     |
| ---------------------------- | ---------------------------------------- | --- | --- |
glcs getLBandCustomServiceID
|     | 0000 0000 | off |     |
| --- | --------- | --- | --- |
on
RxControl:L-band>GenericL-BandSettings>SatelliteBeamConfiguration
This command can be used to define the Service ID, scrambling vector and Null-Data-
Algorithm (NDA) usage of the L-Band service provider. The ServiceID and ScramblingVector
are4-digithexadecimalnumbers.
Thiscommandshouldonlybeusedfortestandmaintenancepurposes.
Example
| COM1>                 | slcs, A5A5, | 0101, on<CR> |     |
| --------------------- | ----------- | ------------ | --- |
| $R: slcs,             | A5A5, 0101, | on           |     |
| LBandCustomServiceID, |             | A5A5, 0101,  | on  |
COM1>
239

3CommandLineReference
slnd setLBandNTRIPDelivery Cd
glnd getLBandNTRIPDelivery
none
NTR1
NTR2
NTR3
NTR4
RxControl:L-band>GenericL-BandSettings>NTRIPDelivery
UsethiscommandtoenablereceptionofL-BandcorrectionsovertheNTRIPconnectioniden-
tifiedwiththeCdargument.
The selected NTRIP connection (NTRi) must be configured in client mode with the
setNtripSettingscommand.
Example
COM1> slnd, NTR1<CR>
$R: slnd, NTR1
LBandNTRIPDelivery, NTR1
COM1>
240

3CommandLineReference
| slsm setLBandSelectMode |     | Mode Service | Beam1 | Beam2 |     |     |     |
| ----------------------- | --- | ------------ | ----- | ----- | --- | --- | --- |
glsm getLBandSelectMode
|     |     | auto Inmarsat | User1    | User1    |     |     |     |
| --- | --- | ------------- | -------- | -------- | --- | --- | --- |
|     |     | off LBAS2     | User2    | User2    |     |     |     |
|     |     | manual        | LBAS2|1  | LBAS2|1  |     |     |     |
|     |     |               | LBAS2|2  | LBAS2|2  |     |     |     |
|     |     |               | LBAS2|3  | LBAS2|3  |     |     |     |
|     |     |               | LBAS2|4  | LBAS2|4  |     |     |     |
|     |     |               | LBAS2|5  | LBAS2|5  |     |     |     |
|     |     |               | LBAS2|6  | LBAS2|6  |     |     |     |
|     |     |               | LBAS2|7  | LBAS2|7  |     |     |     |
|     |     |               | LBAS2|8  | LBAS2|8  |     |     |     |
|     |     |               | LBAS2|9  | LBAS2|9  |     |     |     |
|     |     |               | LBAS2|10 | LBAS2|10 |     |     |     |
|     |     |               | LBAS2|11 | LBAS2|11 |     |     |     |
|     |     |               | LBAS2|12 | LBAS2|12 |     |     |     |
|     |     |               | LBAS2|13 | LBAS2|13 |     |     |     |
|     |     |               | LBAS2|14 | LBAS2|14 |     |     |     |
|     |     |               | LBAS2|15 | LBAS2|15 |     |     |     |
|     |     |               | LBAS2|16 | LBAS2|16 |     |     |     |
|     |     |               | LBAS2|17 | LBAS2|17 |     |     |     |
|     |     |               | LBAS2|18 | LBAS2|18 |     |     |     |
|     |     |               | LBAS2|19 | LBAS2|19 |     |     |     |
|     |     |               | LBAS2|20 | LBAS2|20 |     |     |     |
|     |     |               | LBAS2|21 | LBAS2|21 |     |     |     |
|     |     |               | LBAS2|22 | LBAS2|22 |     |     |     |
|     |     |               | LBAS2|23 | LBAS2|23 |     |     |     |
|     |     |               | LBAS2|24 | LBAS2|24 |     |     |     |
|     |     |               | LBAS2|25 | LBAS2|25 |     |     |     |
|     |     |               | LBAS2|26 | LBAS2|26 |     |     |     |
|     |     |               | LBAS2|27 | LBAS2|27 |     |     |     |
|     |     |               | LBAS2|28 | LBAS2|28 |     |     |     |
|     |     |               | LBAS2|29 | LBAS2|29 |     |     |     |
|     |     |               | LBAS2|30 | LBAS2|30 |     |     |     |
|     |     |               | LBAS2|31 | LBAS2|31 |     |     |     |
|     |     |               | LBAS2|32 | LBAS2|32 |     |     |     |
RxControl:L-band>GenericL-BandSettings>SatelliteBeamConfiguration
This command can be used to define/inquire the main operation mode of the L-Band de-
modulator.
ThefollowingmodesareavailablethroughtheModeargument:
|     | Mode |     | Description |     |     |     |     |
| --- | ---- | --- | ----------- | --- | --- | --- | --- |
auto The demodulator will try to lock to a visible beam, preferring
|     |     |     | beamstowhichaccesshasbeengranted. |     |     | Thelistofbeamsand |     |
| --- | --- | --- | --------------------------------- | --- | --- | ----------------- | --- |
theirstatuscanberetrievedbythecommandlstLBandBeams.
|     | off |     | Thedemodulatorwillbedisabledandwillnotattempttolockto |     |     |     |     |
| --- | --- | --- | ----------------------------------------------------- | --- | --- | --- | --- |
anybeam.
Thedemodulatorwillattempttolocktothebeamsidentifiedin
manual
|     |     |     | the | arguments | and ignore | all other beams. | Make sure |
| --- | --- | --- | --- | --------- | ---------- | ---------------- | --------- |
Beami
|     |     |     | that | the beams identified | in the | Beami arguments | are enabled |
| --- | --- | --- | ---- | -------------------- | ------ | --------------- | ----------- |
(seecommandsetLBandBeams).
ThesecondargumentServicespecifieswhichservicethedemodulatorhastolockto.
Example
|     | COM1> | slsm, manual, | Inmarsat, | User1, User2<CR> |     |     |     |
| --- | ----- | ------------- | --------- | ---------------- | --- | --- | --- |
241

3CommandLineReference
| $R: slsm,        | manual, | Inmarsat, | User1,    | User2        |
| ---------------- | ------- | --------- | --------- | ------------ |
| LBandSelectMode, |         | manual,   | Inmarsat, | User1, User2 |
COM1>
242

4SBFReference
Chapter 4
SBF Reference
243

4SBFReference
4.1 SBF Outline
SBFisthebinaryoutputformatofSeptentrioreceivers. Inthisformat,thedataarearranged
inbinaryblocksreferredtoasSBFblocks.
Each SBF block consists of a sequence of numeric or alphanumeric fields of different types
andsizes. Thetotalblocksizeisalwaysamultipleof4bytes.
ThefieldsofanSBFblockmayhaveoneofthefollowingtypes:
TypeDescription
u1 Unsignedintegeron1byte(8bits)
u2 Unsignedintegeron2bytes(16bits)
u4 Unsignedintegeron4bytes(32bits)
u8 Unsignedintegeron8bytes(64bits)
i1 Signedintegeron1byte(8bits)
i2 Signedintegeron2bytes(16bits)
i4 Signedintegeron4bytes(32bits)
i8 Signedintegeron8bytes(64bits)
f4 IEEEfloaton4bytes(32bits)
f8 IEEEfloaton8bytes(64bits)
c1[X]StringofXASCIIcharacters,rightpaddedwithbytessetto0ifneeded.
Eachmulti-bytebinarytypeistransmittedaslittle-endian,meaningthattheleastsignificant
byte is the first one to be transmitted by the receiver. Signed integers are coded as two’s
complement.
EverySBFblockbeginswithan8-byteblockheader,whichisfollowedbytheblockbody.
4.1.1 SBF Block Header Format
EverySBFblockstartswithan8-byteheaderhavingthefollowingcontents:
ParameterType Description
Sync c1[2]TheSyncfieldisa2-bytearrayalwayssetto0x24,0x40.ThefirstbyteofeverySBFblockhashexadecimal
value24(decimal36,ASCII’$’). ThesecondbyteofeverySBFblockhashexadecimalvalue40(decimal64,
ASCII’@’).ThesetwobytesidentifythebeginningofanySBFblockandcanbeusedforsynchronization.
CRC u2 TheCRCfieldisthe16-bitCRCofallthebytesinanSBFblockfromandincludingtheIDfieldtothelastbyte
oftheblock.ThegeneratorpolynomialforthisCRCistheso-calledCRC-CCITTpolynomial:x16+x12+x5+x0.
TheCRCiscomputedintheforwarddirectionusingaseedof0,noreverseandnofinalXOR.
ID u2 TheIDfieldisa2-byteblockID,whichuniquelyidentifiestheblocktypeanditscontents.Itisabitfieldwith
thefollowingdefinition:
bits0-12: blocknumber;
bits13-15:blockrevisionnumber,startingfrom0attheinitialblockdefinition,andincrementingeachtime
backwards-compatiblechangesareperformedtotheblock(seesection4.1.6).
Length u2 TheLengthfieldisa2-byteunsignedintegercontainingthesizeoftheSBFblock. Itisthetotalnumberof
bytesintheSBFblockincludingtheheader.Itisalwaysamultipleof4.
4.1.2 SBF Block Names and Numbers
The structure and contents of an SBF block are unambiguously identified by the block ID.
For easier readability, a block name is also defined for each block. When invoking the
setSBFOutputcommandtoenableagivenblock,theblocknameshouldbespecified.
244

4SBFReference
ThelistofSBFblocksavailableonyourreceivercanbefoundinAppendixB.
4.1.3 SBF Block Time Stamp (TOW and WNc)
EachSBFheaderisdirectlyfollowedbyatimestamp, whichconsistsoftwofields: TOWand
WNc:
ParameterTypeUnits&ScaleDo-Not-Use Description
Factor Value
TOW u4 0.001s 4294967295Time-Of-Week: Time-tag,expressedinwholemillisecondsfromthebeginning
ofthecurrentGPSweek.
WNc u2 1week 65535 TheGPSweeknumberassociatedwiththeTOW.WNcisacontinuousweekcount
(hencethe"c").ItisnotaffectedbyGPSweekrollovers,whichoccurevery1024
weeks.
BydefinitionoftheGalileosystemtime,WNcisalsotheGalileoweeknumber
plus1024.
IntheSBFtimestamps,thedefinitionoftheweekalwaysfollowstheGPSconventionevenif
theblockcontainsdataforanotherconstellation.ThismeansthatWNc0,TOW0corresponds
toJan06,1980at00:00:00UTC.
Ifthetime-of-weekortheweeknumberisunknown,whichistypicallythecaseforafewsec-
ondsafterstart-up,thecorrespondingfieldissettoitsDo-Not-Usevalue(seesection4.1.7).It
doesnotmeanthattheSBFblockisunusable,butsimplythatthereceivercouldnottime-tag
it. ItistypicalthattheTOWfieldbecomesvalidbeforetheWNcfield.
Theinterpretationtogivetothetimestampisblock-dependent. Threetypesoftimestamps
arepossible:
• Receiver time stamp: this type of time stamp is used for the SBF blocks containing
synchronous data, i.e. data generated at a given epoch in the receiver time scale.
Examples of such blocks are the measurement and PVT blocks ( MeasEpoch and
PVTCartesian).Thetimestampisalwaysamultipleoftheoutputintervalasspecified
bythesetSBFOutputcommand(seealsosection4.1.8). Assoonasthereceivertime
isalignedwiththeGNSStime,thereceivertimestampisguaranteedtoneverdecrease
insuccessiveSBFblocks.
• SIStimestamp: itisusedforasynchronousblockscontainingnavigationmessagedata
from the signal-in-space. The time stamp corresponds to the time of transmission of
theendofthelastnavigationbitusedtobuildtheSBFblock. ItalwaysfollowstheGPS
convention,asexplainedabove.
• Externaltimestamp:thistypeoftimestampisusedforSBFblockstriggeredbyexternal
asynchronousevents,suchasthe ExtEventblock.
For the blocks with a SIS or an external time stamp, there is no strict relation between the
timestampoftheSBFblocksandtheirorderoftransmission. Forexample,theSBFstream
maycontaina GPSNavblockwithephemerisparametersreceivedonehourinthepast(i.e.
thetimestampisonehourinthepast)followedbyanotherblockwithacurrentreceivertime
stamp.
4.1.4 Sub-blocks
Some blocks contain sub-blocks. For example, the SatVisibility block contains N
SatInfosub-blocks,eachsub-blockcontainingdataforoneparticularsatellite. Unlessthe
245

4SBFReference
sizeofthesub-blocksismentionedexplicitlyintheblockdescription,SBFblocksthatcontain
sub-blocksalsocontainaSBLengthfield,whichindicatesthesizeofthesub-blocksinbytes.
4.1.5 Padding Bytes
PaddingbytesareforeseenattheendofmostSBFblocksandsub-blocks,sothattheirtotal
sizeisequaltoLengthorSBLengthrespectively. Thepaddingbytesarejustplaceholders
andshouldnotbelookedatbythedecodingsoftware. Theirvalueisnotdefined.
4.1.6 SBF Revision Number
EachSBFblockhasanassociatedrevisionnumber.Therevisionnumberisincrementedeach
timeabackwards-compatiblechangeisimplemented.
Asdescribedinsection4.1.1,theblocknumberistobefoundinbits0to12oftheIDfield,
andtherevisionisinbits13to15ofthatfield.
Abackwards-compatiblechangeconsistsofaddingoneormorefieldsinthepaddingbytes,
orinthefieldsmarkedas"reserved"intheblockdescription. Suchchangeshouldbeunno-
ticedbyproperlywrittendecodingsoftwarethatignorethecontentsofpaddingandreserved
fields (see also section 4.1.12). Each time such change happens, the revision number is in-
cremented. The revision at which a given field has been introduced is documented in the
blockdescriptioninchapter4.2,unlessthatrevisionis0(seethe ReceiverSetupblockas
an example). It is guaranteed that if a given field exists in revision N, it will also exist in all
revisionsafterN:nofieldsarewithdrawnfromSBF.
4.1.7 Do-Not-Use Value
ItmighthappenthatoneormorepiecesofdatainanSBFblockarenotknownatblockcre-
ationtime.Forexample,whenthereareinsufficientsatellitemeasurementstocomputeapo-
sitionsolution,thepositioncomponentsfoundintheX,YandZfieldsofthe PVTCartesian
block will not be available. To indicate that a given data item is not available or is currently
not provided by the receiver, the corresponding field is set to a ’Do-Not-Use’ value that is
neverreachedinnormaloperation.
When applicable, the Do-Not-Use value is mentioned in the block description. The Do-Not-
Usevaluereferstotherawcontentsofthefield,withoutapplyingthescalefactor. Afieldset
toitsDo-Not-Usevalueshouldalwaysbediscardedbythedecodingsoftware.
4.1.8 Output Rate
Ingeneral,thedefaultoutputrateforeachSBFblockistherenewalrateoftheinformation.
For instance, the GPSNav block is output each time a new ephemeris data set is received
fromagivenGPSsatellite.ThedefaultoutputratesofGNSSmeasurementblocks,PVTblocks
and integrated INS/GNSS blocks depend on your permission set. These three rates can be
checkedbythecommandgetReceiverCapabilities.
246

4SBFReference
The default output rate is specified for each block in chapter 4.2. To instruct the receiver
to output a given block at its default rate, the "OnChange" rate has to be specified in the
setSBFOutputcommand.
Someblockscanonlybeoutputattheirdefaultrate(e.g. the GPSNavblock). Otherscanbe
decimatedtoauser-selectablerate. Asubsetofblockscanalsobeoutput"once"usingthe
exeSBFOncecommand.Thiscanbehandytogetaone-shotoverviewofaparticularreceiver
state. Whether a given block supports a user-selectable rate (“Flex Rate”) and whether it
belongstothe"outputonce"setisindicatedintheSBFblocklistinAppendixB.
Attempting to force another rate than the default one for those blocks that do not support
“FlexRate”hasnoeffect: thoseblocksarealwaysoutputattheirdefaultrate.
| 4.1.9 | Satellite | ID and | GLONASS | Frequency | Num- |
| ----- | --------- | ------ | ------- | --------- | ---- |
ber
SatellitesareidentifiedbytheSVID(orPRN)andFreqNrfields,definedasinthetablebelow.
Thistableisonlyvalidforthecurrently-supportedconstellationsandsignaltypes(see4.1.10).
ToensurecompatibilitywithfutureSBFupgrades,decodingsoftwaremustignoreSBFblocks
and sub-blocks of which the satellite ID field or the signal number field is undefined in this
document.
| Field | TypeDo-Not-Use |     | Description |     | RINEXsatellitecode |
| ----- | -------------- | --- | ----------- | --- | ------------------ |
Value
| SVID or | PRN u1 0 | SatelliteID:Thefollowingrangesaredefined: |     |     |              |
| ------- | -------- | ----------------------------------------- | --- | --- | ------------ |
|         |          | 1-37: PRNnumberofaGPSsatellite            |     |     | Gnn(nn=SVID) |
38-61: SlotnumberofaGLONASSsatellitewithanoffsetof37(R01Rnn(nn=SVID-37)
toR24)
|     |     | 62: GLONASSsatelliteofwhichtheslotnumberisnotknown |     |     | NA  |
| --- | --- | -------------------------------------------------- | --- | --- | --- |
63-68: SlotnumberofaGLONASSsatellitewithanoffsetof38(R25Rnn(nn=SVID-38)
toR30)
|     |     | 71-106: PRNnumberofaGALILEOsatellitewithanoffsetof70 |     |     | Enn(nn=SVID-70) |
| --- | --- | ---------------------------------------------------- | --- | --- | --------------- |
107-119:L-Band(MSS)satellite.CorrespondingsatellitenamecanbeNA
foundintheLBandBeamsblock.
|     |     | 120-140:PRNnumberofanSBASsatellite(S120toS140)       |     |     | Snn(nn=SVID-100) |
| --- | --- | ---------------------------------------------------- | --- | --- | ---------------- |
|     |     | 141-180:PRNnumberofaBeiDousatellitewithanoffsetof140 |     |     | Cnn(nn=SVID-140) |
|     |     | 181-187:PRNnumberofaQZSSsatellitewithanoffsetof180   |     |     | Jnn(nn=SVID-180) |
191-197:PRNnumberofaNavIC/IRNSSsatellitewithanoffsetof190Inn(nn=SVID-190)
(I01toI07)
198-215:PRNnumberofanSBASsatellitewithanoffsetof57(S141Snn(nn=SVID-157)
toS158)
216-222:PRNnumberofaNavIC/IRNSSsatellitewithanoffsetof208Inn(nn=SVID-208)
(I08toI14)
223-245:PRNnumberofaBeiDousatellitewithanoffsetof182(C41Cnn(nn=SVID-182)
toC63)
| FreqNr | u1 0 | GLONASSfrequencynumber,withanoffsetof8. |     | Itranges |     |
| ------ | ---- | --------------------------------------- | --- | -------- | --- |
from1(correspondingtoanactualfrequencynumberof
-7)to21(correspondingtoanactualfrequencynumberof
13).
|     |     | For non-GLONASS | satellites, | is reserved and |     |
| --- | --- | --------------- | ----------- | --------------- | --- |
FreqNr
mustbeignoredbythedecodingsoftware.
247

4SBFReference
| 4.1.10 | Signal | Type |     |     |     |
| ------ | ------ | ---- | --- | --- | --- |
Somesub-blockscontainasignaltypefield,whichidentifiesthetypeofsignalandmodulation
thesub-blocksappliesto. Thesignalnumberingisdefinedasfollows:
| Signal | SignalType | Constellation | Carrierfrequency(MHz)    |             | RINEX   |
| ------ | ---------- | ------------- | ------------------------ | ----------- | ------- |
| number |            |               |                          |             | obscode |
| 0      | L1CA       | GPS           | 1575.42                  |             | 1C      |
| 1      | L1P        | GPS           | 1575.42                  |             | 1W      |
| 2      | L2P        | GPS           | 1227.60                  |             | 2W      |
| 3      | L2C        | GPS           | 1227.60                  |             | 2L      |
| 4      | L5         | GPS           | 1176.45                  |             | 5Q      |
| 5      | L1C        | GPS           | 1575.42                  |             | 1L      |
| 6      | L1CA       | QZSS          | 1575.42                  |             | 1C      |
| 7      | L2C        | QZSS          | 1227.60                  |             | 2L      |
| 8      | L1CA       | GLONASS       | 1602.00+(FreqNr-8)*9/16, | with FreqNr | as1C    |
definedinsection4.1.9.
| 9              | L1P                            | GLONASS     | 1602.00+(FreqNr-8)*9/16 |     | 1P        |
| -------------- | ------------------------------ | ----------- | ----------------------- | --- | --------- |
| 10             | L2P                            | GLONASS     | 1246.00+(FreqNr-8)*7/16 |     | 2P        |
| 11             | L2CA                           | GLONASS     | 1246.00+(FreqNr-8)*7/16 |     | 2C        |
| 12             | L3                             | GLONASS     | 1202.025                |     | 3Q        |
| 13             | B1C                            | BeiDou      | 1575.42                 |     | 1P        |
| 14             | B2a                            | BeiDou      | 1176.45                 |     | 5P        |
| 15             | L5                             | NavIC/IRNSS | 1176.45                 |     | 5A        |
| 16             | Reserved                       |             |                         |     |           |
| 17             | E1                             | Galileo     | 1575.42                 |     | 1C        |
| 18             | Reserved                       |             |                         |     |           |
| 19             | E6                             | Galileo     | 1278.75                 |     | 6Cor6B(∗) |
| 20             | E5a                            | Galileo     | 1176.45                 |     | 5Q        |
| 21             | E5b                            | Galileo     | 1207.14                 |     | 7Q        |
| 22             | E5AltBOC                       | Galileo     | 1191.795                |     | 8Q        |
| 23             | LBand                          | MSS         | L-bandbeamspecific      |     | NA        |
| 24             | L1CA                           | SBAS        | 1575.42                 |     | 1C        |
| 25             | L5                             | SBAS        | 1176.45                 |     | 5I        |
| 26             | L5                             | QZSS        | 1176.45                 |     | 5Q        |
| 27             | L6                             | QZSS        | 1278.75                 |     |           |
| 28             | B1I                            | BeiDou      | 1561.098                |     | 2I        |
| 29             | B2I                            | BeiDou      | 1207.14                 |     | 7I        |
| 30             | B3I                            | BeiDou      | 1268.52                 |     | 6I        |
| 31             | Reserved                       |             |                         |     |           |
| 32             | L1C                            | QZSS        | 1575.42                 |     | 1L        |
| 33             | L1S                            | QZSS        | 1575.42                 |     | 1Z        |
| 34             | B2b                            | BeiDou      | 1207.14                 |     | 7D        |
| 35-37          | Reserved                       |             |                         |     |           |
| 38(Tentative!) | L1CB                           | QZSS        | 1575.42                 |     | 1E        |
| 39             | L5S                            | QZSS        | 1176.45                 |     | 5P        |
| (∗) SeetheE6B  | UsedbitintheMeasEpochSBFblock. |             |                         |     |           |
| 4.1.11         | Channel                        | Numbering   |                         |     |           |
Someblockscontainareferencetothereceiverchannelnumber. Channelnumberingstarts
atone. Themaximumvalueforthechannelnumberdependsonthereceivertype.
248

4SBFReference
4.1.12 Decoding of SBF Blocks
InordertodecodeanSBFblock,onehastoidentifytheblockboundariesinthedatastream
coming from the receiver. This involves searching for the initial "$@" characters that mark
thebeginningofeachSBFblock. Sincethe"$@"sequencecanoccurinthemiddleofanSBF
block as well, additional checking is needed to make sure that a given "$@" is indeed the
beginningofablock. ThefollowingprocedureisrecommendedtodecodeSBFdatastream.
1. Waituntilthe"$@"charactersequenceappearsinthedatastreamfromthereceiver.
Whenitisfound,gotopoint2.
2. Read the next two bytes. It should be the block CRC. Store this value for future refer-
ence.
3. Readthenexttwobytesandstoretheminabuffer. ItshouldbetheblockID.
4. Readthenexttwobytesandappendthemtothebuffer. ItshouldbetheLengthfield
oftheSBFblock. Itshouldbeamultipleof4. Ifnot,gobacktopoint1.
5. Readthenext(Length-8)bytesandappendthemtothebuffer. ComputetheCRCof
thebuffer. ThecomputedCRCshouldbeequaltotheCRCstoredatpoint2. Ifnot,go
backtopoint1,elseavalidSBFblockhasbeendetectedandcanbeinterpretedbythe
readingsoftware.
6. Iftheblocknumber(bits0to12oftheIDfielddecodedatpoint3)isofinteresttoyour
application,decodetheSBFblock.
7. Gobacktopoint1andsearchforthenewoccurrenceofthe"$@"sequenceafterthe
endofthelastbyteoftheblockthatwasjustidentified.
To ensure compatibility with future upgrades of SBF, it is recommended that the decoding
softwareobservesthefollowingrules:
• Onlybits0to12oftheIDfieldmustbeusedtoidentifyablock. Bits13to15represent
therevisionnumber.
• ThelengthsofSBFblocksandsub-blocksshouldnotbeconsideredconstantandhard-
codedinthedecodingsoftware. Instead,thedecodingsoftwaremustusetheLength
andSBLengthfieldsencodedintheSBFblock.
• Paddingbytesshouldbeignored.
• Reservedfieldsandreservedbitsinbit-fieldsshouldbeignored.
• SBF blocks or sub-blocks of which the satellite ID field or the signal number field is
undefinedinthisdocumentshouldbeignored(seesection4.1.9).
249

4SBFReference
| 4.2   | SBF Block   | Definitions |     |
| ----- | ----------- | ----------- | --- |
| 4.2.1 | Measurement | Blocks      |     |
GNSSobservablesareavailableinthefollowingSBFblocks:
• thelegacyMeasEpochblock,possiblycomplementedbyMeasExtra.
• the Meas3Ranges block, possibly complemented by Meas3Doppler and
Meas3CN0HiRes.
TheMeasEpochblockcontainspseudorange,carrierphase,C/N0andDopplerobservables.
The Meas3Ranges block contains pseudoranges, carrier phases and C/N0, while Doppler
isavailableinthecompanionMeas3Dopplerblock. Theobservableresolutionisshownin
thetablebelow.
|              | MeasEpoch                 |     | Meas3Ranges                  |
| ------------ | ------------------------- | --- | ---------------------------- |
| Pseudorange  | 1mm                       |     | 1mm                          |
| Carrierphase | 0.001cycles               |     | 0.001cycles                  |
| C/N0         | 0.25dB-Hz                 |     | 1dB-Hz                       |
|              | 0.03125dB-HzwithMeasExtra |     | 0.0625dB-HzwithMeas3CN0HiRes |
| Doppler      | 0.0001Hz                  |     | NoDopplerinMeas3Ranges       |
1mm/swithMeas3Doppler
ThemainadvantageoftheMeas3blocksistheirreducedsizecomparedtotheMeasEpoch
blocks.Asanillustration,thefollowingtableshowsthediskspacerequiredtologthedifferent
measurement-relatedblocksoveronedayata1-sinterval. Inthisexample,measurements
fromallGPSL1/L2/L5,GLONASSL1/L2,GalileoE1/E6/E5a/E5bandBeiDouB1/B2/B3signals
havebeenlogged(constellationstatusasofbeginningof2017).
SBFBlock Diskspace(1day,1Hz)
MeasEpoch 104MB
MeasExtra 110MB
Meas3Ranges 28MB
Meas3Doppler 10MB
Meas3CN0HiRes 5MB
250

4SBFReference
MeasEpochNumber: 4027
"OnChange" interval:internal measurement rate (receiver-type depen-
dent)
ThisblockcontainsalltheGNSSmeasurements(observables)takenatthetimegivenbythe
TOWandWNcfields.
Foreachtrackedsignal,thefollowingmeasurementsetisavailable:
• thepseudorange
• thecarrierphase
• theDoppler
• theC/N0
• thelock-time.
To decrease the block size, all the measurements from a given satellite are referenced to
one master measurement set. For instance, the L2 pseudorange (C2) is not much different
from the L1 pseudorange (C1), such that the difference between C2 and C1 is encoded,
insteadoftheabsolutevalueofC2.
This is done by using a two-level sub-block structure. All the measurements from a
given satellite are stored in a MeasEpochChannelType1 sub-block. The first part of this
sub-block contains the master measurements, encoded as absolute values. The second
part contains slave measurements, for which only the delta values are encoded in smaller
MeasEpochChannelType2sub-blocks.
Every MeasEpochChannelType1 sub-block contains a field "N2", which gives the number
of nested MeasEpochChannelType2 sub-blocks. If there is only one signal tracked for a
givensatellite,therearenoslavemeasurementsandN2issetto0.
Decodingisdoneasfollows:
1. Decode the master measurements and the N2 value from the
MeasEpochChannelType1sub-block.
2. If N2isnot0,decodetheN2nestedMeasEpochChannelType2sub-blocks.
3. Gobackto1tilltheN1MeasEpochChannelType1sub-blockshavebeendecoded.
Note that measurements in this block are scrambled if the "Measurement Availability" per-
missionisnotgrantedonyourreceiver. Seealsobit7oftheCommonFlagsfield.
251

4SBFReference
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
c1
Sync2
| CRC | u2  |     | BlockHeader,see4.1.1 |     |     |     |
| --- | --- | --- | -------------------- | --- | --- | --- |
| ID  | u2  |     |                      |     |     |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- | --- |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |                                                        |     |     |     |
| --- | -------- | ----- | ------------------------------------------------------ | --- | --- | --- |
| N1  | u1       |       | NumberofMeasEpochChannelType1sub-blocksinthisMeasEpoch |     |     |     |
block.
SB1Length u1 1byte LengthofaMeasEpochChannelType1sub-block,excludingthenested
MeasEpochChannelType2sub-blocks
| SB2Length | u1 1byte |     | LengthofaMeasEpochChannelType2sub-block |     |     |     |
| --------- | -------- | --- | --------------------------------------- | --- | --- | --- |
CommonFlags u1 Bitfieldcontainingflagscommontoallmeasurements.
|     |     |     | Bit0:Multipathmitigation: | ifthisbitisset, | multipathmitigationisen- |     |
| --- | --- | --- | ------------------------- | --------------- | ------------------------ | --- |
abled.(seethesetMultipathMitigationcommand).
|     |     |     | Bit1:Smoothingofcode: | ifthisbitisset,atleastoneofthecodemea- |                           |     |
| --- | --- | --- | --------------------- | -------------------------------------- | ------------------------- | --- |
|     |     |     | surements             | are smoothed values                    | (see setSmoothingInterval |     |
command).
Bit2:Reserved
|     |     |     | Bit3:Clock steering: | this bit is | set if clock steering | is active (see |
| --- | --- | --- | -------------------- | ----------- | --------------------- | -------------- |
setClockSyncThresholdcommand).
Bit4:Notapplicable.
|     |     |     | Bit5:High dynamics:  | this bit is     | set when the receiver       | is in high-    |
| --- | --- | --- | -------------------- | --------------- | --------------------------- | -------------- |
|     |     |     | dynamics             | mode (either on | request of the              | user using the |
|     |     |     | setReceiverDynamics, |                 | highcommand,orbasedonthere- |                |
ceiver’sbuilt-inhigh-dynamicsdetectionalgorithms).
Bit6:E6Bused:thisbitissetiftheGalileoE6measurementsinthisblock
areobtainedusingtheE6BsignalinsteadofthedefaultE6Csignal.
ThishappenswhenE6Cencryptionisactiveonatleastoneofthe
Galileosatellites.
Bit7:Scrambling:bitsetwhenthemeasurementsarescrambled.Scram-
blingisappliedwhenthe"MeasurementAvailability"permissionis
notgranted(seethelif,Permissionscommand).
CumClkJumps u1 0.001s Cumulativemillisecondclockjumpssincestart-up,withanambiguityof
Rev1 k*256ms.Forexample,iftwoclockjumpsof-1mshaveoccurredsince
startup,thisfieldcontainsthevalue254.
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
Type1 ... ... AsuccessionofN1MeasEpochChannelType1sub-blocks,seedefinition
below
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- |
252

4SBFReference
| MeasEpochChannelType1 | sub-blockdefinition: |            |     |             |     |     |
| --------------------- | -------------------- | ---------- | --- | ----------- | --- | --- |
| Parameter             | Type Units           | Do-Not-Use |     | Description |     |     |
RxChannel u1 Receiver channel on which this satellite is currently tracked
(see4.1.11).
| Type | u1  |     | BitfieldindicatingthesignaltypeandantennaID: |          |                           |     |
| ---- | --- | --- | -------------------------------------------- | -------- | ------------------------- | --- |
|      |     |     | Bits0-4:SigIdxLo:                            | ifnot31, | thisisthesignalnumber(see |     |
4.1.10),otherwisethesignalnumbercanbefoundin
theObsInfofieldbelow.
Bits5-7:AntennaID:0formain,1forAux1and2forAux2
| SVID | u1  |     | SatelliteID,see4.1.9                      |     |     |     |
| ---- | --- | --- | ----------------------------------------- | --- | --- | --- |
| Misc | u1  |     | BitfieldcontainingtheMSBofthepseudorange. |     |     |     |
4294967.296m0(1) Bits0-3:CodeMSB: MSB of the pseudorange (this is an un-
signedvalue).
Bits4-7:Reserved
CodeLSB u4 0.001m 0(1) LSB of the pseudorange. The pseudorange expressed in
metersiscomputedasfollows:
PR [m]=(CodeMSB*4294967296+CodeLSB)*0.001
type1
whereCodeMSBispartoftheMiscfield.
|     | i4 0.0001Hz | −2147483648CarrierDoppler(positiveforapproachingsatellites). |     |     |     |     |
| --- | ----------- | ------------------------------------------------------------ | --- | --- | --- | --- |
Doppler
TocomputetheDopplerinHz,use:
D [Hz]=Doppler*0.0001
type1
CarrierLSB u2 0.001cycles 0(2) LSBofthecarrierphaserelativetothepseudorange
CarrierMSB i1 65.536cycles −128(2) MSBofthecarrierphaserelativetothepseudorange.Thefull
carrierphasecanbecomputedby:
|     |     |     | L[cycles]=PR | [m]/λ |     |     |
| --- | --- | --- | ------------ | ----- | --- | --- |
type1
+(CarrierMSB*65536+CarrierLSB)*0.001
|     |     |     | where λ   | is the carrier wavelength | corresponding | to the       |
| --- | --- | --- | --------- | ------------------------- | ------------- | ------------ |
|     |     |     | frequency | of the signal type        | in the        | field above: |
Type
|     |     |     | λ=299792458/f | m,withf | thecarrierfrequencyaslistedin |     |
| --- | --- | --- | ------------- | ------- | ----------------------------- | --- |
L L
section4.1.10.
CN0 u1 0.25dB-Hz 255 TheC/N0indB-Hziscomputedasfollows,dependingonthe
signaltypeintheTypefield:
C/N 0 [dB-Hz]=CN0*0.25ifthesignalnumberis1or2
C/N [dB-Hz]=CN0*0.25+10otherwise
0
|     |     |     | Users requiring | a higher | C/N0 resolution | can use the |
| --- | --- | --- | --------------- | -------- | --------------- | ----------- |
MeasExtraSBFblock.TheMiscfieldofthatblockallowsto
extendtheresolutionto0.03125dB-Hz.
LockTime u2 1s 65535 Durationofcontinuouscarrierphase. Thelock-timeisreset
|     |     |     | attheinitiallockofthephase-locked-loop, |     |     | andwhenevera |
| --- | --- | --- | --------------------------------------- | --- | --- | ------------ |
lossoflockconditionoccurs.
Ifthelock-timeislongerthan65534s,itisclippedto65534s.
|     |     |     | If the carrier | phase measurement | is not | available, this |
| --- | --- | --- | -------------- | ----------------- | ------ | --------------- |
fieldissettoitsDo-Not-Usevalue.
253

4SBFReference
| ObsInfo | u1  |     | Bitfield: |                                                  |     |     |     |     |
| ------- | --- | --- | --------- | ------------------------------------------------ | --- | --- | --- | --- |
|         |     |     | Bit0:     | ifset,thepseudorangemeasurementissmoothed        |     |     |     |     |
|         |     |     | Bit1:     | Reserved                                         |     |     |     |     |
|         |     |     | Bit2:     | thisbitissetwhenthecarrierphase(L)hasahalf-cycle |     |     |     |     |
ambiguity
Bits3-7:Theinterpretationofthesebitsdependsonthevalue
ofSigIdxLofromtheTypefield.
|     |     |     |     | If SigIdxLo                              | equals | 31, | these bits | contain the |
| --- | --- | --- | --- | ---------------------------------------- | ------ | --- | ---------- | ----------- |
|     |     |     |     | signalnumberwithanoffsetof32(see4.1.10). |        |     |            | For         |
example,avalueof1correspondstosignalnumber
33(QZSSL1S).
|     |     |     |     | If SigIdxLo | is 8, | 9, 10 or | 11, these | bits contain |
| --- | --- | --- | --- | ----------- | ----- | -------- | --------- | ------------ |
theGLONASSfrequencynumberwithanoffsetof8.
Forexample,avalueof1correspondstofrequency
number-7.
Otherwise,thesebitsarereserved.
| N2  | u1  |     | NumberofMeasEpochChannelType2sub-blockscontained |     |     |     |     |     |
| --- | --- | --- | ------------------------------------------------ | --- | --- | --- | --- | --- |
inthisMeasEpochChannelType1sub-block.
|     | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |     |
| --- | ------ | --- | --------------------- | --- | --- | --- | --- | --- |
Padding
|     | ... ... |     | AsuccessionofN2MeasEpochChannelType2sub-blocks,see |     |     |     |     |     |
| --- | ------- | --- | -------------------------------------------------- | --- | --- | --- | --- | --- |
Type2
definitionbelow
| MeasEpochChannelType2 |            | sub-blockdefinition: |                                              |     |             |     |     |     |
| --------------------- | ---------- | -------------------- | -------------------------------------------- | --- | ----------- | --- | --- | --- |
| Parameter             | Type Units | Do-Not-Use           |                                              |     | Description |     |     |     |
|                       | u1         |                      | BitfieldindicatingthesignaltypeandantennaID: |     |             |     |     |     |
Type
Bits0-4:SigIdxLo:ifnot31,thisisthesignalnumber(see4.1.10),
otherwisethesignalnumbercanbefoundintheObsInfo
fieldbelow.
Bits5-7:AntennaID:0formain,1forAux1and2forAux2
LockTime u1 1s 255 SeecorrespondingfieldintheMeasEpochChannelType1sub-
|     |     |     | block above, | except | that the value | is clipped | to  | 254 instead of |
| --- | --- | --- | ------------ | ------ | -------------- | ---------- | --- | -------------- |
65534.
CN0 u1 0.25dB-Hz 255 SeecorrespondingfieldintheMeasEpochChannelType1sub-
blockabove.
|     | u1  |     | BitfieldcontainingtheMSBofthecodeandoftheDoppleroffsets |     |     |     |     |     |
| --- | --- | --- | ------------------------------------------------------- | --- | --- | --- | --- | --- |
OffsetsMSB
withrespecttotheMeasEpochChannelType1sub-block.
|     | 65.536m  | −4(3)  | Bits0-2:CodeOffsetMSB:MSBofthecodeoffset.       |     |                  |     |     |                |
| --- | -------- | ------ | ----------------------------------------------- | --- | ---------------- | --- | --- | -------------- |
|     | 6.5536Hz | −16(4) | Bits3-7:DopplerOffsetMSB:MSBoftheDoppleroffset. |     |                  |     |     |                |
|     |          |        |                                                 |     | and              |     | are | coded as two’s |
|     |          |        | CodeOffsetMSB                                   |     | DopplerOffsetMSB |     |     |                |
complement.
RefertotheCodeOffsetLSBandDopplerOffsetLSBfieldsto
seehowtousethisfield.
65.536cycles−128(5)
| CarrierMSB | i1  |     | MSBofthecarrierphaserelativetothepseudorange. |     |     |     |     |     |
| ---------- | --- | --- | --------------------------------------------- | --- | --- | --- | --- | --- |
| ObsInfo    | u1  |     | Bitfield:                                     |     |     |     |     |     |
Bit0: ifset,thepseudorangemeasurementissmoothed
Bit1: Reserved
Bit2: thisbitissetwhenthecarrierphase(L)hasahalf-cycle
ambiguity
Bits3-7:IfSigIdxLofromtheTypefieldofthissub-blockequals
31,thesebitscontainthesignalnumberwithanoffsetof
|     |     |     |     | 32(see4.1.10),e.g. | 1correspondstosignalnumber33 |     |     |     |
| --- | --- | --- | --- | ------------------ | ---------------------------- | --- | --- | --- |
(QZSSL1S).Otherwisetheyarereservedandmustbeig-
noredbythedecodingsoftware.
(1) ThepseudorangeisinvalidifbothCodeMSBis0andCodeLSBis0.
(2) ThecarrierphaseisinvalidifbothCarrierMSBis-128andCarrierLSBis0.
254

4SBFReference
CodeOffsetLSB u2 0.001m 0(3) LSB of the code offset with respect to pseudorange in the
MeasEpochChannelType1sub-block.Tocomputethepseudor-
ange,use:
|     |     | PR type2 [m]=PR | type1 [m] |     |     |
| --- | --- | --------------- | --------- | --- | --- |
+(CodeOffsetMSB*65536+CodeOffsetLSB)*0.001
CarrierLSB u2 0.001cycles 0(5) LSB of the carrier phase relative to the pseudorange. The full
carrierphasecanbecomputedby:
|     |     | L[cycles]=PR | [m]/λ |     |     |
| --- | --- | ------------ | ----- | --- | --- |
type2
+(CarrierMSB*65536+CarrierLSB)*0.001
|     |     | where λ is | the carrier wavelength | corresponding | to the sig- |
| --- | --- | ---------- | ---------------------- | ------------- | ----------- |
naltypeintheTypefield.
0(4)
DopplerOffsetLSB u2 0.0001Hz LSB of the Doppler offset relative to the Doppler in the
MeasEpochChannelType1sub-block.TocomputetheDoppler,
use:
|     |     | D [Hz]=D | [Hz]*α |     |     |
| --- | --- | -------- | ------ | --- | --- |
|     |     | type2    | type1  |     |     |
+(DopplerOffsetMSB*65536+DopplerOffsetLSB)
*1e-4,
|     |     | where α is        | the ratio of the   | carrier frequency      | corresponding      |
| --- | --- | ----------------- | ------------------ | ---------------------- | ------------------ |
|     |     | to the observable | type in this       | MeasEpochChannelType2  | sub-               |
|     |     | block, and        | that of the master | observable             | type in the parent |
|     |     |                   |                    | sub-block (see section | 4.1.10 for a       |
MeasEpochChannelType1
listofallcarrierfrequencies).
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
(3) ThepseudorangeisinvalidifbothCodeOffsetMSBis-4andCodeOffsetLSBis0.
(4) TheDopplerisinvalidifbothDopplerOffsetMSBis-16andDopplerOffsetLSBis0.
(5) ThecarrierphaseisinvalidifbothCarrierMSBis-128andCarrierLSBis0.
255

4SBFReference
| MeasExtraNumber: |     | 4000 |     |     |
| ---------------- | --- | ---- | --- | --- |
"OnChange" interval:internal measurement rate (receiver-type depen-
dent)
This block contains extra information associated with the measurements contained in the
MeasEpochblock,suchastheinternalcorrectionsparametersappliedduringthemeasure-
mentpre-processing,andthenoisevariances.
| Parameter | Type Units | Do-Not-Use           | Description |     |
| --------- | ---------- | -------------------- | ----------- | --- |
| Sync1     | c1         |                      |             |     |
| Sync2     | c1         |                      |             |     |
| CRC       | u2         | BlockHeader,see4.1.1 |             |     |
| ID        | u2         |                      |             |     |
| Length    | u2 1byte   |                      |             |     |
u4 0.001s
| TOW |     | 4294967295 |     |     |
| --- | --- | ---------- | --- | --- |
Receivertimestamp,see4.1.3
| WNc      | u2 1week | 65535                                   |     |     |
| -------- | -------- | --------------------------------------- | --- | --- |
| N        | u1       | Numberofsub-blocksinthisMeasExtrablock. |     |     |
| SBLength | u1 1byte | Lengthofasub-block                      |     |     |
f4 1Hz2/cycle2 Factor to be used to compute the Doppler variance from the
DopplerVarFactor
carrierphasevariance. Morespecifically,theDopplervariancein
mHz2canbecomputedby:
σ2 [mHz2]=CarrierVariance*DopplerVarFactor,
Doppler
|     |     | Where CarrierVariance | can be found | for each measure- |
| --- | --- | --------------------- | ------------ | ----------------- |
menttypeintheMeasExtraChannelSubsub-blocks.
ChannelSub ... ... AsuccessionofNMeasExtraChannelSubsub-blocks,seedefini-
tionbelow
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |
| ------- | ------ | --------------------- | --- | --- |
256

4SBFReference
| MeasExtraChannelSub | sub-blockdefinition: |            |     |     |     |             |     |     |     |
| ------------------- | -------------------- | ---------- | --- | --- | --- | ----------- | --- | --- | --- |
| Parameter           | Type Units           | Do-Not-Use |     |     |     | Description |     |     |     |
RxChannel u1 Receiverchannelonwhichthissatelliteiscurrentlytracked(see
4.1.11).
| Type | u1  |     | BitfieldindicatingthesignaltypeandantennaID: |     |     |          |                           |     |     |
| ---- | --- | --- | -------------------------------------------- | --- | --- | -------- | ------------------------- | --- | --- |
|      |     |     | Bits0-4:SigIdxLo:                            |     |     | ifnot31, | thisisthesignalnumber(see |     |     |
4.1.10),otherwisethesignalnumbercanbefoundin
|     |     |     |     | theMiscfieldbelow. |     |     | Avalueof31canonlyhappen |     |     |
| --- | --- | --- | --- | ------------------ | --- | --- | ----------------------- | --- | --- |
onblockrevision3orabove.
Bits5-7:AntennaID:0formain,1forAux1and2forAux2
i2 0.001m Multipathcorrectionappliedtothepseudorange.Thisnumber
MPCorrection
hastobeaddedtothepseudorangetorecovertherawpseu-
dorangeasitwouldbeifmultipathmitigationwasnotused.
SmoothingCorr i2 0.001m Smoothingcorrectionappliedtothepseudorange. Thisnum-
berhastobeaddedtothepseudorangetorecovertheraw
pseudorangeasitwouldbeifsmoothingwasdisabled.
| CodeVar | u2 0.0001m2 |     | Estimatedcodetrackingnoisevariance. |     |     |     |     |     |     |
| ------- | ----------- | --- | ----------------------------------- | --- | --- | --- | --- | --- | --- |
65535
Ifthevarianceislargerthan65534cm2,itisclippedto65534
cm2.
CarrierVar u2 1mcycle2 65535 Estimatedcarriertrackingnoisevariance. Thisvaluecanbe
|     |     |     | multiplied |     | by DopplerVarFactor |     | to  | compute | the Doppler |
| --- | --- | --- | ---------- | --- | ------------------- | --- | --- | ------- | ----------- |
measurementvariance.
|     |     |     | If the | variance | is larger | than | 65534 mcycles2, |     | it is clipped |
| --- | --- | --- | ------ | -------- | --------- | ---- | --------------- | --- | ------------- |
to65534mcycles2.
LockTime u2 1s 65535 Durationofcontinuouscarrierphase.Thelock-timeisresetat
theinitiallockafterasignal(re)acquisition.
Ifthelock-timeislongerthan65534s,itisclippedto65534s.
|     |     |     | If the | carrier | phase | measurement | is  | not available, | this |
| --- | --- | --- | ------ | ------- | ----- | ----------- | --- | -------------- | ---- |
fieldissettoitsDo-Not-Usevalue.
CumLossCont u1 Carrier phase cumulative loss-of-continuity counter (modulo
|     |     |     | 256)forthesignaltype, |     |     | antennaandsatellitethissub-block |     |     |     |
| --- | --- | --- | --------------------- | --- | --- | -------------------------------- | --- | --- | --- |
refersto.Thiscounterstartsatzeroatreceiverstart-up,andis
incrementedateachinitiallockaftersignal(re)acquisition,or
| Rev1 |     |     | whenacycleslipisdetected. |     |     |     |     |     |     |
| ---- | --- | --- | ------------------------- | --- | --- | --- | --- | --- | --- |
i1 1.953125mcycle Multipathcorrectionappliedtothecarrierphase,inunitsof
CarMPCorr
1/512cycles.Thisnumberhastobeaddedtothecarrierphase
torecovertherawphaseasitwouldbeifmultipathmitigation
wasnotused.
| Info | u1  |     | Bitfield:         |     |     |     |     |     |     |
| ---- | --- | --- | ----------------- | --- | --- | --- | --- | --- | --- |
| Rev2 |     |     | Bits0-3:Reserved. |     |     |     |     |     |     |
Bits4-7:Reserved.
| Misc | u1  |     | Bitfield: |     |     |     |     |     |     |
| ---- | --- | --- | --------- | --- | --- | --- | --- | --- | --- |
0.03125dB-Hz Bits0-2:CN0HighRes: high-resolutionextensionoftheC/N0
|     |     |     |     | (unsignedvaluefrom0to7). |     |     |     | TheC/N0valueinthe |     |
| --- | --- | --- | --- | ------------------------ | --- | --- | --- | ----------------- | --- |
MeasEpochSBFblockhasaresolutionof0.25dB-Hz.
CN0HighRescanbeusedtoextendtheresolutionto
|     |     |     |     | 0.03125dB-Hz. |     | Thehigh-resolutionC/N0,indB-Hz,is |     |     |     |
| --- | --- | --- | --- | ------------- | --- | --------------------------------- | --- | --- | --- |
computedasfollows:
Rev3
|     |     |     |     | C/N   |           | =C/N        | +CN0HighRes*0.03125. |            |        |
| --- | --- | --- | --- | ----- | --------- | ----------- | -------------------- | ---------- | ------ |
|     |     |     |     |       | 0,HighRes | 0,MeasEpoch |                      |            |        |
|     |     |     |     | where | C/N       | 0,MeasEpoch | is the               | C/N0 value | coming |
fromtheMeasEpochSBFblock.
Bits3-7:IfSigIdxLofromtheTypefieldequals31,thesebits
|     |     |     |     | contain | the | signal number | with | an offset | of 32 (see |
| --- | --- | --- | --- | ------- | --- | ------------- | ---- | --------- | ---------- |
4.1.10).Otherwisetheyarereserved.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- | --- | --- | --- |
257

4SBFReference
Meas3RangesNumber: 4109
"OnChange" interval:internal measurement rate (receiver-type de-
pendent)
Thisblockcontainsallthecode,carrierphaseandC/N0observablesatagivenmeasurement
epoch. The resolution is 0.001m, 0.001cycles and 1dB-Hz for the code, carrier and C/N0
measurementsrespectively.
Applications requiring Doppler measurements can log the Meas3Doppler SBF block
in addition to the Meas3Ranges block. Applications requiring extended C/N0 resolution
(1/16dB-Hz)canlogtheMeas3CN0HiResSBFblockinadditiontotheMeas3Rangesblock.
The advantage of this block compared to the MeasEpoch SBF block is its reduced size
while offering the full resolution for the code and carrier measurements. One of the
techniquesusedtoreducethesizeistoonlyencodefullmeasurements(referenceepochs)
every N epochs. Between these reference epochs, Meas3Ranges contains delta epochs
where the difference between the current measurements and the ones at the applicable
reference epoch is encoded. The decoder must have received and stored the applicable
referenceepochtobeabletodecodedeltaepochs. WhenstreamingSBFoveranunreliable
communicationlink,ifthereferenceepochislost,subsequentMeas3Rangesblockscannot
be decoded until the next reference epoch is received. The interval at which reference
epochs are encoded can be controlled with the setMeas3MaxRefInterval command. A
longerintervalgenerallyreducestheaverageblocksize,attheexpenseofalongerdatagap
incaseareferenceepochislost.
Seealsopage250foradditionalinformation.
The format of this block and of the other Meas3 blocks is complex and is not pro-
vided here. Details can be obtained from Septentrio Support. The RxTools instal-
lation contains the complete source code of a decoder in C language, together with
sbf2asc, a small application showing how to use it. All C files can be found under the
sbf2asc folder in the RxTools installation. The main measurement decoding function is
sbfread_MeasCollectAndDecode() in the sbfread_meas.c file. Users interested in
decodingtheMeas3blocksarestronglyadvisedtousetheprovidedsourcecodeinsteadof
writingtheirowndecoder.
Thedetaileddefinitionofthisblockisnotavailableinthisdocument.
258

4SBFReference
Meas3CN0HiResNumber: 4110
"OnChange" interval:internal measurement rate (receiver-type
dependent)
TheMeas3CN0HiResblockisanextensionoftheMeas3Rangesblockcontainingthefrac-
tional part of the C/N0 values. The resolution of the C/N0 value in the Meas3Ranges SBF
block is 1dB-Hz. Applications requiring a finer C/N0 resolution (0.0625dB-Hz) must log the
Meas3CN0HiResblocktogetherwiththeMeas3Rangesblock.
Thedetaileddefinitionofthisblockisnotavailableinthisdocument.
259

4SBFReference
Meas3DopplerNumber: 4111
"OnChange" interval:internal measurement rate (receiver-type de-
pendent)
TheMeas3DopplerblockisanextensionoftheMeas3Rangesblockcontainingtherange-
rate(Doppler)values. Applicationsrequiringrange-rateorDopplerobservablesmustlogthe
Meas3DopplerblocktogetherwiththeMeas3Rangesblock.
Thedetaileddefinitionofthisblockisnotavailableinthisdocument.
260

4SBFReference
Meas3PPNumber: 4112
"OnChange" interval:internalmeasurementrate(receiver-typedependent)
TheMeas3PPblockisanextensionoftheMeas3RangesblockcontainingvariousSeptentrio-
proprietaryflagsandvaluesneededforaccuratepost-processingorre-processingofthePVT
fromthemeasurementsintheMeas3RangesSBFblock.Thisblockmustbeloggedtogether
withMeas3Ranges.
Thedetaileddefinitionofthisblockisnotavailableinthisdocument.
261

4SBFReference
Meas3MPNumber: 4113
"OnChange" interval:internalmeasurementrate(receiver-typedependent)
The Meas3MP block is an extension of the Meas3Ranges block containing the multipath
correctionappliedbythereceiver. Itcanbeusedforresearchpurposestoundothereceiver
multipathmitigationandreverttounmitigateddata.Thisblockmustbeloggedtogetherwith
Meas3Ranges.
Thedetaileddefinitionofthisblockisnotavailableinthisdocument.
262

4SBFReference
EndOfMeasNumber: 5922
"OnChange" interval:internal measurement rate (receiver-type depen-
dent)
This block marks the end of the transmission of all measurement-related blocks belonging
toagivenepoch.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
| Sync2     | c1         |            |             |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |
| ------ | ------------------- | --- | --- |
| ID     | u2                  |     |     |
| Length | u2 1byte            |     |     |
| TOW    | u4 0.001s4294967295 |     |     |
Receivertimestamp,see4.1.3
| WNc | u2 1week |     |     |
| --- | -------- | --- | --- |
65535
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
263

4SBFReference
| 4.2.2 | Navigation | Page Blocks |     |     |     |
| ----- | ---------- | ----------- | --- | --- | --- |
GPSRawCANumber: 4017
interval:6s
"OnChange"
This block contains the 300 bits of a GPS C/A subframe. It is generated each time a new
| subframeisreceived,i.e. |            | every6seconds. |     |             |     |
| ----------------------- | ---------- | -------------- | --- | ----------- | --- |
| Parameter               | Type Units | Do-Not-Use     |     | Description |     |
| Sync1                   | c1         |                |     |             |     |
c1
Sync2
| CRC    | u2                  | BlockHeader,see4.1.1 |     |     |     |
| ------ | ------------------- | -------------------- | --- | --- | --- |
| ID     | u2                  |                      |     |     |     |
| Length | u2 1byte            |                      |     |     |     |
| TOW    | u4 0.001s4294967295 |                      |     |     |     |
SIStimestamp,see4.1.3
| WNc       | u2 1week | 65535                        |     |     |     |
| --------- | -------- | ---------------------------- | --- | --- | --- |
| SVID      | u1       | SatelliteID,see4.1.9         |     |     |     |
| CRCPassed | u1       | StatusoftheCRCorparitycheck: |     |     |     |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Notapplicable |     |     |     |
| ---------- | --- | ------------- | --- | --- | --- |
| Source     | u1  | Bitfield:     |     |     |     |
Bits0-4: Signaltypefromwhichthebitshavebeenreceived,asde-
finedin4.1.10
Bits5-7: Reserved
| FreqNr    | u1     | Notapplicable                               |                     |                     |                 |
| --------- | ------ | ------------------------------------------- | ------------------- | ------------------- | --------------- |
| RxChannel | u1     | Receiverchannel(see4.1.11).                 |                     |                     |                 |
| NAVBits   | u4[10] | NAVBitscontainsthe300bitsofaGPSC/Asubframe. |                     |                     |                 |
|           |        | Encoding:                                   | For easier parsing, | the bits are stored | as a succession |
of1032-bitwords. Sincetheactualwordsinthesubframeare30-bit
long,twounusedbitsareinsertedineach32-bitword.Morespecifically,
each32-bitwordhasthefollowingformat:
|     |     | Bits0-5: | 6paritybits(referredtoasD | toD intheGPSICD),XOR-ed |     |
| --- | --- | -------- | ------------------------- | ----------------------- | --- |
|     |     |          |                           | 25 30                   |     |
withthelasttransmittedbitofthepreviousword(D∗)).
30
|     |     | Bits6-29: | sourcedatabits(referredtoasdn | intheGPSICD).Thefirst |     |
| --- | --- | --------- | ----------------------------- | --------------------- | --- |
receivedbitistheMSB.
Bits30-31:Reserved
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
264

4SBFReference
GPSRawL2CNumber: 4018
|     | "OnChange" | interval:12s |     |     |     |
| --- | ---------- | ------------ | --- | --- | --- |
This block contains the 300 bits of a GPS L2C CNAV subframe (the so-called D (t) data
c
stream).
| Parameter | Type Units | Do-Not-Use |     | Description |     |
| --------- | ---------- | ---------- | --- | ----------- | --- |
c1
Sync1
| Sync2  | c1                  |                      |     |     |     |
| ------ | ------------------- | -------------------- | --- | --- | --- |
| CRC    | u2                  | BlockHeader,see4.1.1 |     |     |     |
| ID     | u2                  |                      |     |     |     |
| Length | u2 1byte            |                      |     |     |     |
| TOW    | u4 0.001s4294967295 |                      |     |     |     |
SIStimestamp,see4.1.3
u2 1week
| WNc       |     | 65535                        |     |     |     |
| --------- | --- | ---------------------------- | --- | --- | --- |
| SVID      | u1  | SatelliteID,see4.1.9         |     |     |     |
| CRCPassed | u1  | StatusoftheCRCorparitycheck: |     |     |     |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Viterbidecodererrorcountoverthesubframe |     |     |     |
| ---------- | --- | --------------------------------------- | --- | --- | --- |
u1 Bitfield:
Source
Bits0-4:Signaltypefromwhichthebitshavebeenreceived,asdefined
in4.1.10
Bits5-7:Reserved
| FreqNr | u1  | Notapplicable |     |     |     |
| ------ | --- | ------------- | --- | --- | --- |
u1 Receiverchannel(see4.1.11).
RxChannel
| NAVBits | u4[10] | NAVBitscontainsthe300bitsofaGPSCNAVsubframe. |          |                     |                      |
| ------- | ------ | -------------------------------------------- | -------- | ------------------- | -------------------- |
|         |        | Encoding: NAVBits                            | contains | all the bits of the | frame, including the |
preamble. ThefirstreceivedbitisstoredastheMSBofNAVBits[0].
|     |     | The unused | bits in NAVBits[9] | must be ignored | by the decoding |
| --- | --- | ---------- | ------------------ | --------------- | --------------- |
software.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
265

4SBFReference
GPSRawL5Number: 4019
|     | "OnChange" | interval:6s |     |     |     |
| --- | ---------- | ----------- | --- | --- | --- |
This block contains the 300 bits of a GPS L5 CNAV subframe (the so-called D (t) data
c
stream).
| Parameter | Type Units | Do-Not-Use |     | Description |     |
| --------- | ---------- | ---------- | --- | ----------- | --- |
c1
Sync1
| Sync2  | c1                  |                      |     |     |     |
| ------ | ------------------- | -------------------- | --- | --- | --- |
| CRC    | u2                  | BlockHeader,see4.1.1 |     |     |     |
| ID     | u2                  |                      |     |     |     |
| Length | u2 1byte            |                      |     |     |     |
| TOW    | u4 0.001s4294967295 |                      |     |     |     |
SIStimestamp,see4.1.3
u2 1week
| WNc       |     | 65535                        |     |     |     |
| --------- | --- | ---------------------------- | --- | --- | --- |
| SVID      | u1  | SatelliteID,see4.1.9         |     |     |     |
| CRCPassed | u1  | StatusoftheCRCorparitycheck: |     |     |     |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Viterbidecodererrorcountoverthesubframe |     |     |     |
| ---------- | --- | --------------------------------------- | --- | --- | --- |
u1 Bitfield:
Source
Bits0-4:Signaltypefromwhichthebitshavebeenreceived,asdefined
in4.1.10
Bits5-7:Reserved
| FreqNr | u1  | Notapplicable |     |     |     |
| ------ | --- | ------------- | --- | --- | --- |
u1 Receiverchannel(see4.1.11).
RxChannel
| NAVBits | u4[10] | NAVBitscontainsthe300bitsofaGPSCNAVsubframe. |          |                     |                      |
| ------- | ------ | -------------------------------------------- | -------- | ------------------- | -------------------- |
|         |        | Encoding: NAVBits                            | contains | all the bits of the | frame, including the |
preamble. ThefirstreceivedbitisstoredastheMSBofNAVBits[0].
|     |     | The unused | bits in NAVBits[9] | must be ignored | by the decoding |
| --- | --- | ---------- | ------------------ | --------------- | --------------- |
software.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
266

4SBFReference
GLORawCANumber: 4026
|     | "OnChange" | interval:2s |     |     |     |
| --- | ---------- | ----------- | --- | --- | --- |
Thisblockcontainsthe85bitsofaGLONASSL1CAorL2CAnavigationstring.
| Parameter | Type Units | Do-Not-Use           |     | Description |     |
| --------- | ---------- | -------------------- | --- | ----------- | --- |
| Sync1     | c1         |                      |     |             |     |
| Sync2     | c1         |                      |     |             |     |
| CRC       | u2         | BlockHeader,see4.1.1 |     |             |     |
| ID        | u2         |                      |     |             |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- |
SIStimestamp,see4.1.3
| WNc  | u2 1week | 65535                |     |     |     |
| ---- | -------- | -------------------- | --- | --- | --- |
| SVID | u1       | SatelliteID,see4.1.9 |     |     |     |
u1 StatusoftheCRCorparitycheck:
CRCPassed
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Notapplicable |     |     |     |
| ---------- | --- | ------------- | --- | --- | --- |
| Source     | u1  | Bitfield:     |     |     |     |
Bits0-4:Signaltypefromwhichthebitshavebeenreceived,asdefined
in4.1.10
Bits5-7:Reserved
| FreqNr    | u1  | Frequencynumber,withanoffsetof8.See4.1.9 |     |     |     |
| --------- | --- | ---------------------------------------- | --- | --- | --- |
| RxChannel | u1  | Receiverchannel(see4.1.11).              |     |     |     |
NAVBits u4[3] NAVBitscontainsthefirst85bitsofaGLONASSC/Astring(i.e. allbits
ofthestringwiththeexceptionofthetimemark).
|     |     | Encoding: ThefirstreceivedbitisstoredastheMSBof |         |                 | NAVBits[0].     |
| --- | --- | ----------------------------------------------- | ------- | --------------- | --------------- |
|     |     | The unused                                      | bits in | must be ignored | by the decoding |
NAVBits[2]
software.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
267

4SBFReference
GALRawFNAVNumber: 4022
|     | "OnChange" | interval:10s |     |     |     |
| --- | ---------- | ------------ | --- | --- | --- |
Thisblockcontainsthe244bitsofaGalileoF/NAVnavigationpage,afterdeinterleavingand
Viterbidecoding.
| Parameter | Type Units          | Do-Not-Use           | Description |     |     |
| --------- | ------------------- | -------------------- | ----------- | --- | --- |
| Sync1     | c1                  |                      |             |     |     |
| Sync2     | c1                  |                      |             |     |     |
| CRC       | u2                  | BlockHeader,see4.1.1 |             |     |     |
| ID        | u2                  |                      |             |     |     |
| Length    | u2 1byte            |                      |             |     |     |
| TOW       | u4 0.001s4294967295 |                      |             |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |
| --- | -------- | ----- | --- | --- | --- |
u1 SatelliteID,see4.1.9
SVID
| CRCPassed | u1  | StatusoftheCRCorparitycheck: |     |     |     |
| --------- | --- | ---------------------------- | --- | --- | --- |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Viterbidecodererrorcountoverthepage |     |     |     |
| ---------- | --- | ----------------------------------- | --- | --- | --- |
| Source     | u1  | Bitfield:                           |     |     |     |
Bits0-4:Signaltypefromwhichthebitshavebeenreceived,asdefined
in4.1.10
Bits5-6:Reserved
Bit7: Reserved
| FreqNr | u1  | Notapplicable |     |     |     |
| ------ | --- | ------------- | --- | --- | --- |
u1 Receiverchannel(see4.1.11).
RxChannel
| NAVBits | u4[8] | NavBitscontainsthe244bitsofaGalileoF/NAVpage. |              |                        |              |
| ------- | ----- | --------------------------------------------- | ------------ | ---------------------- | ------------ |
|         |       | Encoding: NAVBits                             | contains all | the bits of the frame, | with the ex- |
ceptionofthesynchronizationfield. Thefirstreceivedbitisstoredas
|     |     | the MSB of NAVBits[0]. | The unused | bits in NAVBits[7] | must be |
| --- | --- | ---------------------- | ---------- | ------------------ | ------- |
ignoredbythedecodingsoftware.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
268

4SBFReference
| GALRawINAVNumber: |            |             | 4023 |     |     |     |     |
| ----------------- | ---------- | ----------- | ---- | --- | --- | --- | --- |
|                   | "OnChange" | interval:2s |      |     |     |     |     |
Thisblockcontainsthe234bitsofaGalileoI/NAVnavigationpage,afterdeinterleavingand
Viterbidecoding.
| Parameter | Type Units          | Do-Not-Use |                      |     | Description |     |     |
| --------- | ------------------- | ---------- | -------------------- | --- | ----------- | --- | --- |
| Sync1     | c1                  |            |                      |     |             |     |     |
| Sync2     | c1                  |            |                      |     |             |     |     |
| CRC       | u2                  |            | BlockHeader,see4.1.1 |     |             |     |     |
| ID        | u2                  |            |                      |     |             |     |     |
| Length    | u2 1byte            |            |                      |     |             |     |     |
| TOW       | u4 0.001s4294967295 |            |                      |     |             |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |                      |     |     |     |     |
| --- | -------- | ----- | -------------------- | --- | --- | --- | --- |
|     | u1       |       | SatelliteID,see4.1.9 |     |     |     |     |
SVID
| CRCPassed | u1  |     | StatusoftheCRCorparitycheck: |     |     |     |     |
| --------- | --- | --- | ---------------------------- | --- | --- | --- | --- |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  |     | Viterbidecodererrorcountoverthepage |     |     |     |     |
| ---------- | --- | --- | ----------------------------------- | --- | --- | --- | --- |
| Source     | u1  |     | Bitfield:                           |     |     |     |     |
Bits0-4:Signaltypefromwhichthebitshavebeenreceived,asdefined
in4.1.10
Bit5: Setwhenthenavpageistheconcatenationofasub-pagere-
|     |     |     | ceivedfromE5b, |     | andasub-pagereceivedfromL1BC.Inthat |     |     |
| --- | --- | --- | -------------- | --- | ----------------------------------- | --- | --- |
case,bits0-4aresettoL1BC.
Bit6: Reserved
Bit7: Reserved
|     | u1  |     | Notapplicable |     |     |     |     |
| --- | --- | --- | ------------- | --- | --- | --- | --- |
FreqNr
| RxChannel | u1  |     | Receiverchannel(see4.1.11). |     |     |     |     |
| --------- | --- | --- | --------------------------- | --- | --- | --- | --- |
NAVBits u4[8] NAVBitscontainsthe234bitsofanI/NAVnavigationpage(innominal
oralertmode).NotethattheI/NAVpageistransmittedastwosub-pages
(theso-calledevenandoddpages)ofduration1secondeach(120bits
|     |     |     | each). Inthisblock, | theevenandoddpagesareconcatenated, |                   |             | even            |
| --- | --- | --- | ------------------- | ---------------------------------- | ----------------- | ----------- | --------------- |
|     |     |     | page first          | and odd page                       | last. The 6 tails | bits at the | end of the even |
pageareremoved(henceatotalof234bits).Iftheevenandoddpages
havebeenreceivedfromtwodifferentcarriers(E5bandL1),bit5ofthe
Sourcefieldisset.
|     |     |     | Encoding:                         | NAVBits contains | all the bits                  | of the frame,      | with the ex- |
| --- | --- | --- | --------------------------------- | ---------------- | ----------------------------- | ------------------ | ------------ |
|     |     |     | ceptionofthesynchronizationfield. |                  | Thefirstreceivedbitisstoredas |                    |              |
|     |     |     | the MSB of                        | NAVBits[0].      | The unused                    | bits in NAVBits[7] | must be      |
ignoredbythedecodingsoftware.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- | --- |
269

4SBFReference
GALRawCNAVNumber: 4024
|     | "OnChange" | interval:1s |     |     |     |
| --- | ---------- | ----------- | --- | --- | --- |
Thisblockcontainsthe492bitsofaGalileoC/NAVnavigationpage,afterdeinterleavingand
Viterbidecoding.
| Parameter | Type Units          | Do-Not-Use           | Description |     |     |
| --------- | ------------------- | -------------------- | ----------- | --- | --- |
| Sync1     | c1                  |                      |             |     |     |
| Sync2     | c1                  |                      |             |     |     |
| CRC       | u2                  | BlockHeader,see4.1.1 |             |     |     |
| ID        | u2                  |                      |             |     |     |
| Length    | u2 1byte            |                      |             |     |     |
| TOW       | u4 0.001s4294967295 |                      |             |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |
| --- | -------- | ----- | --- | --- | --- |
u1 SatelliteID,see4.1.9
SVID
| CRCPassed | u1  | StatusoftheCRCorparitycheck: |     |     |     |
| --------- | --- | ---------------------------- | --- | --- | --- |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Viterbidecodererrorcountoverthepage |     |     |     |
| ---------- | --- | ----------------------------------- | --- | --- | --- |
| Source     | u1  | Bitfield:                           |     |     |     |
Bits0-4:Signaltypefromwhichthebitshavebeenreceived,asdefined
in4.1.10
Bits5-6:Reserved
Bit7: Reserved
| FreqNr | u1  | Notapplicable |     |     |     |
| ------ | --- | ------------- | --- | --- | --- |
u1 Receiverchannel(see4.1.11).
RxChannel
| NAVBits | u4[16] | NAVBitscontainsthe492bitsofaGalileoC/NAVpage. |              |                        |              |
| ------- | ------ | --------------------------------------------- | ------------ | ---------------------- | ------------ |
|         |        | Encoding: NAVBits                             | contains all | the bits of the frame, | with the ex- |
ceptionofthesynchronizationfield. Thefirstreceivedbitisstoredas
theMSBofNAVBits[0]. TheunusedbitsinNAVBits[15]mustbe
ignoredbythedecodingsoftware.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
270

4SBFReference
GEORawL1Number: 4020
|     | "OnChange" | interval:1s |     |     |     |
| --- | ---------- | ----------- | --- | --- | --- |
Thisblockcontainsthe250bitsofaSBASL1navigationframe,afterViterbidecoding.
| Parameter | Type Units | Do-Not-Use           |     | Description |     |
| --------- | ---------- | -------------------- | --- | ----------- | --- |
| Sync1     | c1         |                      |     |             |     |
| Sync2     | c1         |                      |     |             |     |
| CRC       | u2         | BlockHeader,see4.1.1 |     |             |     |
| ID        | u2         |                      |     |             |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- |
SIStimestamp,see4.1.3
| WNc  | u2 1week | 65535                |     |     |     |
| ---- | -------- | -------------------- | --- | --- | --- |
| SVID | u1       | SatelliteID,see4.1.9 |     |     |     |
u1 StatusoftheCRCorparitycheck:
CRCPassed
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Viterbidecodererrorcountoverthenavigationframe |     |     |     |
| ---------- | --- | ---------------------------------------------- | --- | --- | --- |
| Source     | u1  | Bitfield:                                      |     |     |     |
Bits0-4:Signaltypefromwhichthebitshavebeenreceived,asdefined
in4.1.10
Bits5-7:Reserved
| FreqNr    | u1  | Notapplicable               |     |     |     |
| --------- | --- | --------------------------- | --- | --- | --- |
| RxChannel | u1  | Receiverchannel(see4.1.11). |     |     |     |
NAVBits u4[8] NAVBitscontainsthe250bitsofaSBASnavigationframe.
|     |     | Encoding: NAVBits | contains | all the bits of the | frame, including the |
| --- | --- | ----------------- | -------- | ------------------- | -------------------- |
preamble. ThefirstreceivedbitisstoredastheMSBofNAVBits[0].
|     |     | The unused | bits in | must be ignored | by the decoding |
| --- | --- | ---------- | ------- | --------------- | --------------- |
NAVBits[7]
software.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
271

4SBFReference
GEORawL5Number: 4021
|     | "OnChange" | interval:1s |     |     |     |
| --- | ---------- | ----------- | --- | --- | --- |
Thisblockcontainsthe250bitsofaSBASL5navigationframe,afterViterbidecoding.
| Parameter | Type Units | Do-Not-Use           |     | Description |     |
| --------- | ---------- | -------------------- | --- | ----------- | --- |
| Sync1     | c1         |                      |     |             |     |
| Sync2     | c1         |                      |     |             |     |
| CRC       | u2         | BlockHeader,see4.1.1 |     |             |     |
| ID        | u2         |                      |     |             |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- |
SIStimestamp,see4.1.3
| WNc  | u2 1week | 65535                |     |     |     |
| ---- | -------- | -------------------- | --- | --- | --- |
| SVID | u1       | SatelliteID,see4.1.9 |     |     |     |
u1 StatusoftheCRCorparitycheck:
CRCPassed
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Viterbidecodererrorcountoverthenavigationframe |     |     |     |
| ---------- | --- | ---------------------------------------------- | --- | --- | --- |
| Source     | u1  | Bitfield:                                      |     |     |     |
Bits0-4:Signaltypefromwhichthebitshavebeenreceived,asdefined
in4.1.10
Bits5-7:Reserved
| FreqNr    | u1  | Notapplicable               |     |     |     |
| --------- | --- | --------------------------- | --- | --- | --- |
| RxChannel | u1  | Receiverchannel(see4.1.11). |     |     |     |
NAVBits u4[8] NAVBitscontainsthe250bitsofaSBASnavigationframe.
|     |     | Encoding: NAVBits | contains | all the bits of the | frame, including the |
| --- | --- | ----------------- | -------- | ------------------- | -------------------- |
preamble. ThefirstreceivedbitisstoredastheMSBofNAVBits[0].
|     |     | The unused | bits in | must be ignored | by the decoding |
| --- | --- | ---------- | ------- | --------------- | --------------- |
NAVBits[7]
software.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
272

4SBFReference
| BDSRawNumber: |     | 4047                                  |     |     |     |
| ------------- | --- | ------------------------------------- | --- | --- | --- |
| "OnChange"    |     | interval:6seconds(nonGEOs),0.6s(GEOs) |     |     |     |
This block contains the 300 bits of a BeiDou navigation page, as received from the B1I, B2I
orB3Isignal.
| Parameter | Type Units | Do-Not-Use | Description |     |     |
| --------- | ---------- | ---------- | ----------- | --- | --- |
c1
Sync1
| Sync2 | c1  |                      |     |     |     |
| ----- | --- | -------------------- | --- | --- | --- |
| CRC   | u2  | BlockHeader,see4.1.1 |     |     |     |
u2
ID
| Length | u2 1byte            |     |     |     |     |
| ------ | ------------------- | --- | --- | --- | --- |
| TOW    | u4 0.001s4294967295 |     |     |     |     |
SIStimestamp,see4.1.3
| WNc       | u2 1week | 65535                        |     |     |     |
| --------- | -------- | ---------------------------- | --- | --- | --- |
| SVID      | u1       | SatelliteID,see4.1.9         |     |     |     |
| CRCPassed | u1       | StatusoftheCRCorparitycheck: |     |     |     |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Notapplicable |     |     |     |
| ---------- | --- | ------------- | --- | --- | --- |
Source u1 Signaltypefromwhichthebitshavebeenreceived,asdefinedin4.1.10
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
| RxChannel | u1  | Receiverchannel(see4.1.11). |     |     |     |
| --------- | --- | --------------------------- | --- | --- | --- |
NAVBits u4[10] NAVBitscontainsthe300deinterleavedbitsofaBeiDounavigation
subframe.
|     |     | Encoding: | contains all | the bits of the subframe, | includ- |
| --- | --- | --------- | ------------ | ------------------------- | ------- |
NAVBits
ingthepreambleandtheparitybits. Thefirstreceivedbitisstoredas
theMSBofNAVBits[0].The20unusedbitsinNAVBits[9]mustbe
ignoredbythedecodingsoftware.Thebitsaredeinterleaved.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
273

4SBFReference
BDSRawB1CNumber: 4218
|     | "OnChange" | interval:18s |     |     |     |
| --- | ---------- | ------------ | --- | --- | --- |
Thisblockcontainsthe1800symbolsofaBeiDouB-CNAV1navigationframe(itselfcontain-
ingthreesubframes),asreceivedfromtheB1Csignal.
The symbols are deinterleaved. The receiver attempts to correct bit errors using the
LDPC parity bits, but unrecoverable errors are still possible at low C/N0. It is therefore
always needed to check the CRC status before using the navigation bits. A separate CRC
checkisprovidedforsubframe2and3.
| Parameter | Type Units | Do-Not-Use | Description |     |     |
| --------- | ---------- | ---------- | ----------- | --- | --- |
| Sync1     | c1         |            |             |     |     |
| Sync2     | c1         |            |             |     |     |
u2 BlockHeader,see4.1.1
CRC
| ID     | u2       |     |     |     |     |
| ------ | -------- | --- | --- | --- | --- |
| Length | u2 1byte |     |     |     |     |
u4 0.001s4294967295
TOW
SIStimestamp,see4.1.3
| WNc    | u2 1week | 65535                           |     |     |     |
| ------ | -------- | ------------------------------- | --- | --- | --- |
| SVID   | u1       | SatelliteID,see4.1.9            |     |     |     |
| CRCSF2 | u1       | StatusoftheCRCcheckofsubframe2: |     |     |     |
0: failed
1: passed
u1 StatusoftheCRCcheckofsubframe3:
CRCSF3
0: failed
1: passed
Source u1 Signaltypefromwhichthebitshavebeenreceived,asdefinedin4.1.10
u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
Reserved
u1 Receiverchannel(see4.1.11).
RxChannel
NAVBits u4[57] NAVBits contains the 1800 deinterleaved symbols of a BeiDou B1C
(B-CNAV1)navigationframe.
|     |     | Encoding: NAVBits | contains all | the symbols of | the frame. The |
| --- | --- | ----------------- | ------------ | -------------- | -------------- |
firstreceivedsymbol(i.e. thefirstsymbolofsubframe1)isstoredas
theMSBofNAVBits[0]. The24unusedbitsinNAVBits[56]mustbe
ignoredbythedecodingsoftware.
u1[..] Paddingbytes,see4.1.5
Padding
274

4SBFReference
BDSRawB2aNumber: 4219
|     | "OnChange" | interval:3s |     |     |     |
| --- | ---------- | ----------- | --- | --- | --- |
This block contains the 576 symbols of a BeiDou B-CNAV2 navigation frame, as received
fromtheB2asignal.
The receiver attempts to correct bit errors using the LDPC parity bits, but unrecover-
able errors are still possible at low C/N0. It is therefore always needed to check the CRC
statusbeforeusingthenavigationbits.
| Parameter | Type Units | Do-Not-Use | Description |     |     |
| --------- | ---------- | ---------- | ----------- | --- | --- |
c1
Sync1
| Sync2 | c1  |                      |     |     |     |
| ----- | --- | -------------------- | --- | --- | --- |
| CRC   | u2  | BlockHeader,see4.1.1 |     |     |     |
u2
ID
| Length | u2 1byte            |     |     |     |     |
| ------ | ------------------- | --- | --- | --- | --- |
| TOW    | u4 0.001s4294967295 |     |     |     |     |
SIStimestamp,see4.1.3
u2 1week
| WNc       |     | 65535                        |     |     |     |
| --------- | --- | ---------------------------- | --- | --- | --- |
| SVID      | u1  | SatelliteID,see4.1.9         |     |     |     |
| CRCPassed | u1  | StatusoftheCRCorparitycheck: |     |     |     |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Notapplicable |     |     |     |
| ---------- | --- | ------------- | --- | --- | --- |
Source u1 Signaltypefromwhichthebitshavebeenreceived,asdefinedin4.1.10
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
| RxChannel | u1  | Receiverchannel(see4.1.11). |     |     |     |
| --------- | --- | --------------------------- | --- | --- | --- |
NAVBits u4[18] NAVBitscontainsthe576symbolsofaBeiDouB2a(B-CNAV2)naviga-
tionframe.
|     |     | Encoding: NAVBits | contains all                | the symbols of | the frame, exclud- |
| --- | --- | ----------------- | --------------------------- | -------------- | ------------------ |
|     |     | ingthepreamble.   | Thefirstreceivedsymbol(i.e. |                | theMSBofthePRN     |
field)isstoredastheMSBofNAVBits[0].
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
275

4SBFReference
| BDSRawB2bNumber: |            |             | 4242 |     |     |     |     |
| ---------------- | ---------- | ----------- | ---- | --- | --- | --- | --- |
|                  | "OnChange" | interval:1s |      |     |     |     |     |
ThisblockcontainstherawsymbolsofaBeiDouB-CNAV3orPPP-B2b_Inavigationframe,as
receivedfromtheB2bsignal.
The receiver attempts to correct bit errors using the LDPC parity bits, but unrecover-
able errors are still possible at low C/N0. It is therefore always needed to check the CRC
statusbeforeusingthenavigationbits.
| Parameter | Type Units | Do-Not-Use |     |     | Description |     |     |
| --------- | ---------- | ---------- | --- | --- | ----------- | --- | --- |
c1
Sync1
| Sync2 | c1  |     |                      |     |     |     |     |
| ----- | --- | --- | -------------------- | --- | --- | --- | --- |
| CRC   | u2  |     | BlockHeader,see4.1.1 |     |     |     |     |
u2
ID
| Length | u2 1byte            |     |     |     |     |     |     |
| ------ | ------------------- | --- | --- | --- | --- | --- | --- |
| TOW    | u4 0.001s4294967295 |     |     |     |     |     |     |
SIStimestamp,see4.1.3
u2 1week
| WNc       |     | 65535 |                                              |     |     |     |     |
| --------- | --- | ----- | -------------------------------------------- | --- | --- | --- | --- |
| SVID      | u1  |       | SatelliteID,see4.1.9                         |     |     |     |     |
| CRCPassed | u1  |       | StatusoftheCRCcheckonthe486bitsofthemessage: |     |     |     |     |
0: CRCcheckfailed
1: CRCcheckpassed
Reserved1 u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
Source u1 Signaltypefromwhichthebitshavebeenreceived,asdefinedin4.1.10
Reserved2 u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
| RxChannel | u1  |     | Receiverchannel(see4.1.11). |     |     |     |     |
| --------- | --- | --- | --------------------------- | --- | --- | --- | --- |
NAVBits u4[31] NAVBitscontainsthe984symbolsofaBeiDouB2bnavigationframe.
|     |     |     | Encoding: | contains | all the symbols | of the frame, | exclud- |
| --- | --- | --- | --------- | -------- | --------------- | ------------- | ------- |
NAVBits
|     |     |     | ingthepreamble.  | Thefirstreceivedsymbol(i.e. |                | theMSBofthePRN |         |
| --- | --- | --- | ---------------- | --------------------------- | -------------- | -------------- | ------- |
|     |     |     | field) is stored | as the MSB                  | of NAVBits[0]. | The 8 unused   | bits in |
NAVBits[30]mustbeignoredbythedecodingsoftware.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- | --- |
276

4SBFReference
QZSRawL1CANumber: 4066
|     | "OnChange" | interval:6s |     |
| --- | ---------- | ----------- | --- |
Thisblockcontainsthe300bitsofaQZSSL1C/AorL1C/Bsubframe.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
c1
Sync2
| CRC    | u2                  | BlockHeader,see4.1.1 |     |
| ------ | ------------------- | -------------------- | --- |
| ID     | u2                  |                      |     |
| Length | u2 1byte            |                      |     |
| TOW    | u4 0.001s4294967295 |                      |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
u1 SatelliteID,see4.1.9
SVID
| CRCPassed | u1  | StatusoftheCRCorparitycheck: |     |
| --------- | --- | ---------------------------- | --- |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| Reserved | u1  | Reserved |     |
| -------- | --- | -------- | --- |
Source u1 Signaltypefromwhichthebitshavebeenreceived,asdefinedin4.1.10
Reserved2 u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
| RxChannel | u1     | Receiverchannel(see4.1.11).                  |     |
| --------- | ------ | -------------------------------------------- | --- |
| NAVBits   | u4[10] | NAVBitscontainsthe300bitsofaQZSSC/Asubframe. |     |
Encoding:SameasGPSRawCAblock.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
277

4SBFReference
QZSRawL2CNumber: 4067
|     | "OnChange" | interval:12s |     |     |     |
| --- | ---------- | ------------ | --- | --- | --- |
Thisblockcontainsthe300bitsofaQZSSL2CCNAVsubframe.
| Parameter | Type Units | Do-Not-Use |     | Description |     |
| --------- | ---------- | ---------- | --- | ----------- | --- |
| Sync1     | c1         |            |     |             |     |
c1
Sync2
| CRC    | u2                  | BlockHeader,see4.1.1 |     |     |     |
| ------ | ------------------- | -------------------- | --- | --- | --- |
| ID     | u2                  |                      |     |     |     |
| Length | u2 1byte            |                      |     |     |     |
| TOW    | u4 0.001s4294967295 |                      |     |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |
| --- | -------- | ----- | --- | --- | --- |
u1 SatelliteID,see4.1.9
SVID
| CRCPassed | u1  | StatusoftheCRCorparitycheck: |     |     |     |
| --------- | --- | ---------------------------- | --- | --- | --- |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Viterbidecodererrorcountoverthesubframe |     |     |     |
| ---------- | --- | --------------------------------------- | --- | --- | --- |
| Source     | u1  | Bitfield:                               |     |     |     |
Bits0-4:Signaltypefromwhichthebitshavebeenreceived,asdefined
in4.1.10
Bits5-7:Reserved
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
| RxChannel | u1     | Receiverchannel(see4.1.11).                   |          |                     |                      |
| --------- | ------ | --------------------------------------------- | -------- | ------------------- | -------------------- |
| NAVBits   | u4[10] | NAVBitscontainsthe300bitsofaQZSSCNAVsubframe. |          |                     |                      |
|           |        | Encoding:                                     | contains | all the bits of the | frame, including the |
NAVBits
preamble. ThefirstreceivedbitisstoredastheMSBofNAVBits[0].
|     |     | The unused | bits in NAVBits[9] | must be ignored | by the decoding |
| --- | --- | ---------- | ------------------ | --------------- | --------------- |
software.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
278

4SBFReference
QZSRawL5Number: 4068
|     | "OnChange" | interval:6s |     |     |     |
| --- | ---------- | ----------- | --- | --- | --- |
Thisblockcontainsthe300bitsofaQZSSL5CNAVsubframe.
| Parameter | Type Units | Do-Not-Use |     | Description |     |
| --------- | ---------- | ---------- | --- | ----------- | --- |
| Sync1     | c1         |            |     |             |     |
c1
Sync2
| CRC    | u2                  | BlockHeader,see4.1.1 |     |     |     |
| ------ | ------------------- | -------------------- | --- | --- | --- |
| ID     | u2                  |                      |     |     |     |
| Length | u2 1byte            |                      |     |     |     |
| TOW    | u4 0.001s4294967295 |                      |     |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |
| --- | -------- | ----- | --- | --- | --- |
u1 SatelliteID,see4.1.9
SVID
| CRCPassed | u1  | StatusoftheCRCorparitycheck: |     |     |     |
| --------- | --- | ---------------------------- | --- | --- | --- |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Viterbidecodererrorcountoverthesubframe |     |     |     |
| ---------- | --- | --------------------------------------- | --- | --- | --- |
| Source     | u1  | Bitfield:                               |     |     |     |
Bits0-4:Signaltypefromwhichthebitshavebeenreceived,asdefined
in4.1.10
Bits5-7:Reserved
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
| RxChannel | u1     | Receiverchannel(see4.1.11).                   |          |                     |                      |
| --------- | ------ | --------------------------------------------- | -------- | ------------------- | -------------------- |
| NAVBits   | u4[10] | NAVBitscontainsthe300bitsofaQZSSCNAVsubframe. |          |                     |                      |
|           |        | Encoding:                                     | contains | all the bits of the | frame, including the |
NAVBits
preamble. ThefirstreceivedbitisstoredastheMSBofNAVBits[0].
|     |     | The unused | bits in NAVBits[9] | must be ignored | by the decoding |
| --- | --- | ---------- | ------------------ | --------------- | --------------- |
software.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
279

4SBFReference
NAVICRawNumber: 4093
|     | "OnChange" | interval:12s |     |     |     |
| --- | ---------- | ------------ | --- | --- | --- |
Thisblockcontainsthe292bitsofaNavIC/IRNSSsubframe.
| Parameter | Type Units | Do-Not-Use | Description |     |     |
| --------- | ---------- | ---------- | ----------- | --- | --- |
c1
Sync1
| Sync2  | c1                  |                      |     |     |     |
| ------ | ------------------- | -------------------- | --- | --- | --- |
| CRC    | u2                  | BlockHeader,see4.1.1 |     |     |     |
| ID     | u2                  |                      |     |     |     |
| Length | u2 1byte            |                      |     |     |     |
| TOW    | u4 0.001s4294967295 |                      |     |     |     |
SIStimestamp,see4.1.3
u2 1week
| WNc       |     | 65535                        |     |     |     |
| --------- | --- | ---------------------------- | --- | --- | --- |
| SVID      | u1  | SatelliteID,see4.1.9         |     |     |     |
| CRCPassed | u1  | StatusoftheCRCorparitycheck: |     |     |     |
0: CRCorparitycheckfailed
1: CRCorparitycheckpassed
| ViterbiCnt | u1  | Viterbidecodererrorcountoverthesubframe |     |     |     |
| ---------- | --- | --------------------------------------- | --- | --- | --- |
u1 Signaltypefromwhichthebitshavebeenreceived,asdefinedin4.1.10
Source
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
| RxChannel | u1  | Receiverchannel(see4.1.11). |     |     |     |
| --------- | --- | --------------------------- | --- | --- | --- |
u4[10] NavBitscontainsthe292bitsofaNavIC/IRNSSsubframe.
NAVBits
|     |     | Encoding: NAVBits | contains all | the bits of the frame, | with the ex- |
| --- | --- | ----------------- | ------------ | ---------------------- | ------------ |
ceptionofthepreamble. ThefirstreceivedbitisstoredastheMSBof
NAVBits[0].TheunusedbitsinNAVBits[9]mustbeignoredbythe
decodingsoftware.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
280

4SBFReference
| 4.2.3         | GPS Decoded |                | Message |           | Blocks    |                  |             |
| ------------- | ----------- | -------------- | ------- | --------- | --------- | ---------------- | ----------- |
| GPSNavNumber: |             |                | 5891    |           |           |                  |             |
|               |             | interval:block |         | generated | each time | a new navigation | data set is |
"OnChange"
receivedfromaGPSsatellite
The GPSNav block contains the decoded navigation data for one GPS satellite. These data
are conveyed in subframes 1 to 3 of the satellite navigation message. Refer to GPS ICD for
furtherdetails.
| Parameter | Type | Units  | Do-Not-Use |                      |     | Description |     |
| --------- | ---- | ------ | ---------- | -------------------- | --- | ----------- | --- |
| Sync1     | c1   |        |            |                      |     |             |     |
| Sync2     | c1   |        |            |                      |     |             |     |
| CRC       | u2   |        |            | BlockHeader,see4.1.1 |     |             |     |
| ID        | u2   |        |            |                      |     |             |     |
| Length    | u2   | 1byte  |            |                      |     |             |     |
| TOW       | u4   | 0.001s | 4294967295 |                      |     |             |     |
SIStimestamp,see4.1.3
| WNc | u2  | 1week | 65535 |                                                     |     |     |     |
| --- | --- | ----- | ----- | --------------------------------------------------- | --- | --- | --- |
|     | u1  |       |       | IDoftheGPSsatelliteofwhichtheephemerisisgiveninthis |     |     |     |
PRN
block(see4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| WN        | u2  | 1week | 65535 | Weeknumber(10bitsfromsubframe1,word3)              |     |     |     |
| --------- | --- | ----- | ----- | -------------------------------------------------- | --- | --- | --- |
| CAorPonL2 | u1  |       |       | Code(s)onL2channel(2bitsfromsubframe1,word3)       |     |     |     |
| URA       | u1  |       |       | UserRangeaccuracyindex(4bitsfromsubframe1word3)    |     |     |     |
|           | u1  |       |       | 6-bithealthfromsubframe1,word3(6bitsfromsubframe1, |     |     |     |
health
word3)
| L2DataFlag | u1  |     |     | DataflagforL2P-code(1bitfromsubframe1,word4) |     |     |     |
| ---------- | --- | --- | --- | -------------------------------------------- | --- | --- | --- |
| IODC       | u2  |     |     | Issueofdata,clock(10bitsfromsubframe1)       |     |     |     |
| IODE2      | u1  |     |     | Issueofdata,ephemeris(8bitsfromsubframe2)    |     |     |     |
| IODE3      | u1  |     |     | Issueofdata,ephemeris(8bitsfromsubframe3)    |     |     |     |
| FitIntFlg  | u1  |     |     | CurveFitInterval,(1bitfromsubframe2,word10)  |     |     |     |
|            | u1  |     |     | unused,tobeignoredbydecodingsoftware         |     |     |     |
Reserved2
| T_gd | f4  | 1s    |     | Estimatedgroupdelaydifferential                       |     |     |     |
| ---- | --- | ----- | --- | ----------------------------------------------------- | --- | --- | --- |
| t_oc | u4  | 1s    |     | clockdatareferencetime                                |     |     |     |
| a_f2 | f4  | 1s/s2 |     | SVclockaging                                          |     |     |     |
| a_f1 | f4  | 1s/s  |     | SVclockdrift                                          |     |     |     |
| a_f0 | f4  | 1s    |     | SVclockbias                                           |     |     |     |
|      | f4  | 1m    |     | Amplitudeofthesineharmoniccorrectiontermtotheorbitra- |     |     |     |
C_rs
dius
DEL_N f4 1semi-circle/s Meanmotiondifferencefromcomputedvalue
| M_0 | f8  | 1semi-circle |     | Meananomalyatreferencetime |     |     |     |
| --- | --- | ------------ | --- | -------------------------- | --- | --- | --- |
C_uc f4 1rad Amplitudeofthecosineharmoniccorrectiontermtotheargu-
mentoflatitude
| e   | f8  |     |     | Eccentricity |     |     |     |
| --- | --- | --- | --- | ------------ | --- | --- | --- |
C_us f4 1rad Amplitudeofthesineharmoniccorrectiontermtotheargument
oflatitude
|     | f8  | 1m1/2 |     | Squarerootofthesemi-majoraxis |     |     |     |
| --- | --- | ----- | --- | ----------------------------- | --- | --- | --- |
SQRT_A
|     | u4  | 1s  |     | Referencetimeephemeris |     |     |     |
| --- | --- | --- | --- | ---------------------- | --- | --- | --- |
t_oe
C_ic f4 1rad Amplitudeofthecosineharmoniccorrectiontermtotheangle
ofinclination
OMEGA_0 f8 1semi-circle Longitudeofascendingnodeoforbitplaneatweeklyepoch
C_is f4 1rad Amplitudeofthesineharmoniccorrectiontermtotheangleof
inclination
281

4SBFReference
| i_0 | f8 1semi-circle | Inclinationangleatreferencetime |
| --- | --------------- | ------------------------------- |
C_rc f4 1m Amplitudeofthecosineharmoniccorrectiontermtotheorbit
radius
| omega    | f8 1semi-circle   | Argumentofperigee               |
| -------- | ----------------- | ------------------------------- |
| OMEGADOT | f4 1semi-circle/s | Rateofrightascension            |
| IDOT     | f4 1semi-circle/s | Rateofinclinationangle          |
| WNt_oc   | u2 1week          | WNassociatedwitht_oc,modulo1024 |
| WNt_oe   | u2 1week          | WNassociatedwitht_oe,modulo1024 |
| Padding  | u1[..]            | Paddingbytes,see4.1.5           |
282

4SBFReference
| GPSAlmNumber: |     | 5892 |     |
| ------------- | --- | ---- | --- |
"OnChange" interval:blockgeneratedeachtimeanewalmanacdatasetisre-
ceivedfromaGPSsatellite
TheGPSAlmblockcontainsthedecodedalmanacdataforoneGPSsatellite. Thesedataare
conveyed in subframes 4 and 5 of the satellite navigation message. Refer to GPS ICD for
furtherdetails.
| Parameter | Type Units | Do-Not-Use           | Description |
| --------- | ---------- | -------------------- | ----------- |
| Sync1     | c1         |                      |             |
| Sync2     | c1         |                      |             |
| CRC       | u2         | BlockHeader,see4.1.1 |             |
u2
ID
| Length | u2 1byte  |            |     |
| ------ | --------- | ---------- | --- |
| TOW    | u4 0.001s | 4294967295 |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
PRN u1 IDoftheGPSsatelliteofwhichthealmanacisgiveninthisblock
(see4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| e    | f4    | Eccentricity               |     |
| ---- | ----- | -------------------------- | --- |
| t_oa | u4 1s | almanacreferencetimeofweek |     |
delta_i f4 1semi-circle Inclination angle at reference time, relative to i 0 = 0.3 semi-
circles
| OMEGADOT | f4 1semi-circle/s | Rateofrightascension          |     |
| -------- | ----------------- | ----------------------------- | --- |
| SQRT_A   | f4 1m1/2          | Squarerootofthesemi-majoraxis |     |
OMEGA_0 f4 1semi-circle Longitudeofascendingnodeoforbitplaneatweeklyepoch
| omega | f4 1semi-circle | Argumentofperigee          |     |
| ----- | --------------- | -------------------------- | --- |
| M_0   | f4 1semi-circle | Meananomalyatreferencetime |     |
f4 1s/s SVclockdrift
a_f1
| a_f0 | f4 1s    | SVclockbias                                  |     |
| ---- | -------- | -------------------------------------------- | --- |
| WN_a | u1 1week | Almanacreferenceweek,towhicht_oaisreferenced |     |
config u1 Anti-spoofingandsatelliteconfiguration(4bitsfromsubframe
4,page25)
| health8 | u1  | healthon8bitsfromthealmanacpage |     |
| ------- | --- | ------------------------------- | --- |
u1 healthsummaryon6bits(fromsubframe4,page25andsub-
health6
frame5page25)
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
283

4SBFReference
| GPSIonNumber: |     | 5893 |     |
| ------------- | --- | ---- | --- |
"OnChange" interval:block generated each time subframe 4, page 18, is re-
ceivedfromaGPSsatellite
TheGPSIonblockcontainsthedecodedionospheredata(theKlobucharcoefficients).These
dataareconveyedinsubframes4,page18ofthesatellitenavigationmessage. RefertoGPS
ICDforfurtherdetails.
| Parameter | Type Units | Do-Not-Use           | Description |
| --------- | ---------- | -------------------- | ----------- |
| Sync1     | c1         |                      |             |
| Sync2     | c1         |                      |             |
| CRC       | u2         | BlockHeader,see4.1.1 |             |
u2
ID
| Length | u2 1byte  |            |     |
| ------ | --------- | ---------- | --- |
| TOW    | u4 0.001s | 4294967295 |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535                                               |     |
| --- | -------- | --------------------------------------------------- | --- |
| PRN | u1       | IDoftheGPSsatellitefromwhichthecoefficientshavebeen |     |
received(see4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| alpha_0 | f4 1s              | verticaldelaycoefficient0 |     |
| ------- | ------------------ | ------------------------- | --- |
| alpha_1 | f4 1s/semi-circle  | verticaldelaycoefficient1 |     |
| alpha_2 | f4 1s/semi-circle2 | verticaldelaycoefficient2 |     |
| alpha_3 | f4 1s/semi-circle3 | verticaldelaycoefficient3 |     |
f4 1s modelperiodcoefficient0
beta_0
f4 1s/semi-circle modelperiodcoefficient1
beta_1
| beta_2  | f4 1s/semi-circle2 | modelperiodcoefficient2 |     |
| ------- | ------------------ | ----------------------- | --- |
| beta_3  | f4 1s/semi-circle3 | modelperiodcoefficient3 |     |
| Padding | u1[..]             | Paddingbytes,see4.1.5   |     |
284

4SBFReference
| GPSUtcNumber: |     | 5894 |     |
| ------------- | --- | ---- | --- |
"OnChange" interval:block generated each time subframe 4, page 18, is re-
ceivedfromaGPSsatellite
TheGPSUtcblockcontainsthedecodedUTCdata. Thesedataareconveyedinsubframes4,
page18ofthesatellitenavigationmessage. RefertoGPSICDforfurtherdetails.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
| Sync2     | c1         |            |             |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |
| ------ | ------------------- | --- | --- |
| ID     | u2                  |     |     |
| Length | u2 1byte            |     |     |
| TOW    | u4 0.001s4294967295 |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week |     |     |
| --- | -------- | --- | --- |
65535
PRN u1 IDoftheGPSsatellitefromwhichtheseUTCparametershavebeenre-
ceived(see4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| A_1 | f4 1s/s | firstordertermofpolynomial |     |
| --- | ------- | -------------------------- | --- |
| A_0 | f8 1s   | constanttermofpolynomial   |     |
u4 1s referencetimeforUTCdata
t_ot
| WN_t | u1 1week | UTCreferenceweeknumber,towhicht_otisreferenced |     |
| ---- | -------- | ---------------------------------------------- | --- |
DEL_t_LS i1 1s Deltatimeduetoleapsecondswhenevertheeffectivitytimeisnotinthe
past
| WN_LSF | u1 1week | Effectivitytimeofleapsecond(week)         |     |
| ------ | -------- | ----------------------------------------- | --- |
| DN     | u1 1day  | Effectivitytimeofleapsecond(day,from1to7) |     |
DEL_t_LSF i1 1s Deltatimeduetoleapsecondswhenevertheeffectivitytimeisinthe
past
u1[..] Paddingbytes,see4.1.5
Padding
285

4SBFReference
| GPSCNavNumber: |     | 4042 |     |     |     |
| -------------- | --- | ---- | --- | --- | --- |
"OnChange" interval:blockgeneratedateachchangeofephemeris,clockor
groupdelayparameters
The GPSCNav block contains the decoded CNAV navigation data for one GPS satellite. The
ephemeris and health parameters are extracted from message types (MT) 10 and 11. The
clockcorrectionandgroupdelaycorrectionparametersareextractedfromMT30.
| Parameter | Type Units | Do-Not-Use           | Description |     |     |
| --------- | ---------- | -------------------- | ----------- | --- | --- |
| Sync1     | c1         |                      |             |     |     |
| Sync2     | c1         |                      |             |     |     |
| CRC       | u2         | BlockHeader,see4.1.1 |             |     |     |
| ID        | u2         |                      |             |     |     |
| Length    | u2 1byte   |                      |             |     |     |
u4 0.001s
| TOW |     | 4294967295 |     |     |     |
| --- | --- | ---------- | --- | --- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535                                                 |     |     |     |
| --- | -------- | ----------------------------------------------------- | --- | --- | --- |
| PRN | u1       | IDoftheGPSsatelliteofwhichtheparametersaregiveninthis |     |     |     |
block(see4.1.9)
u1 Bitfield:
Flags
Bit0: Alert: Setto1ifatleastoneofthemessagetypesof
whichthecontentsisincludedinthisblockhaditsalert
bit(bit38)setto1.Setto0otherwise.
Bit1: IntegrityStatusFlag(bit272ofMT10).
Bit2: L2CPhasing(bit273ofMT10).
Bits3-5:Reserved
Bit6: L2Cused:bitsetifatleastpartofthenavigationdata
hasbeendecodedfromL2C.
Bit7: L5used: bitsetifatleastpartofthenavigationdata
hasbeendecodedfromL5.
| WN  | u2 1week | Weeknumber(WNn | ,13bitsfromMT10) |     |     |
| --- | -------- | -------------- | ---------------- | --- | --- |
Health u1 L1,L2andL5signalhealth(3bitsfromMT10).LSBisL5health.
URA_ED i1 Elevation-Dependant accuracy index (URA , 5 bits from
ED
MT10)
|     | u4 1s | Datapredicttimeofweek(300∗top |     | ,11bitsfromMT10/30) |     |
| --- | ----- | ----------------------------- | --- | ------------------- | --- |
t_op
|     | u4 1s | Ephemerisdatareferencetimeofweek(300∗toe |     | ,11bitsfrom |     |
| --- | ----- | ---------------------------------------- | --- | ----------- | --- |
t_oe
MT10/11)
| A   | f8 1m | Semi-majoraxisatreferencetime(∆A,26bitsfromMT10,plus |     |     |     |
| --- | ----- | ---------------------------------------------------- | --- | --- | --- |
A )
ref
| A_DOT | f8 1m/s | Changerateinsemi-majoraxis(A˙,25bitsfromMT10) |     |     |     |
| ----- | ------- | --------------------------------------------- | --- | --- | --- |
DELTA_N f4 1semi-circle/s Mean motion difference from computed value at reference
time(∆n ,17bitsfromMT10)
0
Rateofmeanmotiondifferencefromcomputedvalue(∆˙n
| DELTA_N_DOT | f4 1semi-circle/s2 |     |     |     | 0 ,23 |
| ----------- | ------------------ | --- | --- | --- | ----- |
bitsfromMT10)
M_0 f8 1semi-circle Meananomalyatreferencetime(M ,33bitsfromMT10)
0−n
| e     | f8              | Eccentricity(en      | ,33bitsfromMT10) |     |     |
| ----- | --------------- | -------------------- | ---------------- | --- | --- |
| omega | f8 1semi-circle | Argumentofperigee(ωn | ,33bitsfromMT10) |     |     |
OMEGA_0 f8 1semi-circle Referencerightascensionangle(Ω ,33bitsfromMT11)
0−n
OMEGADOT f8 1semi-circle/s Rateofrightascension(∆Ω˙,17bitsfromMT11,plusΩ˙ )
ref
i_0 f8 1semi-circle Inclinationangleatreferencetime(i ,33bitsfromMT11)
0−n
IDOT f4 1semi-circle/s Rateofinclinationangle(˙i ,15bitsfromMT11)
0−n
C_is f4 1rad Amplitudeofthesineharmoniccorrectiontermtotheangleof
inclination(C ,16bitsfromMT11)
is−n
C_ic f4 1rad Amplitudeofthecosineharmoniccorrectiontermtotheangle
ofinclination(C ,16bitsfromMT11)
ic−n
286

4SBFReference
C_rs f4 1m Amplitudeofthesineharmoniccorrectiontermtotheorbitra-
dius(Crs−n ,24bitsfromMT11)
C_rc f4 1m Amplitudeofthecosineharmoniccorrectiontermtotheorbit
radius(Crc−n ,24bitsfromMT11)
C_us f4 1rad Amplitudeofthesineharmoniccorrectiontermtotheargu-
mentoflatitude(Cus−n ,21bitsfromMT11)
C_uc f4 1rad Amplitudeofthecosineharmoniccorrectiontermtotheargu-
mentoflatitude(Cuc−n ,21bitsfromMT11)
t_oc u4 1s Clockdatareferencetime(300∗toc ,11bitsfromMT30)
URA_NED0 i1 Non-Elevation-Dependant accuracy index (URA , 5 bits
NED0
fromMT30)
URA_NED1 u1 Non-Elevation-Dependantaccuracychangeindex(URA ,3
NED1
bitsfromMT30)
URA_NED2 u1 Non-Elevation-Dependant accuracy change rate index
(URA ,3bitsfromMT30)
NED2
WN_op u1 1week Weeknumberassociatedwitht_op,modulo256(WNop ,8bits
fromMT30)
a_f2 f4 1s/s2 Clockdriftratecorrectioncoefficient(a ,10bitsfromMT30)
f2−n
a_f1 f4 1s/s Clockdriftcorrectioncoefficient(a ,20bitsfromMT30)
f1−n
a_f0 f8 1s Clockbiascorrectioncoefficient(a ,26bitsfromMT30)
f0−n
T_gd f4 1s −2·1010(6) Groupdelaydifferential(T ,13bitsfromMT30)
GD
ISC_L1CA f4 1s −2·1010(6) GroupdelaydifferentialL1C/A(ISC ,13bitsfromMT30)
L1C/A
ISC_L2C f4 1s −2·1010(6) GroupdelaydifferentialL2C(ISC ,13bitsfromMT30)
L2C
ISC_L5I5 f4 1s −2·1010(6) GroupdelaydifferentialL5I(ISC ,13bitsfromMT30)
L5I5
ISC_L5Q5 f4 1s −2·1010(6) GroupdelaydifferentialL5Q(ISC ,13bitsfromMT30)
L5Q5
Padding u1[..] Paddingbytes,see4.1.5
(6) TheDo-Not-Usevalueisusedwhenthebitstringis"1000000000000".
287

4SBFReference
| 4.2.4         | GLONASS | Decoded        |           | Message   | Blocks           |             |
| ------------- | ------- | -------------- | --------- | --------- | ---------------- | ----------- |
| GLONavNumber: |         | 4004           |           |           |                  |             |
|               |         | interval:block | generated | each time | a new navigation | data set is |
"OnChange"
receivedfromaGLONASSsatellite
TheGLONavblockcontainsthedecodedephemerisdataforoneGLONASSsatellite.
| Parameter | Type | Units Do-Not-Use |     |     | Description |     |
| --------- | ---- | ---------------- | --- | --- | ----------- | --- |
| Sync1     | c1   |                  |     |     |             |     |
c1
Sync2
| CRC    | u2  |                   | BlockHeader,see4.1.1 |     |     |     |
| ------ | --- | ----------------- | -------------------- | --- | --- | --- |
| ID     | u2  |                   |                      |     |     |     |
| Length | u2  | 1byte             |                      |     |     |     |
| TOW    | u4  | 0.001s 4294967295 |                      |     |     |     |
SIStimestamp,see4.1.3
| WNc | u2  | 1week 65535 |     |     |     |     |
| --- | --- | ----------- | --- | --- | --- | --- |
SVID u1 IDoftheGLONASSsatelliteforwhichephemerisisprovidedinthis
block(see4.1.9).
FreqNr u1 FrequencynumberoftheGLONASSsatelliteforwhichephemerisis
providedinthisblock(see4.1.9).
| X   | f8  | 1000m   | x-componentofsatellitepositioninPZ-90 |     |     |     |
| --- | --- | ------- | ------------------------------------- | --- | --- | --- |
| Y   | f8  | 1000m   | y-componentofsatellitepositioninPZ-90 |     |     |     |
| Z   | f8  | 1000m   | z-componentofsatellitepositioninPZ-90 |     |     |     |
| Dx  | f4  | 1000m/s | x-componentofsatellitevelocityinPZ-90 |     |     |     |
| Dy  | f4  | 1000m/s | y-componentofsatellitevelocityinPZ-90 |     |     |     |
|     | f4  | 1000m/s | z-componentofsatellitevelocityinPZ-90 |     |     |     |
Dz
|     | f4  | 1000m/s2 | x-componentofsatelliteaccelerationinPZ-90 |     |     |     |
| --- | --- | -------- | ----------------------------------------- | --- | --- | --- |
Ddx
| Ddy | f4  | 1000m/s2 | y-componentofsatelliteaccelerationinPZ-90 |     |     |     |
| --- | --- | -------- | ----------------------------------------- | --- | --- | --- |
| Ddz | f4  | 1000m/s2 | z-componentofsatelliteaccelerationinPZ-90 |     |     |     |
gamma f4 1Hz/Hz γn (t ):relativedeviationofpredictedcarrierfrequency
b
| tau | f4  | 1s  | τn (t ):timecorrectiontoGLONASStime |     |     |     |
| --- | --- | --- | ----------------------------------- | --- | --- | --- |
b
| dtau | f4  | 1s  | ∆τn :timedifferencebetweenL2andL1sub-band |     |     |     |
| ---- | --- | --- | ----------------------------------------- | --- | --- | --- |
| t_oe | u4  | 1s  | referencetime-of-weekinGPStimeframe       |     |     |     |
WN_toe u2 1week referenceweeknumberinGPStimeframe(modulo1024)
| P1  | u1  | 1minute | timeintervalbetweenadjacentvaluesoft |     |     |     |
| --- | --- | ------- | ------------------------------------ | --- | --- | --- |
b
| P2  | u1  |     | 1-bitodd/evenflagoft |     |     |     |
| --- | --- | --- | -------------------- | --- | --- | --- |
b
| E   | u1  | 1day    | ageofdata                                         |     |     |     |
| --- | --- | ------- | ------------------------------------------------- | --- | --- | --- |
| B   | u1  |         | 3-bithealthflag,satelliteunhealthyifMSBset        |     |     |     |
| tb  | u2  | 1minute | timeofday(centerofvalidityinterval)               |     |     |     |
| M   | u1  |         | 2-bitGLONASS-Msatelliteidentifier(01,otherwise00) |     |     |     |
|     | u1  |         | 2-bitmodeofcomputationoftimeparameters            |     |     |     |
P
| l   | u1  |       | 1-bithealthflag,0=healthy,1=unhealthy |     |     |     |
| --- | --- | ----- | ------------------------------------- | --- | --- | --- |
| P4  | u1  |       | 1-bit’updated’flagofephemerisdata     |     |     |     |
| N_T | u2  | 1day  | currentdaynumberwithin4-yearinterval  |     |     |     |
| F_T | u2  | 0.01m | predicteduserrangeaccuracyattimet     |     |     |     |
b
C u1 255 1-bithealthCnflagfromthealmanac.Thisfieldissettothelast’Cn’
Rev1 flagreceivedfromthealmanac.Ifno’Cn’flaghasbeenreceivedyet,
itissettoitsdo-not-usevalue.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- |
288

4SBFReference
| GLOAlmNumber: |     | 4005 |     |     |     |
| ------------- | --- | ---- | --- | --- | --- |
"OnChange" interval:blockgeneratedeachtimeanewalmanacdatasetisre-
ceivedfromaGLONASSsatellite
TheGLOAlmblockcontainsthedecodednavigationdataforoneGLONASSsatellite.
| Parameter | Type Units | Do-Not-Use           | Description |     |     |
| --------- | ---------- | -------------------- | ----------- | --- | --- |
| Sync1     | c1         |                      |             |     |     |
| Sync2     | c1         |                      |             |     |     |
| CRC       | u2         | BlockHeader,see4.1.1 |             |     |     |
| ID        | u2         |                      |             |     |     |
| Length    | u2 1byte   |                      |             |     |     |
| TOW       | u4 0.001s  | 4294967295           |             |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |
| --- | -------- | ----- | --- | --- | --- |
u1 IDoftheGLONASSsatelliteforwhichalmanacisprovidedin
SVID
thisblock(see4.1.9).
FreqNr u1 Frequency number of the GLONASS satellite for which al-
manacisprovidedinthisblock(see4.1.9).
|     |     | This number | corresponds | to the HA parameter | in the |
| --- | --- | ----------- | ----------- | ------------------- | ------ |
n
GLONASSICD.
| epsilon | f4  | ϵA:orbiteccentricity |     |     |     |
| ------- | --- | -------------------- | --- | --- | --- |
n
| t_oa    | u4 1s           | Referencetime-of-weekinGPStimeframe |     |     |     |
| ------- | --------------- | ----------------------------------- | --- | --- | --- |
| Delta_i | f4 1semi-circle | ∆iA:correctiontoinclination         |     |     |     |
n
| lambda | f4 1semi-circle | λA:Longitudeoffirstascendingnode |     |     |     |
| ------ | --------------- | -------------------------------- | --- | --- | --- |
n
| t_ln | f4 1s | tA :timeoffirstascendingnodepassage |     |     |     |
| ---- | ----- | ----------------------------------- | --- | --- | --- |
λn
| omega | f4 1semi-circle | ωA:argumentofperigee |     |     |     |
| ----- | --------------- | -------------------- | --- | --- | --- |
n
Delta_T f4 1s/orbit-period ∆TA:correctiontomeanDraconianperiod
n
dDelta_T f4 1s/orbit-period2 d∆TA:rateofchangecorrectiontomeanDraconianperiod
n
| tau | f4 1s | τA:coarsecorrectiontosatellitetime |     |     |     |
| --- | ----- | ---------------------------------- | --- | --- | --- |
n
| WN_a | u1 1week | ReferenceweekinGPStimeframe(modulo256) |     |     |     |
| ---- | -------- | -------------------------------------- | --- | --- | --- |
u1 C A:1-bitgeneralhealthflag(1indicateshealthy)
C n
| N   | u2 1day | NA:calendardaynumberwithin4yearperiod |     |     |     |
| --- | ------- | ------------------------------------- | --- | --- | --- |
| M   | u1      | M A:2-bitGLONASS-Msatelliteidentifier |     |     |     |
n
| N_4 | u1  | N :4yearintervalnumber,startingfrom1996 |     |     |     |
| --- | --- | --------------------------------------- | --- | --- | --- |
4
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
289

4SBFReference
| GLOTimeNumber: |     | 4036 |     |
| -------------- | --- | ---- | --- |
"OnChange" interval:block generated at the end of each GLONASS super-
frame,i.e. every2.5minutes.
TheGLOTimeblockcontainsthedecodednon-immediatedatarelatedtothedifferencebe-
tweenGLONASSandGPS,UTCandUT1timescales.
| Parameter | Type Units | Do-Not-Use           | Description |
| --------- | ---------- | -------------------- | ----------- |
| Sync1     | c1         |                      |             |
| Sync2     | c1         |                      |             |
| CRC       | u2         | BlockHeader,see4.1.1 |             |
| ID        | u2         |                      |             |
| Length    | u2 1byte   |                      |             |
u4 0.001s
| TOW |     | 4294967295 |     |
| --- | --- | ---------- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
SVID u1 IDoftheGLONASSsatellitefromwhichthedatainthisblockhasbeen
decoded(see4.1.9).
u1 FrequencynumberoftheGLONASSsatellitefromwhichthedatain
FreqNr
thisblockhasbeendecoded(see4.1.9).
| N_4     | u1         | 4yearintervalnumber,startingfrom1996 |     |
| ------- | ---------- | ------------------------------------ | --- |
| KP      | u1         | notificationofleapsecond             |     |
| N       | u2 1day    | calendardaynumberwithin4yearperiod   |     |
| tau_GPS | f4 1·109ns | differencewithrespecttoGPStime       |     |
| tau_c   | f8 1·109ns | GLONASStimescalecorrectiontoUTC(SU)  |     |
| B1      | f4 1s      | differencebetweenUT1andUTC(SU)       |     |
| B2      | f4 1s/msd  | dailychangeofB1                      |     |
| Padding | u1[..]     | Paddingbytes,see4.1.5                |     |
290

4SBFReference
| 4.2.5         | Galileo | Decoded |      | Message | Blocks |
| ------------- | ------- | ------- | ---- | ------- | ------ |
| GALNavNumber: |         |         | 4002 |         |        |
interval:outputeachtimeanewnavigationdatabatchisdecoded.
"OnChange"
TheGalNavblockcontainsthefollowingdecodednavigationdataforoneGalileosatellite:
• orbitalelementsandclockcorrections
• health,Signal-In-SpaceAccuracy(SISA)indexesandBroadcastGroupDelays(BGDs)for
eachcarrierorcarriercombinations.
Theinterpretationoftheclockcorrectionparameters(t_oc,a_f0,a_f1,a_f2)dependson
thevalueoftheSourcefield:
SourceMessagetypeApplicableClockModel
|     |     | 2 I/NAV  |     | (L1,E5b) |     |
| --- | --- | -------- | --- | -------- | --- |
|     |     | 16 F/NAV |     | (L1,E5a) |     |
IfthereceiverisdecodingboththeI/NAVandtheF/NAVdatastream,itwilloutputaGalNav
block for the I/NAV stream, containing the (L1, E5b) clock model, and a different GalNav
blockfortheF/NAVstream,containingthe(L1,E5a)clockmodel.
Depending on the message type being decoded, some health, SISA or BGD values may
not be available (in that case they are set to their respective Do-Not-Use values). The
followinghealth,SISAandBGDvaluesareguaranteedtobeavailableforagivenvalueofthe
Sourcefield:
| Source | Health,SISAandBGDavailability |     |     |     |     |
| ------ | ----------------------------- | --- | --- | --- | --- |
2(I/NAV) AtleastL1-B ,L1-B ,E5b ,E5b ,SISA_L1E5bandBGD_L1E5bareavailable
|                     |     | DVS  | HS                                  | DVS HS |     |
| ------------------- | --- | ---- | ----------------------------------- | ------ | --- |
| 16(F/NAV)AtleastE5a |     | ,E5a | ,SISA_L1E5aandBGD_L1E5aareavailable |        |     |
DVS HS
TheIODNavfieldidentifiestheissueofdata. Allorbitalelements,clockparametersandSISA
values in the block are guaranteed to refer to the same data batch identified by IODNav.
The fields Health_OSSOL, BGD_L1E5a, BGD_L1E5b and CNAVenc are not covered by the
issueofdata,andtheblocksimplycontainsthelatestreceivedvalue.
Please refer to the Galileo Signal-In-Space ICD for the interpretation and usage of the
parameterscontainedinthisSBFblock.
| Parameter | Type | Units | Do-Not-Use |     | Description |
| --------- | ---- | ----- | ---------- | --- | ----------- |
| Sync1     | c1   |       |            |     |             |
| Sync2     | c1   |       |            |     |             |
BlockHeader,see4.1.1
| CRC    | u2  |        |            |     |     |
| ------ | --- | ------ | ---------- | --- | --- |
| ID     | u2  |        |            |     |     |
| Length | u2  | 1byte  |            |     |     |
| TOW    | u4  | 0.001s | 4294967295 |     |     |
SIStimestamp,see4.1.3
| WNc | u2  | 1week |     |     |     |
| --- | --- | ----- | --- | --- | --- |
65535
| SVID | u1  |     |     | SVIDoftheGalileosatellite(see4.1.9) |     |
| ---- | --- | --- | --- | ----------------------------------- | --- |
Source u1 Seetableabove: thisfieldindicateshowtointerprettheclock
correctionparameters.
291

4SBFReference
| SQRT_A | f8 1m1/2        | Squarerootofthesemi-majoraxis   |     |     |
| ------ | --------------- | ------------------------------- | --- | --- |
| M_0    | f8 1semi-circle | Meananomalyatreferencetime      |     |     |
| e      | f8              | Eccentricity                    |     |     |
| i_0    | f8 1semi-circle | Inclinationangleatreferencetime |     |     |
| omega  | f8 1semi-circle | Argumentofperigee               |     |     |
f8 1semi-circle Longitudeofascendingnodeoforbitplaneatweeklyepoch
OMEGA_0
f4 1semi-circle/s Rateofrightascension
OMEGADOT
| IDOT | f4 1semi-circle/s | Rateofinclinationangle |     |     |
| ---- | ----------------- | ---------------------- | --- | --- |
DEL_N f4 1semi-circle/s Meanmotiondifferencefromcomputedvalue
C_uc f4 1rad Amplitudeofthecosineharmoniccorrectiontermtotheargu-
mentoflatitude
C_us f4 1rad Amplitudeofthesineharmoniccorrectiontermtotheargument
oflatitude
C_rc f4 1m Amplitudeofthecosineharmoniccorrectiontermtotheorbit
radius
f4 1m Amplitudeofthesineharmoniccorrectiontermtotheorbitra-
C_rs
dius
C_ic f4 1rad Amplitudeofthesineharmoniccorrectiontermtotheangleof
inclination
C_is f4 1rad Amplitudeofthecosineharmoniccorrectiontermtotheangle
ofinclination
| t_oe | u4 1s | Referencetime,ephemeris |     |     |
| ---- | ----- | ----------------------- | --- | --- |
t_oc u4 1s Referencetime,clock. TheSourcefieldindicateswhichclock
modelt_ocrefersto.
a_f2 f4 1s/s2 SVclockaging. TheSourcefieldindicateswhichclockmodel
a_f2refersto.
a_f1 f4 1s/s SV clock drift. The Source field indicates which clock model
a_f1refersto.
a_f0 f8 1s SV clock bias. The Source field indicates which clock model
a_f0refersto.
WNt_oe u2 1week WNassociatedwitht_oe,inGPStimeframe,modulo4096
WNt_oc u2 1week WNassociatedwitht_oc,inGPStimeframe,modulo4096
| IODnav | u2  | Issueofdata,navigation(10bits) |     |     |
| ------ | --- | ------------------------------ | --- | --- |
Health_OSSOL u2 BitfieldindicatingthelastreceivedHealthStatus(HS)andData
ValidityStatus(DVS)oftheE5a,E5bandL1-Bsignals:
|     |     | Bit0: Ifset, | bits1to3arevalid, | otherwisetheymustbe |
| --- | --- | ------------ | ----------------- | ------------------- |
ignored.
Bit1: 1-bitL1-B
DVS
Bits2-3: 2-bitL1-B
HS
|     |     | Bit4: Ifset, | bits5to7arevalid, | otherwisetheymustbe |
| --- | --- | ------------ | ----------------- | ------------------- |
ignored.
Bit5: 1-bitE5b
DVS
Bits6-7: 2-bitE5b HS
Bit8: Ifset,bits9to11arevalid,otherwisetheymustbe
ignored.
Bit9: 1-bitE5a
DVS
Bits10-11:2-bitE5a
HS
Bits12-15:Reserved
| Health_PRS  | u1  | Reserved                                 |     |     |
| ----------- | --- | ---------------------------------------- | --- | --- |
| SISA_L1E5a  | u1  | 255 Signal-In-SpaceAccuracyIndex(L1,E5a) |     |     |
| SISA_L1E5b  | u1  | 255 Signal-In-SpaceAccuracyIndex(L1,E5b) |     |     |
| SISA_L1AE6A | u1  | 255 Reserved                             |     |     |
BGD_L1E5a f4 1s −2·1010 Lastreceivedbroadcastgroupdelay(L1,E5a)
BGD_L1E5b f4 1s −2·1010 Lastreceivedbroadcastgroupdelay(L1,E5b)
|     | f4 1s | −2·1010 Reserved |     |     |
| --- | ----- | ---------------- | --- | --- |
BGD_L1AE6A
292

4SBFReference
| CNAVenc | u1  | 255 2-bitC/NAVencryptionstatus: |
| ------- | --- | ------------------------------- |
Bit0: BitsetifE6Bisunencrypted
Bit1: BitsetifE6Cisunencrypted
Bits2-7: Reserved
| Padding | u1[..] | Paddingbytes,see4.1.5 |
| ------- | ------ | --------------------- |
293

4SBFReference
| GALAlmNumber: |     | 4003 |     |     |     |
| ------------- | --- | ---- | --- | --- | --- |
"OnChange" interval:output each time a new almanac set is received for a
satellite.
TheGalAlmblockcontainsthedecodedalmanacdataforoneGalileosatellite.
| Parameter | Type Units | Do-Not-Use | Description |     |     |
| --------- | ---------- | ---------- | ----------- | --- | --- |
| Sync1     | c1         |            |             |     |     |
| Sync2     | c1         |            |             |     |     |
u2 BlockHeader,see4.1.1
CRC
| ID     | u2       |     |     |     |     |
| ------ | -------- | --- | --- | --- | --- |
| Length | u2 1byte |     |     |     |     |
u4 0.001s
| TOW |     | 4294967295 |     |     |     |
| --- | --- | ---------- | --- | --- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |
| --- | -------- | ----- | --- | --- | --- |
SVID u1 SVIDoftheGalileosatellitefromwhichthesealmanacparame-
tershavebeenreceived(see4.1.9)
| Source | u1  | SeecorrespondingfieldintheGalNavblock. |                |                |                  |
| ------ | --- | -------------------------------------- | -------------- | -------------- | ---------------- |
|        |     | Source can                             | take the value | 18 to indicate | that the almanac |
datacontainedinthisblockhasbeenmergedfromINAVand
FNAVpages.
| e    | f4    | Eccentricity               |     |     |     |
| ---- | ----- | -------------------------- | --- | --- | --- |
| t_oa | u4 1s | almanacreferencetimeofweek |     |     |     |
delta_i f4 1semi-circle Inclinationangleatreferencetime,relativetonominal
| OMEGADOT | f4 1semi-circle/s | Rateofrightascension |     |     |     |
| -------- | ----------------- | -------------------- | --- | --- | --- |
f4 1m1/2 Squarerootofthesemi-majoraxis,relativetonominal
SQRT_A
f4 1semi-circle Longitudeofascendingnodeoforbitplaneatweeklyepoch
OMEGA_0
| omega | f4 1semi-circle | Argumentofperigee          |     |     |     |
| ----- | --------------- | -------------------------- | --- | --- | --- |
| M_0   | f4 1semi-circle | Meananomalyatreferencetime |     |     |     |
| a_f1  | f4 1s/s         | SVclockdrift               |     |     |     |
| a_f0  | f4 1s           | SVclockbias                |     |     |     |
| WN_a  | u1 1week        | 2-bitalmanacreferenceweek  |     |     |     |
u1 SVIDoftheGalileosatelliteofwhichthealmanacparametersare
SVID_A
providedinthisblock(see4.1.9fortheSVIDnumberingconven-
tion).
health u2 Bitfieldindicatingthehealthstatus(HS)oftheE5a,E5bandL1-B
signals:
Bit0: Ifset,bits1and2arevalid,otherwisetheymustbe
ignored.
Bits1-2: 2-bitL1-B
HS
Bit3: Ifset,bits4and5arevalid,otherwisetheymustbe
ignored.
Bits4-5: 2-bitE5b HS
Bit6: Ifset,bits7and8arevalid,otherwisetheymustbe
ignored.
Bits7-8: 2-bitE5a
HS
Bit9: Notapplicable
Bits10-11:Notapplicable
Bit12: Notapplicable
Bits13-14:Notapplicable
Bit15: Reserved
| IODa    | u1     | 4-bitIssueofDataforthealmanac. |     |     |     |
| ------- | ------ | ------------------------------ | --- | --- | --- |
| Padding | u1[..] | Paddingbytes,see4.1.5          |     |     |     |
294

4SBFReference
GALIonNumber: 4030
"OnChange" interval:output each time the ionospheric parameters are re-
ceivedfromaGalileosatellite.
The GalIon block contains the decoded ionosphere model parameters of the Galileo sys-
tem.
| Parameter | Type Units | Do-Not-Use | Description |     |     |
| --------- | ---------- | ---------- | ----------- | --- | --- |
| Sync1     | c1         |            |             |     |     |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |     |     |
| --- | --- | -------------------- | --- | --- | --- |
| ID  | u2  |                      |     |     |     |
u2 1byte
Length
| TOW | u4 0.001s | 4294967295 |     |     |     |
| --- | --------- | ---------- | --- | --- | --- |
SIStimestamp,see4.1.3
| WNc  | u2 1week | 65535                                         |     |     |     |
| ---- | -------- | --------------------------------------------- | --- | --- | --- |
| SVID | u1       | SVIDoftheGalileosatellitefromwhichtheseparam- |     |     |     |
etershavebeenreceived(see4.1.9)
| Source | u1  | Message | type from which | the data has been | de- |
| ------ | --- | ------- | --------------- | ----------------- | --- |
coded:
2: I/NAV
16: F/NAV
f4 1·10−22W/(m2Hz) Effectiveionizationlevel,a
| a_i0 |                        |                            | i0  |     |     |
| ---- | ---------------------- | -------------------------- | --- | --- | --- |
| a_i1 | f4 1·10−22W/(m2Hz)/deg | Effectiveionizationlevel,a |     |     |     |
i1
| a_i2 | f4 1·10−22W/(m2Hz)/deg2 | Effectiveionizationlevel,a |     |     |     |
| ---- | ----------------------- | -------------------------- | --- | --- | --- |
i2
StormFlags u1 Bitfieldcontainingthefiveionosphericstormflags:
Bit0: SF5
Bit1: SF4
Bit2: SF3
Bit3: SF2
Bit4: SF1
Bits5-7:Reserved
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
295

4SBFReference
| GALUtcNumber: |     | 4031 |     |
| ------------- | --- | ---- | --- |
"OnChange" interval:outputeachtimetheUTCoffsetparametersarereceived
fromaGalileosatellite.
TheGalUtcblockcontainsthedecodedUTCparameterinformation.
| Parameter | Type Units          | Do-Not-Use           | Description |
| --------- | ------------------- | -------------------- | ----------- |
| Sync1     | c1                  |                      |             |
| Sync2     | c1                  |                      |             |
| CRC       | u2                  | BlockHeader,see4.1.1 |             |
| ID        | u2                  |                      |             |
| Length    | u2 1byte            |                      |             |
| TOW       | u4 0.001s4294967295 |                      |             |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
u1 SVIDoftheGalileosatellitefromwhichtheseparametershavebeenre-
SVID
ceived(see4.1.9)
| Source | u1  | Messagetypefromwhichthedatahasbeendecoded: |     |
| ------ | --- | ------------------------------------------ | --- |
2: I/NAV
16: F/NAV
|     | f4 1s/s | −2·1010 firstordertermofpolynomial |     |
| --- | ------- | ---------------------------------- | --- |
A_1
| A_0  | f8 1s | −2·1010 constanttermofpolynomial |     |
| ---- | ----- | -------------------------------- | --- |
| t_ot | u4 1s | referencetimeofweekforUTCdata    |     |
WN_ot u1 1week UTCreferenceweeknumber,towhicht_otisreferenced
DEL_t_LS i1 1s Deltatimeduetoleapsecondswhenevertheeffectivitytimeisnotinthe
past
u1 1week Effectivitytimeofleapsecond(week)
WN_LSF
u1 1day Effectivitytimeofleapsecond(day,from1to7)
DN
DEL_t_LSF i1 1s Deltatimeduetoleapsecondswhenevertheeffectivitytimeisinthe
past
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
296

4SBFReference
| GALGstGpsNumber: |     | 4032 |     |
| ---------------- | --- | ---- | --- |
"OnChange" interval:output each time valid GST-GPS offset parameters
arereceivedfromaGalileosatellite.
ThisblockcontainsthedecodedGPStoGalileoSystemTimeoffsetparameters. Thisblockis
onlyoutputiftheseparametersarevalidinthenavigationpage(i.e. iftheyarenotsetto"all
ones").
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |
| --- | --- | -------------------- | --- |
| ID  | u2  |                      |     |
u2 1byte
Length
| TOW | u4 0.001s | 4294967295 |     |
| --- | --------- | ---------- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
SVID u1 SVIDoftheGalileosatellitefromwhichtheseparametershavebeen
received(see4.1.9)
| Source | u1  | Messagetypefromwhichthedatahasbeendecoded: |     |
| ------ | --- | ------------------------------------------ | --- |
2: I/NAV
16: F/NAV
| A_1G    | f4 1·109ns/s | Rateofchangeoftheoffset   |     |
| ------- | ------------ | ------------------------- | --- |
| A_0G    | f4 1·109ns   | Constanttermoftheoffset   |     |
| t_oG    | u4 1s        | Referencetimeofweek       |     |
| WN_oG   | u1 1week     | 6-bitreferenceweeknumber. |     |
| Padding | u1[..]       | Paddingbytes,see4.1.5     |     |
297

4SBFReference
GALSARRLMNumber: 4034
"OnChange" interval:generated each time a SAR RLM message is de-
coded.
ThisblockcontainsadecodedGalileosearch-and-rescue(SAR)returnlinkmessage(RLM).
| Parameter | Type Units          | Do-Not-Use           |     | Description |     |     |
| --------- | ------------------- | -------------------- | --- | ----------- | --- | --- |
| Sync1     | c1                  |                      |     |             |     |     |
| Sync2     | c1                  |                      |     |             |     |     |
| CRC       | u2                  | BlockHeader,see4.1.1 |     |             |     |     |
| ID        | u2                  |                      |     |             |     |     |
| Length    | u2 1byte            |                      |     |             |     |     |
| TOW       | u4 0.001s4294967295 |                      |     |             |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |     |
| --- | -------- | ----- | --- | --- | --- | --- |
u1 SVIDoftheGalileosatellitefromwhichthisRLMhasbeenreceived.
SVID
| Source | u1  | Messagetypefromwhichthedatahasbeendecoded: |     |     |     |     |
| ------ | --- | ------------------------------------------ | --- | --- | --- | --- |
2: I/NAV
16: F/NAV
|     | u1  | LengthoftheRLMmessageinbits. |     | RLMLengthcanbeeither80fora |     |     |
| --- | --- | ---------------------------- | --- | -------------------------- | --- | --- |
RLMLength
shortmessageor160foralongmessage.
Reserved u1[3] Reservedforfutureuse,tobeignoredbydecodingsoftware
RLMBits u4[N] BitsintheRLMmessage,withthefirstbitbeingtheMSBofRLMBits[0].
|     |     | N is 3 for | a short message | (i.e. if RLMLength | is 80), and | 5 for a |
| --- | --- | ---------- | --------------- | ------------------ | ----------- | ------- |
longmessage(i.e.ifRLMLengthis160).
|     |     | The 16 unused | bits of a short | message | are set to 0. | These bits |
| --- | --- | ------------- | --------------- | ------- | ------------- | ---------- |
correspondtothe16LSBsofRLMBits[2].
u1[..] Paddingbytes,see4.1.5
Padding
298

4SBFReference
| 4.2.6         | BeiDou | Decoded        |      | Message   |           | Blocks           |             |
| ------------- | ------ | -------------- | ---- | --------- | --------- | ---------------- | ----------- |
| BDSNavNumber: |        |                | 4081 |           |           |                  |             |
|               |        | interval:block |      | generated | each time | a new navigation | data set is |
"OnChange"
receivedfromaBeiDousatellite
TheBDSNavblockcontainsthedecodednavigationdataforoneBeiDousatellite,asreceived
fromtheD1orD2navmessage.
| Parameter | Type | Units | Do-Not-Use |     |     | Description |     |
| --------- | ---- | ----- | ---------- | --- | --- | ----------- | --- |
c1
Sync1
| Sync2 | c1  |     |     |                      |     |     |     |
| ----- | --- | --- | --- | -------------------- | --- | --- | --- |
| CRC   | u2  |     |     | BlockHeader,see4.1.1 |     |     |     |
u2
ID
| Length | u2  | 1byte  |            |     |     |     |     |
| ------ | --- | ------ | ---------- | --- | --- | --- | --- |
| TOW    | u4  | 0.001s | 4294967295 |     |     |     |     |
SIStimestamp,see4.1.3
|     | u2  | 1week |       |     |     |     |     |
| --- | --- | ----- | ----- | --- | --- | --- | --- |
| WNc |     |       | 65535 |     |     |     |     |
PRN u1 IDoftheBeiDousatelliteofwhichtheephemerisisgiveninthis
block(see4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
WN u2 1week BeiDouweeknumberasreceivedfromthenavigationmessage
(from0to8191)
|     | u1  |     |     | Userrangeaccuracyindex(4-bitvalue) |     |     |     |
| --- | --- | --- | --- | ---------------------------------- | --- | --- | --- |
URA
|     | u1  |     |     | 1-bitautonomoushealth |     |     |     |
| --- | --- | --- | --- | --------------------- | --- | --- | --- |
SatH1
| IODC      | u1  |     |     | Ageofdata,clock(5bits)               |     |     |     |
| --------- | --- | --- | --- | ------------------------------------ | --- | --- | --- |
| IODE      | u1  |     |     | Ageofdata,ephemeris(5bits)           |     |     |     |
| Reserved2 | u2  |     |     | unused,tobeignoredbydecodingsoftware |     |     |     |
| T_GD1     | f4  | 1s  |     | B1Iequipmentgroupdelaydifferential   |     |     |     |
T_GD2 f4 1s −2·1010 B2Iequipmentgroupdelaydifferential(settotheDo-Not-Use
valuewhenunknown)
|     | u4  | 1s  |     | clockdatareferencetime,inBeiDousystemtime(laggingGPS |     |     |     |
| --- | --- | --- | --- | ---------------------------------------------------- | --- | --- | --- |
t_oc
timeby14seconds).
| a_f2 | f4  | 1s/s2 |     | SVclockaging |     |     |     |
| ---- | --- | ----- | --- | ------------ | --- | --- | --- |
| a_f1 | f4  | 1s/s  |     | SVclockdrift |     |     |     |
| a_f0 | f4  | 1s    |     | SVclockbias  |     |     |     |
C_rs f4 1m Amplitudeofthesineharmoniccorrectiontermtotheorbitra-
dius
DEL_N f4 1semi-circle/s Meanmotiondifferencefromcomputedvalue
| M_0 | f8  | 1semi-circle |     | Meananomalyatreferencetime |     |     |     |
| --- | --- | ------------ | --- | -------------------------- | --- | --- | --- |
C_uc f4 1rad Amplitudeofthecosineharmoniccorrectiontermtotheargu-
mentoflatitude
| e   | f8  |     |     | Eccentricity |     |     |     |
| --- | --- | --- | --- | ------------ | --- | --- | --- |
C_us f4 1rad Amplitudeofthesineharmoniccorrectiontermtotheargument
oflatitude
1m1/2
| SQRT_A | f8  |     |     | Squarerootofthesemi-majoraxis |     |     |     |
| ------ | --- | --- | --- | ----------------------------- | --- | --- | --- |
t_oe u4 1s Referencetimeephemeris,inBeiDousystemtime(laggingGPS
timeby14seconds).
|     | f4  | 1rad |     | Amplitudeofthecosineharmoniccorrectiontermtotheangle |     |     |     |
| --- | --- | ---- | --- | ---------------------------------------------------- | --- | --- | --- |
C_ic
ofinclination
OMEGA_0 f8 1semi-circle Longitudeofascendingnodeoforbitplaneatweeklyepoch
C_is f4 1rad Amplitudeofthesineharmoniccorrectiontermtotheangleof
inclination
| i_0 | f8  | 1semi-circle |     | Inclinationangleatreferencetime |     |     |     |
| --- | --- | ------------ | --- | ------------------------------- | --- | --- | --- |
299

4SBFReference
C_rc f4 1m Amplitudeofthecosineharmoniccorrectiontermtotheorbit
radius
|     | f8 1semi-circle | Argumentofperigee |
| --- | --------------- | ----------------- |
omega
| OMEGADOT | f4 1semi-circle/s | Rateofrightascension   |
| -------- | ----------------- | ---------------------- |
| IDOT     | f4 1semi-circle/s | Rateofinclinationangle |
WNt_oc u2 1week BeiDouweeknumberassociatedwitht_oc,modulo8192.Note
thatthisvaluerelatestotheBeiDousystemtime.
WNt_oe u2 1week BeiDouweeknumberassociatedwitht_oe,modulo8192.Note
thatthisvaluesrelatestotheBeiDousystemtime.
| Padding | u1[..] | Paddingbytes,see4.1.5 |
| ------- | ------ | --------------------- |
300

4SBFReference
| BDSAlmNumber: |     | 4119 |     |
| ------------- | --- | ---- | --- |
"OnChange" interval:blockgeneratedeachtimeanewalmanacdatasetisre-
ceivedfromaBeiDousatellite
TheBDSAlmblockcontainsthedecodedalmanacdataforoneBeiDousatellite.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
| Sync2     | c1         |            |             |
u2 BlockHeader,see4.1.1
CRC
| ID     | u2       |     |     |
| ------ | -------- | --- | --- |
| Length | u2 1byte |     |     |
u4 0.001s
| TOW |     | 4294967295 |     |
| --- | --- | ---------- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535                                                |     |
| --- | -------- | ---------------------------------------------------- | --- |
| PRN | u1       | IDoftheBeiDousatelliteofwhichthealmanacisgiveninthis |     |
block(see4.1.9)
| WN_a   | u1 1week        | Almanacweeknumber             |     |
| ------ | --------------- | ----------------------------- | --- |
| t_oa   | u4 1s           | Almanacreferencetime          |     |
| SQRT_A | f4 1m1/2        | Squarerootofthesemi-majoraxis |     |
| e      | f4              | Eccentricity                  |     |
| omega  | f4 1semi-circle | Argumentofperigee             |     |
| M_0    | f4 1semi-circle | Meananomalyatreferencetime    |     |
OMEGA_0 f4 1semi-circle Longitudeofascendingnodeoforbitalplanecomputedaccord-
ingtoreferencetime
f4 1semi-circle/s Rateofrightascension
OMEGADOT
f4 1semi-circle Correctionoforbitreferenceinclinationatreferencetime
delta_i
| a_f0   | f4 1s   | Satelliteclockbias                |     |
| ------ | ------- | --------------------------------- | --- |
| a_f1   | f4 1s/s | Satelliteclockdrift               |     |
| Health | u2      | Satellitehealthinformation(9bits) |     |
u1[2] Reservedforfutureuse,tobeignoredbydecodingsoftware
Reserved
u1[..] Paddingbytes,see4.1.5
Padding
301

4SBFReference
| BDSIonNumber: |     | 4120 |     |
| ------------- | --- | ---- | --- |
"OnChange" interval:output each time the ionospheric parameters are re-
ceivedfromaBeiDousatellite
The BDSIon block contains the BeiDou ionosphere data (the Klobuchar coefficients), as re-
ceivedfromtheD1orD2navmessage.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
| Sync2     | c1         |            |             |
BlockHeader,see4.1.1
| CRC    | u2        |            |     |
| ------ | --------- | ---------- | --- |
| ID     | u2        |            |     |
| Length | u2 1byte  |            |     |
| TOW    | u4 0.001s | 4294967295 |     |
SIStimestamp,see4.1.3
| WNc | u2 1week |     |     |
| --- | -------- | --- | --- |
65535
PRN u1 IDoftheBeiDousatellitefromwhichthecoefficientshavebeen
received(see4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| alpha_0 | f4 1s             | verticaldelaycoefficient0 |     |
| ------- | ----------------- | ------------------------- | --- |
| alpha_1 | f4 1s/semi-circle | verticaldelaycoefficient1 |     |
f4 1s/semi-circle2 verticaldelaycoefficient2
alpha_2
| alpha_3 | f4 1s/semi-circle3 | verticaldelaycoefficient3 |     |
| ------- | ------------------ | ------------------------- | --- |
| beta_0  | f4 1s              | modelperiodcoefficient0   |     |
| beta_1  | f4 1s/semi-circle  | modelperiodcoefficient1   |     |
| beta_2  | f4 1s/semi-circle2 | modelperiodcoefficient2   |     |
| beta_3  | f4 1s/semi-circle3 | modelperiodcoefficient3   |     |
| Padding | u1[..]             | Paddingbytes,see4.1.5     |     |
302

4SBFReference
| BDSUtcNumber: |     | 4121 |     |
| ------------- | --- | ---- | --- |
"OnChange" interval:outputeachtimetheUTCoffsetparametersarereceived
fromaBeiDousatellite
TheBDSUtcblockcontainstheBeiDouUTCdata,asreceivedfromtheD1orD2navmessage.
Note that BDT (BeiDou time) started on January 1st, 2006 (GPS week 1356). Therefore
the delta time between BDT and UTC due to leap seconds is 14 less than the value in
GPSUtc.
| Parameter | Type Units          | Do-Not-Use           | Description |
| --------- | ------------------- | -------------------- | ----------- |
| Sync1     | c1                  |                      |             |
| Sync2     | c1                  |                      |             |
| CRC       | u2                  | BlockHeader,see4.1.1 |             |
| ID        | u2                  |                      |             |
| Length    | u2 1byte            |                      |             |
| TOW       | u4 0.001s4294967295 |                      |             |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
PRN u1 IDoftheBeiDousatellitefromwhichthecoefficientshavebeenreceived
(see4.1.9)
u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
Reserved
| A_1 | f4 1s/s | firstordertermofpolynomial |     |
| --- | ------- | -------------------------- | --- |
| A_0 | f8 1s   | constanttermofpolynomial   |     |
DEL_t_LS i1 1s Deltatimeduetoleapsecondswhenevertheeffectivitytimeisnotinthe
past
| WN_LSF | u1 1week | Effectivitytimeofleapsecond(week)         |     |
| ------ | -------- | ----------------------------------------- | --- |
| DN     | u1 1day  | Effectivitytimeofleapsecond(day,from0to6) |     |
DEL_t_LSF i1 1s Deltatimeduetoleapsecondswhenevertheeffectivitytimeisinthe
past
u1[..] Paddingbytes,see4.1.5
Padding
303

4SBFReference
| 4.2.7         | QZSS | Decoded        | Message |                | Blocks                |             |
| ------------- | ---- | -------------- | ------- | -------------- | --------------------- | ----------- |
| QZSNavNumber: |      |                | 4095    |                |                       |             |
|               |      | interval:block |         | generated each | time a new navigation | data set is |
"OnChange"
receivedfromaQZSSsatellite
TheQZSNavblockcontainsthedecodednavigationdataforoneQZSSsatellite. Thedatais
decodedfromthenavigationmessagetransmittedbytheL1C/AorL1C/Bsignal. Refertothe
QZSSICDforfurtherdetails.
| Parameter | Type | Units  | Do-Not-Use |                      | Description |     |
| --------- | ---- | ------ | ---------- | -------------------- | ----------- | --- |
| Sync1     | c1   |        |            |                      |             |     |
| Sync2     | c1   |        |            |                      |             |     |
| CRC       | u2   |        |            | BlockHeader,see4.1.1 |             |     |
| ID        | u2   |        |            |                      |             |     |
| Length    | u2   | 1byte  |            |                      |             |     |
|           | u4   | 0.001s |            |                      |             |     |
| TOW       |      |        | 4294967295 |                      |             |     |
SIStimestamp,see4.1.3
| WNc | u2  | 1week | 65535 |                                                      |     |     |
| --- | --- | ----- | ----- | ---------------------------------------------------- | --- | --- |
| PRN | u1  |       |       | IDoftheQZSSsatelliteofwhichtheephemerisisgiveninthis |     |     |
block(see4.1.9)
|     | u1  |     |     | Reservedforfutureuse,tobeignoredbydecodingsoftware |     |     |
| --- | --- | --- | --- | -------------------------------------------------- | --- | --- |
Reserved
|     | u2  | 1week |       | Weeknumber(10bitsfromsubframe1,word3) |     |     |
| --- | --- | ----- | ----- | ------------------------------------- | --- | --- |
| WN  |     |       | 65535 |                                       |     |     |
CAorPonL2 u1 Code(s)onL2channel(2bitsfromsubframe1,word3).Always
2forQZSSsatellites.
| URA    | u1  |     |     | UserRangeaccuracyindex(4bitsfromsubframe1word3)    |     |     |
| ------ | --- | --- | --- | -------------------------------------------------- | --- | --- |
| health | u1  |     |     | 6-bithealthfromsubframe1,word3(6bitsfromsubframe1, |     |     |
word3)
|     | u1  |     |     | DataflagforL2P-code(1bitfromsubframe1,word4).Always |     |     |
| --- | --- | --- | --- | --------------------------------------------------- | --- | --- |
L2DataFlag
1forQZSSsatellites.
| IODC      | u2  |     |     | Issueofdata,clock(10bitsfromsubframe1)      |     |     |
| --------- | --- | --- | --- | ------------------------------------------- | --- | --- |
| IODE2     | u1  |     |     | Issueofdata,ephemeris(8bitsfromsubframe2)   |     |     |
| IODE3     | u1  |     |     | Issueofdata,ephemeris(8bitsfromsubframe3)   |     |     |
| FitIntFlg | u1  |     |     | CurveFitInterval,(1bitfromsubframe2,word10) |     |     |
|           | u1  |     |     | unused,tobeignoredbydecodingsoftware        |     |     |
Reserved2
| T_gd | f4  | 1s    | −2·1010 | Estimatedgroupdelaydifferential                       |     |     |
| ---- | --- | ----- | ------- | ----------------------------------------------------- | --- | --- |
| t_oc | u4  | 1s    |         | clockdatareferencetime                                |     |     |
| a_f2 | f4  | 1s/s2 |         | SVclockaging                                          |     |     |
| a_f1 | f4  | 1s/s  |         | SVclockdrift                                          |     |     |
| a_f0 | f4  | 1s    |         | SVclockbias                                           |     |     |
|      | f4  | 1m    |         | Amplitudeofthesineharmoniccorrectiontermtotheorbitra- |     |     |
C_rs
dius
DEL_N f4 1semi-circle/s Meanmotiondifferencefromcomputedvalue
| M_0 | f8  | 1semi-circle |     | Meananomalyatreferencetime |     |     |
| --- | --- | ------------ | --- | -------------------------- | --- | --- |
C_uc f4 1rad Amplitudeofthecosineharmoniccorrectiontermtotheargu-
mentoflatitude
| e   | f8  |     |     | Eccentricity |     |     |
| --- | --- | --- | --- | ------------ | --- | --- |
C_us f4 1rad Amplitudeofthesineharmoniccorrectiontermtotheargument
oflatitude
|     | f8  | 1m1/2 |     | Squarerootofthesemi-majoraxis |     |     |
| --- | --- | ----- | --- | ----------------------------- | --- | --- |
SQRT_A
|     | u4  | 1s  |     | Referencetimeephemeris |     |     |
| --- | --- | --- | --- | ---------------------- | --- | --- |
t_oe
C_ic f4 1rad Amplitudeofthecosineharmoniccorrectiontermtotheangle
ofinclination
OMEGA_0 f8 1semi-circle Longitudeofascendingnodeoforbitplaneatweeklyepoch
304

4SBFReference
C_is f4 1rad Amplitudeofthesineharmoniccorrectiontermtotheangleof
inclination
|     | f8 1semi-circle | Inclinationangleatreferencetime |
| --- | --------------- | ------------------------------- |
i_0
C_rc f4 1m Amplitudeofthecosineharmoniccorrectiontermtotheorbit
radius
| omega    | f8 1semi-circle   | Argumentofperigee               |
| -------- | ----------------- | ------------------------------- |
| OMEGADOT | f4 1semi-circle/s | Rateofrightascension            |
| IDOT     | f4 1semi-circle/s | Rateofinclinationangle          |
|          | u2 1week          | WNassociatedwitht_oc,modulo1024 |
WNt_oc
| WNt_oe  | u2 1week | WNassociatedwitht_oe,modulo1024 |
| ------- | -------- | ------------------------------- |
| Padding | u1[..]   | Paddingbytes,see4.1.5           |
305

4SBFReference
| QZSAlmNumber: |     | 4116 |     |
| ------------- | --- | ---- | --- |
"OnChange" interval:blockgeneratedeachtimeanewalmanacdatasetisre-
ceivedfromaQZSSsatellite
TheQZSAlmblockcontainsthedecodedalmanacdataforoneQZSSsatellite. Thesedataare
conveyed in subframes 4 and 5 of the satellite navigation message. Refer to QZSS ICD for
furtherdetails.
| Parameter | Type Units | Do-Not-Use           | Description |
| --------- | ---------- | -------------------- | ----------- |
| Sync1     | c1         |                      |             |
| Sync2     | c1         |                      |             |
| CRC       | u2         | BlockHeader,see4.1.1 |             |
u2
ID
| Length | u2 1byte  |            |     |
| ------ | --------- | ---------- | --- |
| TOW    | u4 0.001s | 4294967295 |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
PRN u1 IDoftheQZSSsatelliteofwhichthealmanacisgiveninthisblock
(see4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| e    | f4    | Differencefromreferenceeccentricity |     |
| ---- | ----- | ----------------------------------- | --- |
| t_oa | u4 1s | almanacreferencetimeofweek          |     |
delta_i f4 1semi-circle Differencefromreferenceangleofinclination
f4 1semi-circle/s Rateofrightascension
OMEGADOT
| SQRT_A | f4 1m1/2 | Squarerootofthesemi-majoraxis |     |
| ------ | -------- | ----------------------------- | --- |
OMEGA_0 f4 1semi-circle Longitudeofascendingnodeoforbitplaneatweeklyepoch
| omega | f4 1semi-circle | Argumentofperigee          |     |
| ----- | --------------- | -------------------------- | --- |
| M_0   | f4 1semi-circle | Meananomalyatreferencetime |     |
| a_f1  | f4 1s/s         | SVclockdrift               |     |
| a_f0  | f4 1s           | SVclockbias                |     |
u1 1week Almanacreferenceweek,towhicht_oaisreferenced
WN_a
Reserved2 u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| health8 | u1  | healthon8bitsfromthealmanacpage                  |     |
| ------- | --- | ------------------------------------------------ | --- |
| health6 | u1  | healthsummaryon6bits(fromsubframe4,page25andsub- |     |
frame5page25)
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
306

4SBFReference
| 4.2.8          | SBAS | L1 Decoded     | Message   |      | Blocks             |             |
| -------------- | ---- | -------------- | --------- | ---- | ------------------ | ----------- |
| GEOMT00Number: |      |                | 5925      |      |                    |             |
|                |      | interval:block | generated | each | time an empty MT00 | is received |
"OnChange"
fromanSBASsatelliteontheL1signal
ThisblockissenttoindicatethatanemptySBASmessagetype0hasbeenreceived.
Depending on the SBAS operational mode, message type 0 can contain the contents
of message type 2. Upon reception of a message type 0, the receiver checks whether the
messageisempty(itcontainsonly0’s)orwhetheritcontainsthemessagetype2contents.In
theformercase,aGEOMT00blockwillbegenerated.Inthelattercase,aGEOFastCorrblock
willbegenerated. RefertosectionA.4.4.1oftheDO229standardforfurtherdetails.
| Parameter | Type | Units Do-Not-Use |                      |     | Description |     |
| --------- | ---- | ---------------- | -------------------- | --- | ----------- | --- |
| Sync1     | c1   |                  |                      |     |             |     |
| Sync2     | c1   |                  |                      |     |             |     |
| CRC       | u2   |                  | BlockHeader,see4.1.1 |     |             |     |
| ID        | u2   |                  |                      |     |             |     |
| Length    | u2   | 1byte            |                      |     |             |     |
|           | u4   | 0.001s4294967295 |                      |     |             |     |
TOW
SIStimestamp,see4.1.3
| WNc | u2  | 1week 65535 |     |     |     |     |
| --- | --- | ----------- | --- | --- | --- | --- |
PRN u1 IDoftheSBASsatellitefromwhichthemessagehasbeenreceived(see
4.1.9)
|     | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |
| --- | ------ | --- | --------------------- | --- | --- | --- |
Padding
307

4SBFReference
| GEOPRNMaskNumber: |            | 5926                                              |     |     |     |
| ----------------- | ---------- | ------------------------------------------------- | --- | --- | --- |
|                   | "OnChange" | interval:blockgeneratedeachtimeMT01isreceivedfrom |     |     |     |
anSBASsatellite
This block contains the decoded PRN mask transmitted in SBAS message type 1. Refer to
sectionA.4.4.2oftheDO229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use | Description |     |     |
| --------- | ---------- | ---------- | ----------- | --- | --- |
| Sync1     | c1         |            |             |     |     |
c1
Sync2
| CRC | u2       | BlockHeader,see4.1.1 |     |     |     |
| --- | -------- | -------------------- | --- | --- | --- |
| ID  | u2       |                      |     |     |     |
|     | u2 1byte |                      |     |     |     |
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |
| --- | -------- | ----- | --- | --- | --- |
PRN u1 ID of the SBAS satellite from which the message has been re-
ceived(see4.1.9)
| IODP    | u1          | Issueofdata-PRN.                 |              |                |                 |
| ------- | ----------- | -------------------------------- | ------------ | -------------- | --------------- |
| NbrPRNs | u1          | NumberofPRNsdesignatedinthemask. |              |                |                 |
| PRNMask | u1[NbrPRNs] | ListofthePRNsinthePRNmask.       |              |                |                 |
|         |             | PRNMask[0]                       | is the first | PRN designated | in the PRN mask |
(from1to210),
PRNMask[1]isthe2ndPRNdesignatedinthePRNmask,
etc...
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
308

4SBFReference
GEOFastCorrNumber: 5927
"OnChange" interval:block generated each time MT02, MT03, MT04,
MT05,MT24andpossiblyMT00isreceivedfrom
anSBASsatellite
This block contains the decoded fast corrections transmitted in the SBAS message types 2,
3,4,5,24andpossibly0ifthetype0messagecontainsthetype2contents. Refertosection
A.4.4.3andA.4.4.8oftheDO229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
| Sync2     | c1         |            |             |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |
| ------ | ------------------- | --- | --- |
| ID     | u2                  |     |     |
| Length | u2 1byte            |     |     |
| TOW    | u4 0.001s4294967295 |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week |     |     |
| --- | -------- | --- | --- |
65535
PRN u1 IDoftheSBASsatellitefromwhichthemessagehasbeenreceived(see
4.1.9)
MT u1 Messagetypefromwhichthesefastcorrectionscome,either0,2,3,4,5
or24.
| IODP | u1  | Issueofdata-PRN.             |     |
| ---- | --- | ---------------------------- | --- |
| IODF | u1  | Issueofdata-fastcorrections. |     |
N u1 Numberoffastcorrectionsetsinthismessage. Thisisthenumberof
FastCorrsub-blocks.Ndependsonthemessagetypeasfollows.
Messagetype N
MT00,MT02,MT03,MT0413
MT05 12
MT24 6
| SBLength | u1  | LengthoftheFastCorrsub-blocksinbytes |     |
| -------- | --- | ------------------------------------ | --- |
FastCorr ... ... AsuccessionofNFastCorrsub-blocks,seedefinitionbelow
| Padding                       | u1[..]     | Paddingbytes,see4.1.5 |             |
| ----------------------------- | ---------- | --------------------- | ----------- |
| FastCorr sub-blockdefinition: |            |                       |             |
| Parameter                     | Type Units |                       | Description |
PRNMaskNo u1 SequencenumberinthePRNmask. Thisfieldmaybesettozero. Inthatcase, all
followingfieldsinthissub-blockmustbediscarded.
UDREI u1 UserDifferentialRangeErrorIndicatorforthePRNatindexPRNMaskNo.
Reserved u1[2] Reservedforfutureuse,tobeignoredbydecodingsoftware
| PRC     | f4 1m  | PseudorangecorrectionforthePRNatindexPRNMaskNo. |     |
| ------- | ------ | ----------------------------------------------- | --- |
| Padding | u1[..] | Paddingbytes,see4.1.5                           |     |
309

4SBFReference
GEOIntegrityNumber: 5928
"OnChange" interval:block generated each time MT06 is received
fromanSBASsatellite
This block contains the decoded integrity information transmitted in SBAS message type 6.
RefertosectionA.4.4.4oftheDO-229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |
| --- | --- | -------------------- | --- |
| ID  | u2  |                      |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |
| --- | ------------------- | --- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
PRN u1 IDoftheSBASsatellitefromwhichthemessagehasbeenreceived(see
4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
IODF u1[4] Issueofdata-fastcorrectionsforMT02,MT03,MT04andMT05.
UDREI u1[51] UserDifferentialRangeErrorIndicatorforeachofthe51slotsinthe
PRNmask.
u1[..] Paddingbytes,see4.1.5
Padding
310

4SBFReference
| GEOFastCorrDegrNumber: |     |            | 5929           |           |           |             |
| ---------------------- | --- | ---------- | -------------- | --------- | --------- | ----------- |
|                        |     | "OnChange" | interval:block | generated | each time | MT07 is re- |
ceivedfromanSBASsatellite
ThisblockcontainsthedecodedfastcorrectiondegradationfactorstransmittedinSBASmes-
sagetype7. RefertosectionA.4.4.5oftheDO-229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
| Sync2     | c1         |            |     |             |     |     |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |     |     |     |
| ------ | ------------------- | --- | --- | --- | --- | --- |
| ID     | u2                  |     |     |     |     |     |
| Length | u2 1byte            |     |     |     |     |     |
| TOW    | u4 0.001s4294967295 |     |     |     |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week |     |     |     |     |     |
| --- | -------- | --- | --- | --- | --- | --- |
65535
PRN u1 IDoftheSBASsatellitefromwhichthemessagehasbeenreceived(see
4.1.9)
| IODP | u1    |     | Issueofdata-PRN. |     |     |     |
| ---- | ----- | --- | ---------------- | --- | --- | --- |
|      | u1 1s |     | Systemlatency.   |     |     |     |
t_lat
u1[51] Degradationfactorindicator(from0to15)foreachofthe51slotsinthe
ai
PRNmask.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- |
311

4SBFReference
| GEONavNumber: |     | 5896 |     |
| ------------- | --- | ---- | --- |
"OnChange" interval:blockgeneratedeachtimeMT09isreceivedfromanSBAS
satellite
ThisblockcontainsthedecodednavigationdatatransmittedinSBASmessagetype9. Refer
tosectionA.4.4.11oftheDO-229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |
| --- | --- | -------------------- | --- |
| ID  | u2  |                      |     |
u2 1byte
Length
| TOW | u4 0.001s | 4294967295 |     |
| --- | --------- | ---------- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
PRN u1 IDoftheSBASsatelliteofwhichthenavigationdataisprovidedhere
(see4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| IODN | u2  | Issueofdata-navigation(DO229-B) |     |
| ---- | --- | ------------------------------- | --- |
Spare(DO229-C)
| URA | u2    | Accuracyexponent                 |     |
| --- | ----- | -------------------------------- | --- |
| t0  | u4 1s | Timeofapplicability(time-of-day) |     |
| Xg  | f8 1m | Xpositionattime-of-dayt0         |     |
| Yg  | f8 1m | Ypositionattime-of-dayt0         |     |
| Zg  | f8 1m | Zpositionattime-of-dayt0         |     |
f8 1m/s Xvelocityattime-of-dayt0
Xgd
f8 1m/s Yvelocityattime-of-dayt0
Ygd
| Zgd     | f8 1m/s  | Zvelocityattime-of-dayt0               |     |
| ------- | -------- | -------------------------------------- | --- |
| Xgdd    | f8 1m/s2 | Xaccelerationattime-of-dayt0           |     |
| Ygdd    | f8 1m/s2 | Yaccelerationattime-of-dayt0           |     |
| Zgdd    | f8 1m/s2 | Zaccelerationattime-of-dayt0           |     |
| aGf0    | f4 1s    | TimeoffsetwithrespecttoSBASnetworktime |     |
| aGf1    | f4 1s/s  | TimedriftwithrespecttoSBASnetworktime  |     |
| Padding | u1[..]   | Paddingbytes,see4.1.5                  |     |
312

4SBFReference
| GEODegrFactorsNumber: |     |            | 5930           |           |           |             |
| --------------------- | --- | ---------- | -------------- | --------- | --------- | ----------- |
|                       |     | "OnChange" | interval:block | generated | each time | MT10 is re- |
ceivedfromanSBASsatellite
This block contains the decoded degradation factors transmitted in SBAS message type 10.
RefertosectionA.4.5oftheDO-229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
c1
Sync2
| CRC | u2  |     | BlockHeader,see4.1.1 |     |     |     |
| --- | --- | --- | -------------------- | --- | --- | --- |
| ID  | u2  |     |                      |     |     |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |     |
| --- | -------- | ----- | --- | --- | --- | --- |
PRN u1 IDoftheSBASsatellitefromwhichthemessagehasbeenreceived(see
4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
Brrc f8 1m Aparameterassociatedwiththerelativeestimationnoiseandround-off
error.
Cltc_lsb f8 1m Maximumround-offerrorduetotheLSBresolutionoftheorbitandclock
information.
Cltc_v1 f8 1m/s Velocityerrorboundonthemaximumrangeratedifferenceofmissed
messagesduetoclockandorbitratedifferences.
Iltc_v1 u4 1s Updateintervalforlongtermcorrectionswhenthevelocitycodeis1.
Cltc_v0 f8 1m Boundontheupdatedeltabetweensuccessivelongtermcorrections.
Iltc_v0 u4 1s Minimumupdateintervalforlongtermmessageswhenthevelocitycode
is0.
Cgeo_lsb f8 1m Maximumround-offerrorduetotheLSBresolutionoftheorbitandclock
information.
Cgeo_v f8 1m/s Velocityerrorboundonthemaximumrangeratedifferenceofmissed
messagesduetoclockandorbitratedifferences.
|     | u4 1s |     | UpdateintervalforGEOnavigationmessages. |     |     |     |
| --- | ----- | --- | --------------------------------------- | --- | --- | --- |
Igeo
| Cer | f4 1m |     | Adegradationparameter. |     |     |     |
| --- | ----- | --- | ---------------------- | --- | --- | --- |
Ciono_step f8 1m Boundonthedifferencebetweensuccessiveionosphericgriddelayval-
ues.
Iiono u4 1s Minimumupdateintervalforionosphericcorrectionmessages.
| Ciono_ramp | f8 1m/s |     | Rateofchangeoftheionosphericcorrections. |     |     |     |
| ---------- | ------- | --- | ---------------------------------------- | --- | --- | --- |
|            | u1      |     | Root-sum-squareflag(UDRE)                |     |     |     |
RSSudre
| RSSiono | u1  |     | Root-sum-squareflag(IONO) |     |     |     |
| ------- | --- | --- | ------------------------- | --- | --- | --- |
Reserved2 u1[2] Reservedforfutureuse,tobeignoredbydecodingsoftware
Ccovariance f8 Aparameterusedtocompensatefortheerrorsintroducedbyquanti-
zation(introducedinDO229-C).TobemultipliedbytheSFparameter
fromtheGEOClockEphCovMatrixblock.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- |
313

4SBFReference
| GEONetworkTimeNumber: |     |            | 5918           |           |           |             |
| --------------------- | --- | ---------- | -------------- | --------- | --------- | ----------- |
|                       |     | "OnChange" | interval:block | generated | each time | MT12 is re- |
ceivedfromanSBASsatellite
This block contains the decoded network time offset parameters transmitted in SBAS mes-
sagetype12. RefertosectionA.4.4.15oftheDO-229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
| Sync2     | c1         |            |     |             |     |     |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |     |     |     |
| ------ | ------------------- | --- | --- | --- | --- | --- |
| ID     | u2                  |     |     |     |     |     |
| Length | u2 1byte            |     |     |     |     |     |
| TOW    | u4 0.001s4294967295 |     |     |     |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week |     |     |     |     |     |
| --- | -------- | --- | --- | --- | --- | --- |
65535
PRN u1 IDoftheSBASsatellitefromwhichthisNetworkTimedatawasreceived
(see4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| A_1 | f4 1s/s |     | firstordertermofpolynomial          |     |     |     |
| --- | ------- | --- | ----------------------------------- | --- | --- | --- |
| A_0 | f8 1s   |     | constanttermofpolynomial            |     |     |     |
|     | u4 1s   |     | referencetimeforUTCdata(timeofweek) |     |     |     |
t_ot
| WN_t | u1 1week |     | UTCreferenceweeknumber,towhicht_otisreferenced |     |     |     |
| ---- | -------- | --- | ---------------------------------------------- | --- | --- | --- |
DEL_t_LS i1 1s Deltatimeduetoleapsecondswhenevertheeffectivitytimeisnotinthe
past
| WN_LSF | u1 1week |     | Effectivitytimeofleapsecond(week) |     |     |     |
| ------ | -------- | --- | --------------------------------- | --- | --- | --- |
| DN     | u1 1day  |     | Effectivitytimeofleapsecond(day)  |     |     |     |
DEL_t_LSF i1 1s Deltatimeduetoleapsecondswhenevertheeffectivitytimeisinthe
past
|     | u1  |     | UTCStandardIdentifier |     |     |     |
| --- | --- | --- | --------------------- | --- | --- | --- |
UTC_std
| GPS_WN    | u2 1week |     | GPSweeknumber(modulo1024) |     |     |     |
| --------- | -------- | --- | ------------------------- | --- | --- | --- |
| GPS_TOW   | u4 1s    |     | GPStime-of-week           |     |     |     |
| GlonassID | u1       |     | GlonassIndicator          |     |     |     |
|           | u1[..]   |     | Paddingbytes,see4.1.5     |     |     |     |
Padding
314

4SBFReference
| GEOAlmNumber: |     | 5897 |     |
| ------------- | --- | ---- | --- |
"OnChange" interval:blockgeneratedeachtimeMT17isreceivedfromanSBAS
satellite
ThisblockcontainsthedecodedalmanacdataforoneSBASsatellite,astransmittedinSBAS
messagetype17. AdifferentGEOAlmblockisgeneratedforeachoftheuptothreealmanac
datasetsinMT17. RefertosectionA.4.4.12oftheDO-229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use           | Description |
| --------- | ---------- | -------------------- | ----------- |
| Sync1     | c1         |                      |             |
| Sync2     | c1         |                      |             |
| CRC       | u2         | BlockHeader,see4.1.1 |             |
u2
ID
| Length | u2 1byte            |     |     |
| ------ | ------------------- | --- | --- |
| TOW    | u4 0.001s4294967295 |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
PRN u1 IDoftheSBASsatelliteofwhichthealmanacisprovidedhere(see4.1.9)
Reserved0 u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| DataID | u1  | DataID |     |
| ------ | --- | ------ | --- |
u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
Reserved1
| Health | u2  | Healthbits |     |
| ------ | --- | ---------- | --- |
t_oa u4 1s Timeofapplicabilitywiththedayambiguityresolved.Thisisthetimein
GPSsecondsfromJan6th,1980.
| Xg  | f8 1m | Xpositionatt_oa |     |
| --- | ----- | --------------- | --- |
| Yg  | f8 1m | Ypositionatt_oa |     |
| Zg  | f8 1m | Zpositionatt_oa |     |
f8 1m/s Xvelocityatt_oa
Xgd
f8 1m/s Yvelocityatt_oa
Ygd
| Zgd     | f8 1m/s | Zvelocityatt_oa       |     |
| ------- | ------- | --------------------- | --- |
| Padding | u1[..]  | Paddingbytes,see4.1.5 |     |
315

4SBFReference
| GEOIGPMaskNumber: |            | 5931                                              |     |
| ----------------- | ---------- | ------------------------------------------------- | --- |
|                   | "OnChange" | interval:blockgeneratedeachtimeMT18isreceivedfrom |     |
anSBASsatellite
This block contains the decoded ionospheric grid point mask transmitted in SBAS message
type18. RefertosectionA.4.4.9oftheDO-229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
| Sync2     | c1         |            |             |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |
| ------ | ------------------- | --- | --- |
| ID     | u2                  |     |     |
| Length | u2 1byte            |     |     |
| TOW    | u4 0.001s4294967295 |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week |     |     |
| --- | -------- | --- | --- |
65535
PRN u1 IDoftheSBASsatellitefromwhichthemessagehasbeenreceived
(see4.1.9)
| NbrBands | u1  | Numberofbandsbeingbroadcast. |     |
| -------- | --- | ---------------------------- | --- |
| BandNbr  | u1  | Bandnumber.                  |     |
u1 Issueofdata-ionosphere.
IODI
NbrIGPs u1 Numberofionosphericgridpoints(IGP)designatedinthemask.
| IGPMask | u1[NbrIGPs] | ListoftheIGPsintheIGPmask. |     |
| ------- | ----------- | -------------------------- | --- |
IGPMask[0]isthefirstIGPdesignatedintheIGPmask(from1
to201),
IGPMask[1]isthe2ndIGPdesignatedintheIGPmask,
etc...
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
316

4SBFReference
| GEOLongTermCorrNumber: |     | 5932 |     |
| ---------------------- | --- | ---- | --- |
"OnChange" interval:blockgeneratedeachtimeMT24orMT25
isreceivedfromanSBASsatellite
ThisblockcontainsthedecodedlongtermcorrectionstransmittedinSBASmessagetypes24
and25. RefertosectionA.4.4.7andA.4.4.8oftheDO-229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |
| --- | --- | -------------------- | --- |
| ID  | u2  |                      |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |
| --- | ------------------- | --- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
PRN u1 IDoftheSBASsatellitefromwhichthemessagehasbeenreceived(see
4.1.9)
N u1 Numberoflong-termcorrectionsinthismessage.Thisisthenumberof
LTCorrsub-blocks.Ncanbe0,1,2,3or4.
| SBLength | u1 1byte | LengthoftheLTCorrsub-blocksinbytes |     |
| -------- | -------- | ---------------------------------- | --- |
Reserved u1[3] Reservedforfutureuse,tobeignoredbydecodingsoftware
LTCorr ... ... AsuccessionofNLTCorrsub-blocks,seedefinitionbelow
| Padding                     | u1[..]     | Paddingbytes,see4.1.5 |             |
| --------------------------- | ---------- | --------------------- | ----------- |
| LTCorr sub-blockdefinition: |            |                       |             |
| Parameter                   | Type Units |                       | Description |
| VelocityCode                | u1         | Velocitycode(0or1)    |             |
PRNMaskNo u1 SequenceinthePRNmask,from1to51. NotethatifthePRNmaskNo. fromthe
originalmessageis0,thecorrespondinglongtermcorrectionsareignored,andhence
notincludedintheGEOLongTermCorrblock.
| IODP | u1    | Issueofdata-PRN.            |     |
| ---- | ----- | --------------------------- | --- |
| IODE | u1    | Issueofdata-ephemeris.      |     |
| dx   | f4 1m | Satellitepositionoffset(x). |     |
| dy   | f4 1m | Satellitepositionoffset(y). |     |
| dz   | f4 1m | Satellitepositionoffset(z). |     |
dxRate f4 1m/sSatellitevelocityoffset(x),or0.0ifVelocityCodeis0.
f4 1m/sSatellitevelocityoffset(y),or0.0ifVelocityCodeis0.
dyRate
| dzRate  | f4 1m/sSatellitevelocityoffset(z),or0.0ifVelocityCodeis0. |                                                  |     |
| ------- | --------------------------------------------------------- | ------------------------------------------------ | --- |
| da_f0   | f4 1s                                                     | Satelliteclockoffset.                            |     |
| da_f1   | f4 1s/s                                                   | Satellitedriftcorrection,or0.0ifVelocityCodeis0. |     |
| t_oe    | u4 1s                                                     | Time-of-dayofapplicability,or0ifVelocityCodeis0. |     |
| Padding | u1[..]                                                    | Paddingbytes,see4.1.5                            |     |
317

4SBFReference
GEOIonoDelayNumber: 5933
"OnChange" interval:block generated each time MT26 is received
fromanSBASsatellite
This block contains the decoded ionospheric delays transmitted in SBAS message type 26.
RefertosectionA.4.4.10oftheDO-229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |
| --- | --- | -------------------- | --- |
| ID  | u2  |                      |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |
| --- | ------------------- | --- | --- |
SIStimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
PRN u1 IDoftheSBASsatellitefromwhichthemessagehasbeenreceived(see
4.1.9)
| BandNbr | u1  | Bandnumber              |     |
| ------- | --- | ----------------------- | --- |
| IODI    | u1  | Issueofdata-ionosphere. |     |
N u1 Numberofionosphericdelaycorrectionsinthismessage. Thisisthe
numberofIDCsub-blocks.Nisalways15.
| SBLength | u1 1byte | LengthoftheIDCsub-blocksinbytes. |     |
| -------- | -------- | -------------------------------- | --- |
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| IDC | ... ... | AsuccessionofNIDCsub-blocks,seedefinitionbelow |     |
| --- | ------- | ---------------------------------------------- | --- |
u1[..] Paddingbytes,see4.1.5
Padding
sub-blockdefinition:
IDC
| Parameter | Type Units |     | Description |
| --------- | ---------- | --- | ----------- |
IGPMaskNo u1 SequencenumberintheIGPmask(seeGEOIGPMaskblock),from1to201.
|     | u1  | GridIonosphericVerticalErrorIndicator,from0to15 |     |
| --- | --- | ----------------------------------------------- | --- |
GIVEI
Reserved u1[2] Reservedforfutureuse,tobeignoredbydecodingsoftware
| VerticalDelay | f4 1m  | IGPverticaldelayestimate. |     |
| ------------- | ------ | ------------------------- | --- |
| Padding       | u1[..] | Paddingbytes,see4.1.5     |     |
318

4SBFReference
| GEOServiceLevelNumber: |     |            | 5917           |           |           |             |
| ---------------------- | --- | ---------- | -------------- | --------- | --------- | ----------- |
|                        |     | "OnChange" | interval:block | generated | each time | MT27 is re- |
ceivedfromanSBASsatellite
ThisblockcontainsadecodedservicelevelmessageforageostationarySBASsatelliteassent
inmessagetype27.RefertosectionA.4.4.13oftheDO-229standardforfurtherdetails.
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
| Sync2     | c1         |            |     |             |     |     |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |     |     |     |
| ------ | ------------------- | --- | --- | --- | --- | --- |
| ID     | u2                  |     |     |     |     |     |
| Length | u2 1byte            |     |     |     |     |     |
| TOW    | u4 0.001s4294967295 |     |     |     |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week |     |     |     |     |     |
| --- | -------- | --- | --- | --- | --- | --- |
65535
PRN u1 IDoftheSBASsatellitefromwhichthisservicelevelmessagewasre-
ceived(see4.1.9)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
| IODS       | u1  |     | IssueofDataServicelevel,rangingfrom0to7 |     |     |     |
| ---------- | --- | --- | --------------------------------------- | --- | --- | --- |
| nrMessages | u1  |     | Numberofservicemessages(MT27),from1to8  |     |     |     |
|            | u1  |     | Servicemessagenumber,from1to8           |     |     |     |
MessageNR
| PriorityCode | u1  |     | PriorityCode,from0to3 |     |     |     |
| ------------ | --- | --- | --------------------- | --- | --- | --- |
dUDREI_In u1 δUDREIndicatorforusersinsidetheserviceregion,from0to15
dUDREI_Out u1 δUDREIndicatorforusersoutsidetheserviceregion,from0to15
N u1 Number of Regions in this message. This is the number of
ServiceRegionsub-blocks.Rangingfrom0to7
| SBLength | u1 1byte |     | LengthoftheServiceRegionsub-blocksinbytes |     |     |     |
| -------- | -------- | --- | ----------------------------------------- | --- | --- | --- |
Regions ... ... AsuccessionofNServiceRegionsub-blocks,seedefinitionbelow
| Padding       | u1[..]                                        |                                   | Paddingbytes,see4.1.5 |             |     |     |
| ------------- | --------------------------------------------- | --------------------------------- | --------------------- | ----------- | --- | --- |
| ServiceRegion | sub-blockdefinition:                          |                                   |                       |             |     |     |
| Parameter     | Type Units                                    |                                   |                       | Description |     |     |
| Latitude1     | i1 1degreeCoordinate1latitude,from-90to+90    |                                   |                       |             |     |     |
| Latitude2     | i1 1degreeCoordinate2latitude,from-90to+90    |                                   |                       |             |     |     |
| Longitude1    | i2 1degreeCoordinate1longitude,from-180to+180 |                                   |                       |             |     |     |
| Longitude2    | i2 1degreeCoordinate2longitude,from-180to+180 |                                   |                       |             |     |     |
| RegionShape   | u1                                            | RegionShape:0=triangular,1=square |                       |             |     |     |
| Padding       | u1[..]                                        | Paddingbytes,see4.1.5             |                       |             |     |     |
319

4SBFReference
| GEOClockEphCovMatrixNumber: |     |                                                | 5934        |              |        |
| --------------------------- | --- | ---------------------------------------------- | ----------- | ------------ | ------ |
|                             |     | "OnChange" interval:blockgeneratedeachtimeMT28 |             |              |        |
|                             |     |                                                | is received | from an SBAS | satel- |
lite
This block contains the decoded clock-ephemeris covariance Cholesky factor matrix trans-
mittedinSBASmessagetype28. RefertosectionA.4.4.16oftheDO-229standardforfurther
details.
| Parameter | Type Units | Do-Not-Use | Description |     |     |
| --------- | ---------- | ---------- | ----------- | --- | --- |
| Sync1     | c1         |            |             |     |     |
| Sync2     | c1         |            |             |     |     |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |     |     |
| ------ | ------------------- | --- | --- | --- | --- |
| ID     | u2                  |     |     |     |     |
| Length | u2 1byte            |     |     |     |     |
| TOW    | u4 0.001s4294967295 |     |     |     |     |
SIStimestamp,see4.1.3
| WNc | u2 1week |     |     |     |     |
| --- | -------- | --- | --- | --- | --- |
65535
| PRN  | u1  | SatelliteID,see4.1.9 |     |     |     |
| ---- | --- | -------------------- | --- | --- | --- |
| IODP | u1  | Issueofdata-PRN.     |     |     |     |
N u1 Numberofcovariancematricesinthismessage. Thisisthenumberof
CovMatrixsub-blocks.Ncanbe1or2.
| SBLength | u1 1byte | LengthoftheCovMatrixsub-blocksinbytes |     |     |     |
| -------- | -------- | ------------------------------------- | --- | --- | --- |
Reserved u1[2] Reservedforfutureuse,tobeignoredbydecodingsoftware
CovMatrix ... ... AsuccessionofNCovMatrixsub-blocks,seedefinitionbelow
| Padding   | u1[..]               | Paddingbytes,see4.1.5 |             |     |     |
| --------- | -------------------- | --------------------- | ----------- | --- | --- |
| CovMatrix | sub-blockdefinition: |                       |             |     |     |
| Parameter | Type Units           |                       | Description |     |     |
PRNMaskNo u1 SequencenumberinthePRNmask,from1to51.NotethatifthePRNmaskNo.from
theoriginalmessageis0,thecorrespondingmatrixisignored,andhencenotincluded
intheGEOClockEphCovMatrixblock.
|     | u1[2] | Reservedforfutureuse,tobeignoredbydecodingsoftware |     |     |     |
| --- | ----- | -------------------------------------------------- | --- | --- | --- |
Reserved
| ScaleExp | u1  | Scaleexponent;scalefactor(=2(scaleexponent-5)) |     |     |     |
| -------- | --- | ---------------------------------------------- | --- | --- | --- |
| E11      | u2  | E                                              |     |     |     |
1,1
| E22 | u2  | E   |     |     |     |
| --- | --- | --- | --- | --- | --- |
2,2
| E33 | u2  | E   |     |     |     |
| --- | --- | --- | --- | --- | --- |
3,3
| E44 | u2  | E   |     |     |     |
| --- | --- | --- | --- | --- | --- |
4,4
| E12 | i2  | E   |     |     |     |
| --- | --- | --- | --- | --- | --- |
1,2
| E13 | i2  | E   |     |     |     |
| --- | --- | --- | --- | --- | --- |
1,3
| E14 | i2  | E   |     |     |     |
| --- | --- | --- | --- | --- | --- |
1,4
| E23 | i2  | E   |     |     |     |
| --- | --- | --- | --- | --- | --- |
2,3
| E24 | i2  | E   |     |     |     |
| --- | --- | --- | --- | --- | --- |
2,4
| E34 | i2  | E   |     |     |     |
| --- | --- | --- | --- | --- | --- |
3,4
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
320

4SBFReference
4.2.9 GNSS Position, Velocity and Time Blocks
PVTCartesianNumber: 4006
"OnChange" interval:defaultPVToutputrate(see4.1.8)
This block contains the GNSS-based position, velocity and time (PVT) solution at the time
specifiedintheTOWandWNcfields. Thetimeofapplicabilityisspecifiedinthereceivertime
frame.
The computed position (x, y, z) and velocity (v , v , v ) are reported in a Cartesian co-
x y z
ordinate system using the datum indicated in the Datum field. The position is that of the
marker. TheARP-to-markeroffsetissetthroughthecommandsetAntennaOffset.
ThePVTsolutionisalsoavailableinellipsoidalforminthePVTGeodeticblock.
The variance-covariance information associated with the reported PVT solution can be
foundinthePosCovCartesianandVelCovCartesianblocks.
If no PVT solution is available, the Error field indicates the cause of the unavailability
andallfieldsaftertheErrorfieldaresettotheirrespectiveDo-Not-Usevalues.
321

4SBFReference
| Parameter | Type Units | Do-Not-Use |     | Description |     |
| --------- | ---------- | ---------- | --- | ----------- | --- |
| Sync1     | c1         |            |     |             |     |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |     |     |
| --- | --- | -------------------- | --- | --- | --- |
| ID  | u2  |                      |     |     |     |
u2 1byte
Length
| TOW | u4 0.001s | 4294967295 |     |     |     |
| --- | --------- | ---------- | --- | --- | --- |
Receivertimestamp,see4.1.3
| WNc  | u2 1week | 65535                                       |     |     |     |
| ---- | -------- | ------------------------------------------- | --- | --- | --- |
| Mode | u1       | BitfieldindicatingtheGNSSPVTmode,asfollows: |     |     |     |
Bits0-3: typeofPVTsolution:
0: NoGNSSPVTavailable(theErrorfieldindicatesthe
causeoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5: Reserved
|     |     | Bit6: | Set if the user | has entered the command | setPVTMode, |
| --- | --- | ----- | --------------- | ----------------------- | ----------- |
Static, , autoandthereceiverisstillintheprocessof
determiningitsfixedposition.
Bit7: 2D/3Dflag: setin2Dmode(heightassumedconstantand
notcomputed).
| Error | u1  | PVTerrorcode.Thefollowingvaluesaredefined: |     |     |     |
| ----- | --- | ------------------------------------------ | --- | --- | --- |
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
| X   | f8 1m | −2·1010 XcoordinateincoordinateframespecifiedbyDatum     |     |     |     |
| --- | ----- | -------------------------------------------------------- | --- | --- | --- |
| Y   | f8 1m | −2·1010 YcoordinateincoordinateframespecifiedbyDatum     |     |     |     |
| Z   | f8 1m | −2·1010 ZcoordinateincoordinateframespecifiedbyDatum     |     |     |     |
|     | f4 1m | −2·1010 Geoidundulation.SeethesetGeoidUndulationcommand. |     |     |     |
Undulation
| Vx  | f4 1m/s | −2·1010 VelocityintheXdirection |     |     |     |
| --- | ------- | ------------------------------- | --- | --- | --- |
| Vy  | f4 1m/s | −2·1010 VelocityintheYdirection |     |     |     |
| Vz  | f4 1m/s | −2·1010 VelocityintheZdirection |     |     |     |
COG f4 1degree−2·1010 Courseoverground: thisisdefinedastheangleofthevehiclewith
respecttothelocallevelNorth,rangingfrom0to360,andincreasing
towardseast. SettotheDo-Not-Usevaluewhenthespeedislower
than0.1m/s.
RxClkBias f8 1ms −2·1010 Receiver clock bias relative to the system time reported in the
TimeSystemfield.Positivewhenthereceivertimeisaheadofthesys-
temtime.Totransferthereceivertimetothesystemtime,use:
tsys =trx -RxClkBias
RxClkDrift f4 1ppm −2·1010 ReceiverclockdriftrelativetotheGNSSsystemtime(relativefrequency
error). Positivewhenthereceiverclockrunsfasterthanthesystem
time.
322

4SBFReference
TimeSystem u1 255 Timesystemtowhichtheoffsetisprovidedinthissub-block:
0: GPStime
1: Galileotime
3: GLONASStime
4: BeiDoutime
5: QZSStime
100: FugroAtomiChrontime
Datum u1 255 Thisfielddefinesinwhichdatumthecoordinatesareexpressed:
0: WGS84/ITRS
19: DatumequaltothatusedbytheDGNSS/RTKbasestation
30: ETRS89(ETRF2000realization)
31: NAD83(2011),NorthAmericanDatum(2011)
32: NAD83(PA11),NorthAmericanDatum,Pacificplate(2011)
33: NAD83(MA11),NorthAmericanDatum,Marianasplate(2011)
34: GDA94(2010),GeocentricDatumofAustralia(2010)
35: GDA2020,GeocentricDatumofAustralia2020
36: JGD2011,JapaneseGeodeticDatum2011
250: Firstuser-defineddatum
251: Seconduser-defineddatum
NrSV u1 255 TotalnumberofsatellitesusedinthePVTcomputation.
WACorrInfo u1 0 Bitfieldprovidinginformationaboutwhichwideareacorrectionshave
beenapplied:
Bit0: setiforbitandsatelliteclockcorrectioninformationisused
Bit1: setifrangecorrectioninformationisused
Bit2: setifionosphericinformationisused
Bit3: setiforbitaccuracyinformationisused(UERE/SISA)
Bit4: setifDO229PrecisionApproachmodeisactive
Bits5-6: TypeofRTKcorrections:
0: UnknownornotinRTKmode
1: RTKwithphysicalbase
2: RTKwithvirtualbase
3: RTKfromSSRcorrections(PPP-RTK)
Bit7: Reserved
ReferenceID u2 65535 ThisfieldindicatesthereferenceIDofthedifferentialinformationused.
IncaseofDGNSSorRTKoperation,thisfieldistobeinterpretedasthe
basestationidentifier.InSBASoperation,thisfieldistobeinterpreted
asthePRNofthegeostationarysatelliteused(from120to158).Ifmulti-
plebasestationsormultiplegeostationarysatellitesareusedthevalue
issetto65534.
MeanCorrAge u2 0.01s 65535 IncaseofDGNSSorRTK,thisfieldisthemeanageofthedifferential
corrections.
IncaseofSBASoperation,thisfieldisthemeanageofthe’fastcorrec-
tions’providedbytheSBASsatellites.
IncaseofPPP,thisistheageofthelastreceivedclockororbitcorrec-
tionmessage.
SignalInfo u4 0 BitfieldindicatingthetypeofGNSSsignalshavingbeenusedinthePVT
computations. Ifabiti isset,thesignaltypehavingindexi hasbeen
used.Thesignalnumbersarelistedinsection4.1.10.Bit0(GPS-C/A)is
theLSBofSignalInfo.
AlertFlag u1 0 Bitfieldindicatingintegrityrelatedinformation:
Bits0-1: RAIMintegrityflag:
0: RAIMnotactive(integritynotmonitored)
1: RAIMintegritytestsuccessful
2: RAIMintegritytestfailed
3: Reserved
Bit2: setifintegrityhasfailedasperGalileoHPCA(HMIProbability
ComputationAlgorithm)
Bit3: setifGalileoionosphericstormflagisactive
Bit4: Reserved
Bits5-7: Reserved
NrBases u1 0 NumberofbasestationsusedinthePVTcomputation.
Rev1
323

4SBFReference
| PPPInfo | u2  | 0   | BitfieldcontainingPPP-relatedinformation: |     |     |     |     |
| ------- | --- | --- | ----------------------------------------- | --- | --- | --- | --- |
1s Bits0-11: Ageofthelastseed,inseconds.Theageisclippedto4091s.
Thisfieldmustbeignoredwhentheseedtypeis0(seebits
13-15below).
| Rev1 |     |     | Bit12: | Reserved |     |     |     |
| ---- | --- | --- | ------ | -------- | --- | --- | --- |
Bits13-15:Typeoflastseed:
0: NotseededornotinPPPpositioningmode
1: Manualseed
2: SeededfromDGNSS
3: SeededfromRTKFixed
Latency u2 0.0001s 65535 Timeelapsedbetweenthetimeofapplicabilityofthepositionfixand
thegenerationofthisSBFblockbythereceiver.Thistimeincludesthe
receiverprocessingtime,butnotthecommunicationlatency.
HAccuracy u2 0.01m 2DRMShorizontalaccuracy: twicetheroot-mean-squareofthehor-
65535
|     |     |     | izontal                                | distance error.  | The horizontal | distance            | between the true |
| --- | --- | --- | -------------------------------------- | ---------------- | -------------- | ------------------- | ---------------- |
|     |     |     | position                               | and the computed | position       | is expected         | to be lower than |
|     |     |     | HAccuracywithaprobabilityofatleast95%. |                  |                | Thevalueisclippedto |                  |
65534=655.34m
u2 0.01m 2-sigma vertical accuracy. The vertical distance between the true
| VAccuracy |     | 65535 |                                        |                  |          |                     |                  |
| --------- | --- | ----- | -------------------------------------- | ---------------- | -------- | ------------------- | ---------------- |
|           |     |       | position                               | and the computed | position | is expected         | to be lower than |
|           |     |       | VAccuracywithaprobabilityofatleast95%. |                  |          | Thevalueisclippedto |                  |
65534=655.34m.
| Misc | u1  |     | Bitfieldcontainingmiscellaneousflags: |     |     |     |     |
| ---- | --- | --- | ------------------------------------- | --- | --- | --- | --- |
Bit0: InDGNSSorRTKmode,setifthebaselinepointstothebase
| Rev2 |     |     |     | stationARP.Unsetifitpointstotheantennaphasecenter, |     |     |     |
| ---- | --- | --- | --- | -------------------------------------------------- | --- | --- | --- |
orifunknown.
|     |     |     | Bit1: | Set if the phase | center offset | is compensated | for at the |
| --- | --- | --- | ----- | ---------------- | ------------- | -------------- | ---------- |
rover,unsetifnotorunknown.
Bit2: Proprietary.
Bit3: Proprietary.
Bits4-5: Proprietary.
Bits6-7: Flagindicatingwhetherthemarkerpositionreportedinthis
|     |     |     |     | block is also | the ARP position | (i.e. whether | the ARP-to- |
| --- | --- | --- | --- | ------------- | ---------------- | ------------- | ----------- |
markeroffsetprovidedwiththesetAntennaOffsetcom-
mandiszeroornot)
0: Unknown
1: TheARP-to-markeroffsetiszero
2: TheARP-to-markeroffsetisnotzero
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- | --- |
324

4SBFReference
PVTGeodeticNumber: 4007
"OnChange" interval:defaultPVToutputrate(see4.1.8)
This block contains the GNSS-based position, velocity and time (PVT) solution at the time
specifiedintheTOWandWNcfields. Thetimeofapplicabilityisspecifiedinthereceivertime
frame.
The computed position (ϕ,λ,h) and velocity (v , v , v ) are reported in an ellipsoidal co-
n e u
ordinate system using the datum indicated in the Datum field. The velocity vector is
expressed relative to the local-level Cartesian coordinate frame with north-, east-, up-unit
vectors. The position is that of the marker. The ARP-to-marker offset is set through the
commandsetAntennaOffset.
ThePVTsolutionisalsoavailableinCartesianforminthePVTCartesianblock.
The variance-covariance information associated with the reported PVT solution can be
foundinthePosCovGeodeticandVelCovGeodeticblocks.
If no PVT solution is available, the Error field indicates the cause of the unavailability
andallfieldsaftertheErrorfieldaresettotheirrespectiveDo-Not-Usevalues.
325

4SBFReference
Parameter Type Units Do-Not-Use Description
Sync1 c1
Sync2 c1
CRC u2 BlockHeader,see4.1.1
ID u2
Length u2 1byte
TOW u4 0.001s 4294967295
Receivertimestamp,see4.1.3
WNc u2 1week 65535
Mode u1 BitfieldindicatingtheGNSSPVTmode,asfollows:
Bits0-3: typeofPVTsolution:
0: NoGNSSPVTavailable(theErrorfieldindicatesthe
causeoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5: Reserved
Bit6: Set if the user has entered the command setPVTMode,
Static, , autoandthereceiverisstillintheprocessof
determiningitsfixedposition.
Bit7: 2D/3Dflag: setin2Dmode(heightassumedconstantand
notcomputed).
Error u1 PVTerrorcode.Thefollowingvaluesaredefined:
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
Latitude f8 1rad −2·1010 Latitude,from−π/2to+π/2,positiveNorthofEquator
Longitude f8 1rad −2·1010 Longitude,from−πto+π,positiveEastofGreenwich
Height f8 1m −2·1010 Ellipsoidalheight(withrespecttotheellipsoidspecifiedbyDatum)
Undulation f4 1m −2·1010 Geoidundulation.SeethesetGeoidUndulationcommand.
Vn f4 1m/s −2·1010 VelocityintheNorthdirection
Ve f4 1m/s −2·1010 VelocityintheEastdirection
Vu f4 1m/s −2·1010 Velocityinthe’Up’direction
COG f4 1degree−2·1010 Courseoverground: thisisdefinedastheangleofthevehiclewith
respecttothelocallevelNorth,rangingfrom0to360,andincreasing
towardseast. SettotheDo-Not-Usevaluewhenthespeedislower
than0.1m/s.
RxClkBias f8 1ms −2·1010 Receiver clock bias relative to the system time reported in the
TimeSystemfield.Positivewhenthereceivertimeisaheadofthesys-
temtime.Totransferthereceivertimetothesystemtime,use:
tsys =trx -RxClkBias
RxClkDrift f4 1ppm −2·1010 ReceiverclockdriftrelativetotheGNSSsystemtime(relativefrequency
error). Positivewhenthereceiverclockrunsfasterthanthesystem
time.
326

4SBFReference
TimeSystem u1 255 Timesystemtowhichtheoffsetisprovidedinthissub-block:
0: GPStime
1: Galileotime
3: GLONASStime
4: BeiDoutime
5: QZSStime
100: FugroAtomiChrontime
Datum u1 255 Thisfielddefinesinwhichdatumthecoordinatesareexpressed:
0: WGS84/ITRS
19: DatumequaltothatusedbytheDGNSS/RTKbasestation
30: ETRS89(ETRF2000realization)
31: NAD83(2011),NorthAmericanDatum(2011)
32: NAD83(PA11),NorthAmericanDatum,Pacificplate(2011)
33: NAD83(MA11),NorthAmericanDatum,Marianasplate(2011)
34: GDA94(2010),GeocentricDatumofAustralia(2010)
35: GDA2020,GeocentricDatumofAustralia2020
36: JGD2011,JapaneseGeodeticDatum2011
250: Firstuser-defineddatum
251: Seconduser-defineddatum
NrSV u1 255 TotalnumberofsatellitesusedinthePVTcomputation.
WACorrInfo u1 0 Bitfieldprovidinginformationaboutwhichwideareacorrectionshave
beenapplied:
Bit0: setiforbitandsatelliteclockcorrectioninformationisused
Bit1: setifrangecorrectioninformationisused
Bit2: setifionosphericinformationisused
Bit3: setiforbitaccuracyinformationisused(UERE/SISA)
Bit4: setifDO229PrecisionApproachmodeisactive
Bits5-6: TypeofRTKcorrections:
0: UnknownornotinRTKmode
1: RTKwithphysicalbase
2: RTKwithvirtualbase
3: RTKfromSSRcorrections(PPP-RTK)
Bit7: Reserved
ReferenceID u2 65535 ThisfieldindicatesthereferenceIDofthedifferentialinformationused.
IncaseofDGNSSorRTKoperation,thisfieldistobeinterpretedasthe
basestationidentifier.InSBASoperation,thisfieldistobeinterpreted
asthePRNofthegeostationarysatelliteused(from120to158).Ifmulti-
plebasestationsormultiplegeostationarysatellitesareusedthevalue
issetto65534.
MeanCorrAge u2 0.01s 65535 IncaseofDGNSSorRTK,thisfieldisthemeanageofthedifferential
corrections.
IncaseofSBASoperation,thisfieldisthemeanageofthe’fastcorrec-
tions’providedbytheSBASsatellites.
IncaseofPPP,thisistheageofthelastreceivedclockororbitcorrec-
tionmessage.
SignalInfo u4 0 BitfieldindicatingthetypeofGNSSsignalshavingbeenusedinthePVT
computations. Ifabiti isset,thesignaltypehavingindexi hasbeen
used.Thesignalnumbersarelistedinsection4.1.10.Bit0(GPS-C/A)is
theLSBofSignalInfo.
AlertFlag u1 0 Bitfieldindicatingintegrityrelatedinformation:
Bits0-1: RAIMintegrityflag:
0: RAIMnotactive(integritynotmonitored)
1: RAIMintegritytestsuccessful
2: RAIMintegritytestfailed
3: Reserved
Bit2: setifintegrityhasfailedasperGalileoHPCA(HMIProbability
ComputationAlgorithm)
Bit3: setifGalileoionosphericstormflagisactive
Bit4: Reserved
Bits5-7: Reserved
NrBases u1 0 NumberofbasestationsusedinthePVTcomputation.
Rev1
327

4SBFReference
| PPPInfo | u2  | 0   | BitfieldcontainingPPP-relatedinformation: |     |     |     |     |
| ------- | --- | --- | ----------------------------------------- | --- | --- | --- | --- |
1s Bits0-11: Ageofthelastseed,inseconds.Theageisclippedto4091s.
Thisfieldmustbeignoredwhentheseedtypeis0(seebits
13-15below).
| Rev1 |     |     | Bit12: | Reserved |     |     |     |
| ---- | --- | --- | ------ | -------- | --- | --- | --- |
Bits13-15:Typeoflastseed:
0: NotseededornotinPPPpositioningmode
1: Manualseed
2: SeededfromDGNSS
3: SeededfromRTKFixed
Latency u2 0.0001s 65535 Timeelapsedbetweenthetimeofapplicabilityofthepositionfixand
thegenerationofthisSBFblockbythereceiver.Thistimeincludesthe
receiverprocessingtime,butnotthecommunicationlatency.
HAccuracy u2 0.01m 2DRMShorizontalaccuracy: twicetheroot-mean-squareofthehor-
65535
|     |     |     | izontal                                | distance error.  | The horizontal | distance            | between the true |
| --- | --- | --- | -------------------------------------- | ---------------- | -------------- | ------------------- | ---------------- |
|     |     |     | position                               | and the computed | position       | is expected         | to be lower than |
|     |     |     | HAccuracywithaprobabilityofatleast95%. |                  |                | Thevalueisclippedto |                  |
65534=655.34m
u2 0.01m 2-sigma vertical accuracy. The vertical distance between the true
| VAccuracy |     | 65535 |                                        |                  |          |                     |                  |
| --------- | --- | ----- | -------------------------------------- | ---------------- | -------- | ------------------- | ---------------- |
|           |     |       | position                               | and the computed | position | is expected         | to be lower than |
|           |     |       | VAccuracywithaprobabilityofatleast95%. |                  |          | Thevalueisclippedto |                  |
65534=655.34m.
| Misc | u1  |     | Bitfieldcontainingmiscellaneousflags: |     |     |     |     |
| ---- | --- | --- | ------------------------------------- | --- | --- | --- | --- |
Bit0: InDGNSSorRTKmode,setifthebaselinepointstothebase
| Rev2 |     |     |     | stationARP.Unsetifitpointstotheantennaphasecenter, |     |     |     |
| ---- | --- | --- | --- | -------------------------------------------------- | --- | --- | --- |
orifunknown.
|     |     |     | Bit1: | Set if the phase | center offset | is compensated | for at the |
| --- | --- | --- | ----- | ---------------- | ------------- | -------------- | ---------- |
rover,unsetifnotorunknown.
Bit2: Proprietary.
Bit3: Proprietary.
Bits4-5: Proprietary.
Bits6-7: Flagindicatingwhetherthemarkerpositionreportedinthis
|     |     |     |     | block is also | the ARP position | (i.e. whether | the ARP-to- |
| --- | --- | --- | --- | ------------- | ---------------- | ------------- | ----------- |
markeroffsetprovidedwiththesetAntennaOffsetcom-
mandiszeroornot)
0: Unknown
1: TheARP-to-markeroffsetiszero
2: TheARP-to-markeroffsetisnotzero
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- | --- |
328

4SBFReference
| PosCovCartesianNumber: |     |            | 5905                                    |     |     |     |
| ---------------------- | --- | ---------- | --------------------------------------- | --- | --- | --- |
|                        |     | "OnChange" | interval:defaultPVToutputrate(see4.1.8) |     |     |     |
Thisblockcontainstheelementsofthesymmetricvariance-covariancematrixoftheposition
expressed relative to the Cartesian axes of the coordinate system datum requested by the
user:
|     |     |     |     |    |     |     |
| --- | --- | ---- | --- | --- | --- | --- |
|     |     | σ2 σ | σ σ |     |     |     |
x xy xz xb
|     |     |         |          |    |     |     |
| --- | --- | -------- | -------- | --- | --- | --- |
|     |     | σ       | σ2 σ σ   |    |     |     |
|     |     |  yx     | y yz yb |     |     |     |
|     |     |         |          |    |     |     |
|     |     |         | σ2       |    |     |     |
|     |     |  σ zx σ | zy σ zb |     |     |     |
z
|     |     |    |     |    |     |     |
| --- | --- | --- | --- | --- | --- | --- |
σ2
|     |     | σ bx σ | by σ bz |     |     |     |
| --- | --- | ------ | ------- | --- | --- | --- |
b
This variance-covariance matrix contains an indication of the accuracy of the estimated
parameters (see diagonal elements) and the correlation between these estimates (see
off-diagonalelements). Notethatthevariancesandcovariancesareestimated: theyarenot
necessarilyindicativeoftheactualscatterofthepositionestimatesatagivensite.
The position variance results from the propagation of all pseudorange variances using
the observation geometry. The receiver implements a stochastic error model for individual
measurements,basedonparameterssuchastheC/N ,thesatelliteelevation,thepseudor-
0
angetype,theURAofthebroadcastephemerisandtheionosphericmodel.
If the ellipsoidal height is not estimated (2D-mode), all components of the variance-
covariancematrixareundefinedandsettotheirDo-Not-Usevalue.
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
c1
Sync2
| CRC    | u2                  | BlockHeader,see4.1.1 |     |     |     |     |
| ------ | ------------------- | -------------------- | --- | --- | --- | --- |
| ID     | u2                  |                      |     |     |     |     |
| Length | u2 1byte            |                      |     |     |     |     |
| TOW    | u4 0.001s4294967295 |                      |     |     |     |     |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535                                       |     |     |     |     |
| --- | -------- | ------------------------------------------- | --- | --- | --- | --- |
|     | u1       | BitfieldindicatingtheGNSSPVTmode,asfollows: |     |     |     |     |
Mode
Bits0-3:typeofPVTsolution:
|     |     |     | 0: No GNSS | PVT available | (the Error | field indicates the |
| --- | --- | --- | ---------- | ------------- | ---------- | ------------------- |
causeoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5:Reserved
|     |     | Bit6: | Set if the user | has entered                                | the command | setPVTMode, |
| --- | --- | ----- | --------------- | ------------------------------------------ | ----------- | ----------- |
|     |     |       | Static, ,       | autoandthereceiverisstillintheprocessofde- |             |             |
terminingitsfixedposition.
Bit7: 2D/3Dflag: setin2Dmode(heightassumedconstantandnot
computed).
329

4SBFReference
| Error | u1  | PVTerrorcode.Thefollowingvaluesaredefined: |
| ----- | --- | ------------------------------------------ |
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
| Cov_xx | f4 1m2 | −2·1010 Varianceofthexestimate             |
| ------ | ------ | ------------------------------------------ |
| Cov_yy | f4 1m2 | −2·1010 Varianceoftheyestimate             |
| Cov_zz | f4 1m2 | −2·1010 Varianceofthezestimate             |
| Cov_bb | f4 1m2 | −2·1010 Varianceoftheclockbiasestimate     |
| Cov_xy | f4 1m2 | −2·1010 Covariancebetweenthexandyestimates |
| Cov_xz | f4 1m2 | −2·1010 Covariancebetweenthexandzestimates |
Cov_xb f4 1m2 −2·1010 Covariancebetweenthexandclockbiasestimates
| Cov_yz | f4 1m2 | −2·1010 Covariancebetweentheyandzestimates |
| ------ | ------ | ------------------------------------------ |
Cov_yb f4 1m2 −2·1010 Covariancebetweentheyandclockbiasestimates
Cov_zb f4 1m2 −2·1010 Covariancebetweenthezandclockbiasestimates
| Padding | u1[..] | Paddingbytes,see4.1.5 |
| ------- | ------ | --------------------- |
330

4SBFReference
PosCovGeodeticNumber: 5906
"OnChange" interval:defaultPVToutputrate(see4.1.8)
Thisblockcontainstheelementsofthesymmetricvariance-covariancematrixoftheposition
expressedinthegeodeticcoordinatesinthedatumrequestedbytheuser:
 
σ2 σ σ σ
ϕ ϕλ ϕh ϕb
 
σ σ2 σ σ 
 λϕ λ λh λb
 
 σ σ σ2 σ 
 hϕ hλ h hb
 
σ σ σ σ2
bϕ bλ bh b
Please refer to the PosCovCartesian block description for a general explanation of the
contents.
Note that the units of measure for all the variances and covariances, for height as well
asforlatitudeandlongitude,arem2 foreaseofinterpretation.
If the ellipsoidal height is not estimated (2D-mode), all height related components of
thevariance-covariancematrixareundefinedandsettotheirDo-Not-Usevalue.
331

4SBFReference
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |     |     |     |
| --- | --- | -------------------- | --- | --- | --- | --- |
| ID  | u2  |                      |     |     |     |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- | --- |
Receivertimestamp,see4.1.3
| WNc  | u2 1week | 65535                                       |     |     |     |     |
| ---- | -------- | ------------------------------------------- | --- | --- | --- | --- |
| Mode | u1       | BitfieldindicatingtheGNSSPVTmode,asfollows: |     |     |     |     |
Bits0-3:typeofPVTsolution:
|     |     |     | 0: No GNSS | PVT available | (the Error | field indicates the |
| --- | --- | --- | ---------- | ------------- | ---------- | ------------------- |
causeoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5:Reserved
|     |     | Bit6: | Set if the user | has entered                                | the command | setPVTMode, |
| --- | --- | ----- | --------------- | ------------------------------------------ | ----------- | ----------- |
|     |     |       | Static, ,       | autoandthereceiverisstillintheprocessofde- |             |             |
terminingitsfixedposition.
Bit7: 2D/3Dflag: setin2Dmode(heightassumedconstantandnot
computed).
| Error | u1  | PVTerrorcode.Thefollowingvaluesaredefined: |     |     |     |     |
| ----- | --- | ------------------------------------------ | --- | --- | --- | --- |
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
| Cov_latlat | f4 1m2 | −2·1010 Varianceofthelatitudeestimate  |     |     |     |     |
| ---------- | ------ | -------------------------------------- | --- | --- | --- | --- |
|            | f4 1m2 | −2·1010 Varianceofthelongitudeestimate |     |     |     |     |
Cov_lonlon
|     | f4 1m2 | −2·1010 Varianceoftheheightestimate |     |     |     |     |
| --- | ------ | ----------------------------------- | --- | --- | --- | --- |
Cov_hgthgt
| Cov_bb | f4 1m2 | −2·1010 Varianceoftheclock-biasestimate |     |     |     |     |
| ------ | ------ | --------------------------------------- | --- | --- | --- | --- |
Cov_latlon f4 1m2 −2·1010 Covariancebetweenthelatitudeandlongitudeestimates
Cov_lathgt f4 1m2 −2·1010 Covariancebetweenthelatitudeandheightestimates
Cov_latb f4 1m2 −2·1010 Covariancebetweenthelatitudeandclock-biasestimates
Cov_lonhgt f4 1m2 −2·1010 Covariancebetweenthelongitudeandheightestimates
Cov_lonb f4 1m2 −2·1010 Covariancebetweenthelongitudeandclock-biasestimates
|     | f4 1m2 | −2·1010 Covariancebetweentheheightandclock-biasestimates |     |     |     |     |
| --- | ------ | -------------------------------------------------------- | --- | --- | --- | --- |
Cov_hb
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- | --- |
332

4SBFReference
| VelCovCartesianNumber: |     |            | 5907                                    |     |     |
| ---------------------- | --- | ---------- | --------------------------------------- | --- | --- |
|                        |     | "OnChange" | interval:defaultPVToutputrate(see4.1.8) |     |     |
Thisblockcontainstheelementsofthesymmetricvariance-covariancematrixofthevelocity
expressed in the Cartesian coordinates of the coordinate system datum requested by the
user:
|     |     |    |     |    |     |
| --- | --- | --- | --- | --- | --- |
σ2
|     |     |        | σ σ       | σ      |     |
| --- | --- | ------ | --------- | ------ | --- |
|     |     | vx     | vxvy vxvz | vxd    |     |
|     |     |       |           |       |     |
|     |     | σ     | σ2        |       |     |
|     |     |        | σ         | σ      |     |
|     |     |  vyvx | vy vyvz   | vyd   |     |
|     |     |       |           |       |     |
|     |     |       |           |       |     |
|     |     |  σ    | σ σ2      | σ vzd |     |
|     |     | vzvx   | vzvy vz   |        |     |
|     |     |       |           |       |     |
|     |     | σ      | σ σ       | σ2     |     |
|     |     | dvx    | dvy dvz   | d      |     |
Please refer to the PosCovCartesian block description for a general explanation of the
contents.
If the up-velocity is not estimated (2D-mode), all components of the variance-covariance
matrixareundefinedandsettotheirDo-Not-Usevalue.
| Parameter | Type Units | Do-Not-Use |                      | Description |     |
| --------- | ---------- | ---------- | -------------------- | ----------- | --- |
| Sync1     | c1         |            |                      |             |     |
| Sync2     | c1         |            |                      |             |     |
|           | u2         |            | BlockHeader,see4.1.1 |             |     |
CRC
| ID     | u2        |            |     |     |     |
| ------ | --------- | ---------- | --- | --- | --- |
| Length | u2 1byte  |            |     |     |     |
| TOW    | u4 0.001s | 4294967295 |     |     |     |
Receivertimestamp,see4.1.3
| WNc  | u2 1week | 65535 |                                             |     |     |
| ---- | -------- | ----- | ------------------------------------------- | --- | --- |
| Mode | u1       |       | BitfieldindicatingtheGNSSPVTmode,asfollows: |     |     |
Bits0-3:typeofPVTsolution:
|     |     |     | 0:  | NoGNSSPVTavailable(theErrorfieldindicatesthe |     |
| --- | --- | --- | --- | -------------------------------------------- | --- |
causeoftheabsenceofthePVTsolution)
|     |     |     | 1:  | Stand-AlonePVT                     |     |
| --- | --- | --- | --- | ---------------------------------- | --- |
|     |     |     | 2:  | DifferentialPVT                    |     |
|     |     |     | 3:  | Fixedlocation                      |     |
|     |     |     | 4:  | RTKwithfixedambiguities            |     |
|     |     |     | 5:  | RTKwithfloatambiguities            |     |
|     |     |     | 6:  | SBASaidedPVT                       |     |
|     |     |     | 7:  | moving-baseRTKwithfixedambiguities |     |
|     |     |     | 8:  | moving-baseRTKwithfloatambiguities |     |
|     |     |     | 9:  | Reserved                           |     |
|     |     |     | 10: | PrecisePointPositioning(PPP)       |     |
|     |     |     | 12: | Reserved                           |     |
Bits4-5:Reserved
|     |     |     | Bit6: Set if the | user has entered the command              | setPVTMode, |
| --- | --- | --- | ---------------- | ----------------------------------------- | ----------- |
|     |     |     | Static,          | , autoandthereceiverisstillintheprocessof |             |
determiningitsfixedposition.
Bit7: 2D/3Dflag:setin2Dmode(heightassumedconstantandnot
computed).
| Error | u1  |     | PVTerrorcode.Thefollowingvaluesaredefined: |     |     |
| ----- | --- | --- | ------------------------------------------ | --- | --- |
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
333

4SBFReference
| Cov_VxVx | f4 1m2/s2 | −2·1010 Varianceofthex-velocityestimate              |
| -------- | --------- | ---------------------------------------------------- |
| Cov_VyVy | f4 1m2/s2 | −2·1010 Varianceofthey-velocityestimate              |
| Cov_VzVz | f4 1m2/s2 | −2·1010 Varianceofthez-velocityestimate              |
| Cov_DtDt | f4 1m2/s2 | −2·1010 Varianceoftheclockdriftestimate              |
|          | f4 1m2/s2 | −2·1010 Covariancebetweenthex-andy-velocityestimates |
Cov_VxVy
Cov_VxVz f4 1m2/s2 −2·1010 Covariancebetweenthex-andz-velocityestimates
Cov_VxDt f4 1m2/s2 −2·1010 Covariancebetweenthex-velocityandtheclockdriftestimates
Cov_VyVz f4 1m2/s2 −2·1010 Covariancebetweenthey-andz-velocityestimates
Cov_VyDt f4 1m2/s2 −2·1010 Covariancebetweenthey-velocityandtheclockdriftestimates
Cov_VzDt f4 1m2/s2 −2·1010 Covariancebetweenthez-velocityandtheclockdriftestimates
| Padding | u1[..] | Paddingbytes,see4.1.5 |
| ------- | ------ | --------------------- |
334

4SBFReference
| VelCovGeodeticNumber: |            |     | 5908                                    |     |     |
| --------------------- | ---------- | --- | --------------------------------------- | --- | --- |
|                       | "OnChange" |     | interval:defaultPVToutputrate(see4.1.8) |     |     |
Thisblockcontainstheelementsofthesymmetricvariance-covariancematrixofthevelocity
expressedinthegeodeticcoordinatesinthedatumrequestedbytheuser:
|     |     |    |     |    |     |
| --- | --- | --- | --- | --- | --- |
σ2
|     |     |           | σ v v σ v v | σ      |     |
| --- | --- | --------- | ----------- | ------ | --- |
|     |     | v N       | N E N U     | v N d  |     |
|     |     |          |             |       |     |
|     |     | σ        | σ2          |       |     |
|     |     |           | σ           | σ      |     |
|     |     |  v E v N | v E v E v U | v E d |     |
|     |     |          |             |       |     |
|     |     |          |             |       |     |
|     |     |  σ       | σ σ2        | σ d   |     |
|     |     | v U v N   | v U v E v U | v U    |     |
|     |     |          |             |       |     |
|     |     | σ         | σ σ         | σ2     |     |
|     |     | dv N      | dv E dv U   | d      |     |
Please refer to the PosCovCartesian block description for a general explanation of the
contents.
If the up-velocity is not estimated (2D-mode), all up-velocity related components of the
variance-covariancematrixareundefinedandsettotheirDo-Not-Usevalue.
| Parameter | Type Units | Do-Not-Use |                      | Description |     |
| --------- | ---------- | ---------- | -------------------- | ----------- | --- |
| Sync1     | c1         |            |                      |             |     |
| Sync2     | c1         |            |                      |             |     |
| CRC       | u2         |            | BlockHeader,see4.1.1 |             |     |
| ID        | u2         |            |                      |             |     |
| Length    | u2 1byte   |            |                      |             |     |
u4 0.001s
| TOW |     | 4294967295 |     |     |     |
| --- | --- | ---------- | --- | --- | --- |
Receivertimestamp,see4.1.3
| WNc  | u2 1week | 65535 |                                             |     |     |
| ---- | -------- | ----- | ------------------------------------------- | --- | --- |
| Mode | u1       |       | BitfieldindicatingtheGNSSPVTmode,asfollows: |     |     |
Bits0-3:typeofPVTsolution:
|     |     |     | 0: NoGNSSPVTavailable(theErrorfieldindicatesthe |     |     |
| --- | --- | --- | ----------------------------------------------- | --- | --- |
causeoftheabsenceofthePVTsolution)
|     |     |     | 1: Stand-AlonePVT                     |     |     |
| --- | --- | --- | ------------------------------------- | --- | --- |
|     |     |     | 2: DifferentialPVT                    |     |     |
|     |     |     | 3: Fixedlocation                      |     |     |
|     |     |     | 4: RTKwithfixedambiguities            |     |     |
|     |     |     | 5: RTKwithfloatambiguities            |     |     |
|     |     |     | 6: SBASaidedPVT                       |     |     |
|     |     |     | 7: moving-baseRTKwithfixedambiguities |     |     |
|     |     |     | 8: moving-baseRTKwithfloatambiguities |     |     |
|     |     |     | 9: Reserved                           |     |     |
|     |     |     | 10: PrecisePointPositioning(PPP)      |     |     |
|     |     |     | 12: Reserved                          |     |     |
Bits4-5:Reserved
|     |     |     | Bit6: Set if the | user has entered the command              | setPVTMode, |
| --- | --- | --- | ---------------- | ----------------------------------------- | ----------- |
|     |     |     | Static,          | , autoandthereceiverisstillintheprocessof |             |
determiningitsfixedposition.
Bit7: 2D/3Dflag:setin2Dmode(heightassumedconstantandnot
computed).
| Error | u1  |     | PVTerrorcode.Thefollowingvaluesaredefined: |     |     |
| ----- | --- | --- | ------------------------------------------ | --- | --- |
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
335

4SBFReference
| Cov_VnVn | f4 1m2/s2 | −2·1010 Varianceofthenorth-velocityestimate                 |
| -------- | --------- | ----------------------------------------------------------- |
| Cov_VeVe | f4 1m2/s2 | −2·1010 Varianceoftheeast-velocityestimate                  |
| Cov_VuVu | f4 1m2/s2 | −2·1010 Varianceoftheup-velocityestimate                    |
| Cov_DtDt | f4 1m2/s2 | −2·1010 Varianceoftheclockdriftestimate                     |
|          | f4 1m2/s2 | −2·1010 Covariancebetweenthenorth-andeast-velocityestimates |
Cov_VnVe
Cov_VnVu f4 1m2/s2 −2·1010 Covariancebetweenthenorth-andup-velocityestimates
Cov_VnDt f4 1m2/s2 −2·1010 Covariancebetweenthenorth-velocityandclockdriftestimates
Cov_VeVu f4 1m2/s2 −2·1010 Covariancebetweentheeast-andup-velocityestimates
Cov_VeDt f4 1m2/s2 −2·1010 Covariancebetweentheeast-velocityandclockdriftestimates
Cov_VuDt f4 1m2/s2 −2·1010 Covariancebetweentheup-velocityandclockdriftestimates
| Padding | u1[..] | Paddingbytes,see4.1.5 |
| ------- | ------ | --------------------- |
336

4SBFReference
| DOPNumber: |                                         | 4001 |     |     |     |
| ---------- | --------------------------------------- | ---- | --- | --- | --- |
| "OnChange" | interval:defaultPVToutputrate(see4.1.8) |      |     |     |     |
This block contains both Dilution of Precision (DOP) values and SBAS protection levels. The
DOPvaluesresultfromatraceoftheunitpositionvariance-covariancematrices:
(cid:112)
|     | Position | Dilution of | Precision: | PDOP | = Q +Q +Q |
| --- | -------- | ----------- | ---------- | ---- | --------- |
xx yy zz
(cid:112)
|     | Time Dilution | of Precision: |     | TDOP | = Q bb |
| --- | ------------- | ------------- | --- | ---- | ------ |
(cid:112)
|     | Horizontal | Dilution | of Precision: | HDOP | = Q +Q |
| --- | ---------- | -------- | ------------- | ---- | ------ |
λλ ϕϕ
(cid:112)
|     | Vertical | Dilution of | Precision: | VDOP | = Q |
| --- | -------- | ----------- | ---------- | ---- | --- |
hh
In these equations, the matrix is the inverse of the unweighted normal matrix used for
Q
the computation of the position. The normal matrix equals the product of the geometry
matrix A with its transpose (AtA). The term "unweighted" implies that the DOP factor only
addressestheeffectofthegeometricfactorsonthequalityoftheposition.
The DOP values can be used to interpret the current constellation geometry. This is
an important parameter for the quality of the position fix: the DOP parameter is the
propagation factor of the pseudorange variance. For example, if an error of 5 m is present
in the pseudorange, it will propagate into the horizontal plane with a factor expressed by
theHDOP.HencealowDOPvalueindicatesthatthesatellitesusedforthepositionfixresult
in a low multiplication of the systematic ranging errors. A value of six (6) for the PDOP is
generallyconsideredasthemaximumvalueallowedforanacceptablepositioncomputation.
The horizontal and vertical protection levels (HPL and VPL) indicate the integrity of the
computed horizontal and vertical position components as per the DO 229 specification.
In SBAS-aided PVT mode (see the Mode field of the PVTCartesian SBF block), HPL and
VPL are based upon the error estimates provided by SBAS. Otherwise they are based upon
internalposition-modedependenterrorestimates.
| Parameter | Type | Units Do-Not-Use |     |     | Description |
| --------- | ---- | ---------------- | --- | --- | ----------- |
c1
Sync1
| Sync2 | c1  |     |                      |     |     |
| ----- | --- | --- | -------------------- | --- | --- |
| CRC   | u2  |     | BlockHeader,see4.1.1 |     |     |
u2
ID
| Length | u2  | 1byte            |     |     |     |
| ------ | --- | ---------------- | --- | --- | --- |
| TOW    | u4  | 0.001s4294967295 |     |     |     |
Receivertimestamp,see4.1.3
u2 1week
| WNc |     | 65535 |     |     |     |
| --- | --- | ----- | --- | --- | --- |
NrSV u1 0 TotalnumberofsatellitesusedintheDOPcomputation,or0iftheDOP
informationisnotavailable(inthatcase,thexDOPfieldsareallsetto0)
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
|      | u2  |        | If0,PDOPnotavailable,otherwisedivideby100toobtainPDOP. |     |     |
| ---- | --- | ------ | ------------------------------------------------------ | --- | --- |
| PDOP |     | 0.01 0 |                                                        |     |     |
TDOP u2 If0,TDOPnotavailable,otherwisedivideby100toobtainTDOP.
|     |     | 0.01 0 |     |     |     |
| --- | --- | ------ | --- | --- | --- |
HDOP u2 0.01 0 If0,HDOPnotavailable,otherwisedivideby100toobtainHDOP.
VDOP u2 0.01 0 If0,VDOPnotavailable,otherwisedivideby100toobtainVDOP.
HPL f4 1m −2·1010 HorizontalProtectionLevel(seetheDO229standard).
VPL f4 1m −2·1010 VerticalProtectionLevel(seetheDO229standard).
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |
| ------- | ------ | --- | --------------------- | --- | --- |
337

4SBFReference
PosCartNumber: 4044
"OnChange" interval:defaultPVToutputrate(see4.1.8)
This block contains the absolute and relative (relative to the nearest base station) position
at the time specified in the TOW and WNc fields. The time of applicability is specified in the
receivertimeframe.
The absolute position (X, Y, Z) is reported in a Cartesian coordinate system using the
datum indicated in the Datum field. The position is that of the marker. The ARP-to-marker
offsetissetthroughthecommandsetAntennaOffset.
For highest accuracy, the receiver tries to compute the baseline (Base2RoverX,
Base2RoverY, Base2RoverZ) from rover ARP to base ARP. See the description of
theBaseVectorCartblockfordetails.
Accurate ARP-to-ARP baseline is guaranteed only if both bits 0 and 1 of the Misc field
areset. Otherwise,centimeter-leveloffsetsmayarisebecausethereceivercannotmakethe
distinctionbetweenphasecenterandARPpositions. Seesection2.5foradiscussiononthe
phasecenterandARPpositions.
This block also contains the variance-covariance information and DOP factors associ-
atedwiththeposition.
338

4SBFReference
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |     |     |     |
| --- | --- | -------------------- | --- | --- | --- | --- |
| ID  | u2  |                      |     |     |     |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- | --- |
Receivertimestamp,see4.1.3
| WNc  | u2 1week | 65535                                       |     |     |     |     |
| ---- | -------- | ------------------------------------------- | --- | --- | --- | --- |
| Mode | u1       | BitfieldindicatingtheGNSSPVTmode,asfollows: |     |     |     |     |
Bits0-3:typeofPVTsolution:
|     |     |     | 0: No GNSS | PVT available | (the Error | field indicates the |
| --- | --- | --- | ---------- | ------------- | ---------- | ------------------- |
causeoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5:Reserved
|     |     | Bit6: | Set if the user | has entered                                | the command | setPVTMode, |
| --- | --- | ----- | --------------- | ------------------------------------------ | ----------- | ----------- |
|     |     |       | Static, ,       | autoandthereceiverisstillintheprocessofde- |             |             |
terminingitsfixedposition.
Bit7: 2D/3Dflag: setin2Dmode(heightassumedconstantandnot
computed).
| Error | u1  | PVTerrorcode.Thefollowingvaluesaredefined: |     |     |     |     |
| ----- | --- | ------------------------------------------ | --- | --- | --- | --- |
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
| X   | f8 1m | −2·1010 XcoordinateincoordinateframespecifiedbyDatum |     |     |     |     |
| --- | ----- | ---------------------------------------------------- | --- | --- | --- | --- |
| Y   | f8 1m | −2·1010 YcoordinateincoordinateframespecifiedbyDatum |     |     |     |     |
| Z   | f8 1m | −2·1010 ZcoordinateincoordinateframespecifiedbyDatum |     |     |     |     |
|     | f8 1m | −2·1010 Xbaselinecomponent(frombasetorover)          |     |     |     |     |
Base2RoverX
Base2RoverY f8 1m −2·1010 Ybaselinecomponent(frombasetorover)
Base2RoverZ f8 1m −2·1010 Zbaselinecomponent(frombasetorover)
| Cov_xx | f4 1m2 | −2·1010 Varianceofthexestimate             |     |     |     |     |
| ------ | ------ | ------------------------------------------ | --- | --- | --- | --- |
| Cov_yy | f4 1m2 | −2·1010 Varianceoftheyestimate             |     |     |     |     |
| Cov_zz | f4 1m2 | −2·1010 Varianceofthezestimate             |     |     |     |     |
| Cov_xy | f4 1m2 | −2·1010 Covariancebetweenthexandyestimates |     |     |     |     |
|        | f4 1m2 | −2·1010 Covariancebetweenthexandzestimates |     |     |     |     |
Cov_xz
| Cov_yz | f4 1m2 | −2·1010 Covariancebetweentheyandzestimates |     |     |     |     |
| ------ | ------ | ------------------------------------------ | --- | --- | --- | --- |
PDOP u2 0.01 0 If0,PDOPnotavailable,otherwisedivideby100toobtainPDOP.
HDOP u2 0.01 0 If0,HDOPnotavailable,otherwisedivideby100toobtainHDOP.
VDOP u2 0.01 0 If0,VDOPnotavailable,otherwisedivideby100toobtainVDOP.
339

4SBFReference
Misc u1 Bitfieldcontainingmiscellaneousflags:
Bit0: InDGNSSorRTKmode, setifthebaselinepointstothebase
stationARP.Unsetifitpointstotheantennaphasecenter,orif
unknown.
Bit1: Setifthephasecenteroffsetiscompensatedforattherover,
unsetifnotorunknown.
Bit2: Proprietary.
Bit3: Proprietary.
Bits4-5:Proprietary.
Bits6-7:Flag indicating whether the marker position reported in this
blockisalsotheARPposition (i.e. whethertheARP-to-marker
offsetprovidedwiththesetAntennaOffsetcommandiszero
ornot)
0: Unknown
1: TheARP-to-markeroffsetiszero
2: TheARP-to-markeroffsetisnotzero
Reserved u1 Reservedforfutureuse.
AlertFlag u1 0 Bitfieldindicatingintegrityrelatedinformation:
Bits0-1:RAIMintegrityflag:
0: RAIMnotactive(integritynotmonitored)
1: RAIMintegritytestsuccessful
2: RAIMintegritytestfailed
3: Reserved
Bit2: setifintegrityhasfailedasperGalileoHPCA(HMIProbability
ComputationAlgorithm)
Bit3: setifGalileoionosphericstormflagisactive
Bit4: Reserved
Bits5-7:Reserved
Datum u1 255 Thisfielddefinesinwhichdatumthecoordinatesareexpressed:
0: WGS84/ITRS
19: DatumequaltothatusedbytheDGNSS/RTKbasestation
30: ETRS89(ETRF2000realization)
31: NAD83(2011),NorthAmericanDatum(2011)
32: NAD83(PA11),NorthAmericanDatum,Pacificplate(2011)
33: NAD83(MA11),NorthAmericanDatum,Marianasplate(2011)
34: GDA94(2010),GeocentricDatumofAustralia(2010)
35: GDA2020,GeocentricDatumofAustralia2020
36: JGD2011,JapaneseGeodeticDatum2011
250: Firstuser-defineddatum
251: Seconduser-defineddatum
NrSV u1 255 TotalnumberofsatellitesusedinthePVTcomputation.
WACorrInfo u1 0 Bitfieldprovidinginformationaboutwhichwideareacorrectionshave
beenapplied:
Bit0: setiforbitandsatelliteclockcorrectioninformationisused
Bit1: setifrangecorrectioninformationisused
Bit2: setifionosphericinformationisused
Bit3: setiforbitaccuracyinformationisused(UERE/SISA)
Bit4: setifDO229PrecisionApproachmodeisactive
Bits5-6:TypeofRTKcorrections:
0: UnknownornotinRTKmode
1: RTKwithphysicalbase
2: RTKwithvirtualbase
3: RTKfromSSRcorrections(PPP-RTK)
Bit7: Reserved
ReferenceId u2 65535 ThisfieldindicatesthereferenceIDofthedifferentialinformationused.
IncaseofDGNSSorRTKoperation,thisfieldistobeinterpretedasthe
basestationidentifier.InSBASoperation,thisfieldistobeinterpretedas
thePRNofthegeostationarysatelliteused(from120to158).Ifmultiple
basestationsormultiplegeostationarysatellitesareusedthevalueis
setto65534.
340

4SBFReference
MeanCorrAge u2 0.01s 65535 IncaseofDGNSSorRTK,thisfieldisthemeanageofthedifferentialcor-
rections.
IncaseofSBASoperation,thisfieldisthemeanageofthe’fastcorrec-
tions’providedbytheSBASsatellites.
IncaseofPPP,thisistheageofthelastreceivedclockororbitcorrection
message.
SignalInfo u4 BitfieldindicatingthetypeofGNSSsignalshavingbeenusedinthePVT
0
|     |     | computations.                                   | Ifabiti isset,thesignaltypehavingindexi | hasbeen |
| --- | --- | ----------------------------------------------- | --------------------------------------- | ------- |
|     |     | used. Thesignalnumbersarelistedinsection4.1.10. | Bit0(GPS-C/A)is                         |         |
theLSBofSignalInfo.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |
| ------- | ------ | --------------------- | --- | --- |
341

4SBFReference
PosLocalNumber: 4052
"OnChange" interval:defaultPVToutputrate(see4.1.8)
ThisblockcontainsthepositionatthetimespecifiedintheTOWandWNcfields. Thetimeof
applicabilityisspecifiedinthereceivertimeframe.
The position (Lat, Lon, Alt) relates to the local datum identified with the Datum field.
Thecoordinatetransformationtothelocaldatumisdoneusingparameterstransmittedby
theRTKserviceproviderinRTCMmessagetypesMT1021toMT1023.
The position is that of the marker. The ARP-to-marker offset is set through the com-
mandsetAntennaOffset.
If no position is available, the Error field indicates the cause of the unavailability and
allfieldsaftertheErrorfieldaresettotheirrespectiveDo-Not-Usevalues.
To be able to output a position in the PosLocal block, the receiver needs to have re-
ceived the relevant RTCM transformation messages (at least either MT1021 or MT1022 is
required). If they have not been received yet, the local position is not available and the
Errorfieldissettovalue17. Seealsosection2.4.7.
The corresponding RTCMDatum block provides information on the local datum name
and transformation quality indicators. The corresponding RTCMDatum block is the one of
whichtheDatumfieldmatchestheDatumfieldinthePosLocalblock.
342

4SBFReference
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |     |     |     |
| --- | --- | -------------------- | --- | --- | --- | --- |
| ID  | u2  |                      |     |     |     |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- | --- |
Receivertimestamp,see4.1.3
| WNc  | u2 1week | 65535                                       |     |     |     |     |
| ---- | -------- | ------------------------------------------- | --- | --- | --- | --- |
| Mode | u1       | BitfieldindicatingtheGNSSPVTmode,asfollows: |     |     |     |     |
Bits0-3:typeofPVTsolution:
|     |     |     | 0: No GNSS | PVT available | (the Error | field indicates the |
| --- | --- | --- | ---------- | ------------- | ---------- | ------------------- |
causeoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5:Reserved
|     |     | Bit6: | Set if the user | has entered                                | the command | setPVTMode, |
| --- | --- | ----- | --------------- | ------------------------------------------ | ----------- | ----------- |
|     |     |       | Static, ,       | autoandthereceiverisstillintheprocessofde- |             |             |
terminingitsfixedposition.
Bit7: 2D/3Dflag: setin2Dmode(heightassumedconstantandnot
computed).
| Error | u1  | PVTerrorcode.Thefollowingvaluesaredefined: |     |     |     |     |
| ----- | --- | ------------------------------------------ | --- | --- | --- | --- |
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
17: Datumtransformationparametersunknown
Lat f8 1rad −2·1010 Latitude,from−π/2to+π/2,positiveNorthofEquator
Lon f8 1rad −2·1010 Longitude,from−πto+π,positiveEastofGreenwich
f8 1m −2·1010 Height. SeetheHeightTypefieldofthecorrespondingRTCMDatum
Alt
blockfortheinterpretationoftheheight.
Datum u1 Referenceframetowhichthepositionrelate. Ifthevalueisinthe20
to24range,thecorrespondingdatumparameterscanbefoundinthe
RTCMDatumblockhavingamatchingDatumfield.
Value25correspondstothelocalcoordinatereferencesystemselected
withthesetLocalCoordOperationcommand.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- | --- |
343

4SBFReference
PosProjectedNumber: 4094
"OnChange" interval:defaultPVToutputrate(see4.1.8)
ThisblockcontainstheprojectedcoordinatesatthetimespecifiedintheTOWandWNcfields.
Thetimeofapplicabilityisspecifiedinthereceivertimeframe.
The coordinates (Northing, Easting, Alt) relate to the local datum identified with the
Datum field. The coordinate transformation and projection is done using parameters
transmittedbytheRTKserviceproviderinRTCMmessagetypesMT1021toMT1027.
The position is that of the marker. The ARP-to-marker offset is set through the com-
mandsetAntennaOffset.
If no position is available, the Error field indicates the cause of the unavailability and
allfieldsaftertheErrorfieldaresettotheirrespectiveDo-Not-Usevalues.
To be able to output a position in the PosProjected block, the receiver needs to
havereceivedatleastoneRTCMmessageintheMT1025toMT1027range. Ifnoneofthese
messages is sent out by the service provider, or if they have not been received yet, the
projectedpositionisnotavailableandtheErrorfieldissettovalue17.Seealsosection2.4.7.
The corresponding RTCMDatum block provides information on the local datum name
and transformation/projection quality indicators. The corresponding RTCMDatum block is
theoneofwhichtheDatumfieldmatchestheDatumfieldinthePosProjectedblock.
344

4SBFReference
Parameter Type Units Do-Not-Use Description
Sync1 c1
Sync2 c1
CRC u2 BlockHeader,see4.1.1
ID u2
Length u2 1byte
TOW u4 0.001s4294967295
Receivertimestamp,see4.1.3
WNc u2 1week 65535
Mode u1 BitfieldindicatingtheGNSSPVTmode,asfollows:
Bits0-3:typeofPVTsolution:
0: No GNSS PVT available (the Error field indicates the
causeoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5:Reserved
Bit6: Set if the user has entered the command setPVTMode,
Static, , autoandthereceiverisstillintheprocessofde-
terminingitsfixedposition.
Bit7: 2D/3Dflag: setin2Dmode(heightassumedconstantandnot
computed).
Error u1 PVTerrorcode.Thefollowingvaluesaredefined:
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
17: Datumtransformationparametersunknown
Northing f8 1m −2·1010 Northingcoordinateintheplanegridrepresentation.
Easting f8 1m −2·1010 Eastingcoordinateintheplanegridrepresentation.
Alt f8 1m −2·1010 Height.IftheDatumfieldisinthe20to24range,seetheHeightType
fieldofthecorrespondingRTCMDatumblockfortheinterpretationofthe
height.
Datum u1 Referenceframetowhichthepositionrelate. Ifthevalueisinthe20
to24range,thecorrespondingdatumparameterscanbefoundinthe
RTCMDatumblockhavingamatchingDatumfield.
Value25correspondstothelocalcoordinatereferencesystemselected
withthesetLocalCoordOperationcommand.
Padding u1[..] Paddingbytes,see4.1.5
345

4SBFReference
BaseVectorCartNumber: 4043
"OnChange" interval:defaultPVToutputrate(see4.1.8)
The BaseVectorCart block contains the relative position and orientation of one or more
basestations,asseenfromtherover(i.e. thisreceiver). Therelativepositionisexpressedin
theCartesianX,Y,Zdirections.
For highest accuracy, the receiver tries to compute the baseline from rover antenna
reference point (ARP) to baseARP. This requires to compensate for the phase center offset
atboththebaseandtheroverantennas. Thisispossibleiftwoconditionsaremet:
• thebasestationmusttransmititsantennaparametersinRTCM2messagetypes23and
24orinRTCM3messagetypes1005/1006and1007/1008. OlderRTCM2messagesand
CMRdonotallowphasecenteroffsetcompensation.
• thebaseandroverantennatypesmustbelongtothelistreturnedbythecommand
lstAntennaInfo, overview. (see the description of the commands
andlstAntennaInfofordetails).
setAntennaOffset
Accurate ARP-to-ARP baseline is guaranteed only if both bits 0 and 1 of the Misc field are
set. Otherwise, centimeter-level offsets may arise because the receiver cannot make the
distinctionbetweenphasecenterandARPpositions. Seesection2.5foradiscussiononthe
phasecenterandARPpositions.
The block supports multi-base operation. It contains as many sub-blocks as available
base stations, each sub-block containing the baseline relative to a single base station
identifiedbytheReferenceIDfield.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
| Sync2     | c1         |            |             |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |
| ------ | ------------------- | --- | --- |
| ID     | u2                  |     |     |
| Length | u2 1byte            |     |     |
| TOW    | u4 0.001s4294967295 |     |     |
Receivertimestamp,see4.1.3
| WNc | u2 1week |     |     |
| --- | -------- | --- | --- |
65535
N u1 Numberofbaselinesforwhichrelativeposition,velocityanddirection
areprovidedinthisSBFblock,i.e. numberofVectorInfoCartsub-
blocks.IfNis0,therearenobaselineavailableforthisepoch.
| SBLength | u1 1byte | Lengthofonesub-block |     |
| -------- | -------- | -------------------- | --- |
VectorInfoCart ... ... AsuccessionofNVectorInfoCartsub-blocks,seedefinitionbelow
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
346

4SBFReference
VectorInfoCart sub-blockdefinition:
Parameter Type Units Do-Not-Use Description
nrSV u1 Numberofsatellitesforwhichcorrectionsareavailablefromthe
basestationidentifiedbytheReferenceIDfield.
Error u1 PVTerrorcode.Thefollowingvaluesaredefined:
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: Ambiguitiesnotfixedanduserrequestedtoonlyoutput
RTK-fixedpositions
Mode u1 BitfieldindicatingtheGNSSPVTmode,asfollows:
Bits0-3:typeofPVTsolution:
0: NoGNSSPVTavailable(theErrorfieldindicates
thecauseoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5:Reserved
Bit6: SetiftheuserhasenteredthecommandsetPVTMode,
Static, , autoandthereceiverisstillintheprocess
ofdeterminingitsfixedposition.
Bit7: 2D/3Dflag:setin2Dmode(heightassumedconstantand
notcomputed).
Misc u1 Bitfieldcontainingmiscellaneousflags:
Bit0: SetifthebaselinepointstothebasestationARP.Unsetif
itpointstotheantennaphasecenter,orifunknown.
Bit1: Setifthephasecenteroffsetiscompensatedforatthe
rover(i.e.thebaselinestartsfromtheantennaARP),unset
ifnotorunknown.
Bit2: Proprietary.
Bit3: Proprietary.
Bits4-5:Proprietary.
Bits6-7:Reserved
DeltaX f8 1m −2·1010 Xbaselinecomponent(fromrovertobase)
DeltaY f8 1m −2·1010 Ybaselinecomponent(fromrovertobase)
DeltaZ f8 1m −2·1010 Zbaselinecomponent(fromrovertobase)
DeltaVx f4 1m/s −2·1010 Xvelocityofbasewithrespecttorover
DeltaVy f4 1m/s −2·1010 Yvelocityofbasewithrespecttorover
DeltaVz f4 1m/s −2·1010 Zvelocityofbasewithrespecttorover
Azimuth u2 0.01degrees65535 Azimuthofthebasestation(from0to360◦,increasingtowards
east)
Elevation i2 0.01degrees−32768 Elevationofthebasestation(from-90◦to90◦)
ReferenceID u2 BasestationID
347

4SBFReference
CorrAge u2 0.01s 65535 Ageoftheoldestdifferentialcorrectionusedforthisbaselinecom-
putation.
SignalInfo u4 0 Bit field indicating the GNSS signals for which differential
|     |     | corrections             | are available from                    | the base station | identified by |
| --- | --- | ----------------------- | ------------------------------------- | ---------------- | ------------- |
|     |     | ReferenceID.Ifbiti      | isset,correctionsforthesignaltypehav- |                  |               |
|     |     | ingindexi areavailable. | Thesignalnumbersarelistedinsection    |                  |               |
4.1.10.Bit0(GPS-C/A)istheLSBofSignalInfo.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
348

4SBFReference
| BaseVectorGeodNumber: |     |            | 4028                                    |     |
| --------------------- | --- | ---------- | --------------------------------------- | --- |
|                       |     | "OnChange" | interval:defaultPVToutputrate(see4.1.8) |     |
The BaseVectorGeod block contains the relative position and orientation of one or more
basestations,asseenfromtherover(i.e. thisreceiver). Therelativepositionisexpressedin
theEast-North-Updirections.
For highest accuracy, the receiver tries to compute the baseline from rover antenna
reference point (ARP) to base ARP. See the description of the block for
BaseVectorCart
details.
Accurate ARP-to-ARP baseline is guaranteed only if both bits 0 and 1 of the Misc field
areset. Otherwise,centimeter-leveloffsetsmayarisebecausethereceivercannotmakethe
distinctionbetweenphasecenterandARPpositions. Seesection2.5foradiscussiononthe
phasecenterandARPpositions.
The block supports multi-base operation. It contains as many sub-blocks as available
base stations, each sub-block containing the baseline coordinates relative to a single base
stationidentifiedbytheReferenceIDfield.
| Parameter | Type Units | Do-Not-Use |     | Description |
| --------- | ---------- | ---------- | --- | ----------- |
| Sync1     | c1         |            |     |             |
c1
Sync2
| CRC    | u2                  | BlockHeader,see4.1.1 |     |     |
| ------ | ------------------- | -------------------- | --- | --- |
| ID     | u2                  |                      |     |     |
| Length | u2 1byte            |                      |     |     |
| TOW    | u4 0.001s4294967295 |                      |     |     |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |
| --- | -------- | ----- | --- | --- |
u1 Numberofbaselinesforwhichrelativeposition,velocityanddirection
N
|     |     | areprovidedinthisSBFblock,i.e. |     | numberofVectorInfoGeodsub- |
| --- | --- | ------------------------------ | --- | -------------------------- |
blocks.IfNis0,therearenobaselineavailableforthisepoch.
| SBLength | u1 1byte | Lengthofonesub-block |     |     |
| -------- | -------- | -------------------- | --- | --- |
VectorInfoGeod ... ... AsuccessionofNVectorInfoGeodsub-blocks,seedefinitionbelow
| Padding        | u1[..]               | Paddingbytes,see4.1.5 |     |             |
| -------------- | -------------------- | --------------------- | --- | ----------- |
| VectorInfoGeod | sub-blockdefinition: |                       |     |             |
| Parameter      | Type Units           | Do-Not-Use            |     | Description |
NrSV u1 Numberofsatellitesforwhichcorrectionsareavailablefromthe
basestationidentifiedbytheReferenceIDfield.
| Error | u1  |     | PVTerrorcode.Thefollowingvaluesaredefined: |     |
| ----- | --- | --- | ------------------------------------------ | --- |
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: Ambiguitiesnotfixedanduserrequestedtoonlyoutput
RTK-fixedpositions
349

4SBFReference
Mode u1 BitfieldindicatingtheGNSSPVTmode,asfollows:
Bits0-3:typeofPVTsolution:
0: NoGNSSPVTavailable(theErrorfieldindicates
thecauseoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5:Reserved
Bit6: SetiftheuserhasenteredthecommandsetPVTMode,
Static, , autoandthereceiverisstillintheprocess
ofdeterminingitsfixedposition.
Bit7: 2D/3Dflag:setin2Dmode(heightassumedconstantand
notcomputed).
Misc u1 Bitfieldcontainingmiscellaneousflags:
Bit0: SetifthebaselinepointstothebasestationARP.Unsetif
itpointstotheantennaphasecenter,orifunknown.
Bit1: Setifthephasecenteroffsetiscompensatedforatthe
rover(i.e.thebaselinestartsfromtheantennaARP),unset
ifnotorunknown.
Bit2: Proprietary.
Bit3: Proprietary.
Bits4-5:Proprietary.
Bits6-7:Reserved
DeltaEast f8 1m −2·1010 Eastbaselinecomponent(fromrovertobase)
DeltaNorth f8 1m −2·1010 Northbaselinecomponent(fromrovertobase)
DeltaUp f8 1m −2·1010 Upbaselinecomponent(fromrovertobase)
DeltaVe f4 1m/s −2·1010 Eastvelocityofbasewithrespecttorover
DeltaVn f4 1m/s −2·1010 Northvelocityofbasewithrespecttorover
DeltaVu f4 1m/s −2·1010 Upvelocityofbasewithrespecttorover
Azimuth u2 0.01degrees65535 Azimuthofthebasestation(from0to360◦,increasingtowards
east)
Elevation i2 0.01degrees−32768 Elevationofthebasestation(from-90◦to90◦)
ReferenceID u2 BasestationID
CorrAge u2 0.01s 65535 Ageoftheoldestdifferentialcorrectionusedforthisbaselinecom-
putation.
SignalInfo u4 0 Bit field indicating the GNSS signals for which differential
corrections are available from the base station identified by
ReferenceID.Ifbiti isset,correctionsforthesignaltypehav-
ingindexi areavailable. Thesignalnumbersarelistedinsection
4.1.10.Bit0(GPS-C/A)istheLSBofSignalInfo.
Padding u1[..] Paddingbytes,see4.1.5
350

4SBFReference
PVTSupportNumber: 4076
"OnChange" interval:defaultPVToutputrate(see4.1.8)
Thisblockcontainsvariousinternalparametersthatcanbeusedformaintenanceandsup-
port.
Thedetaileddefinitionofthisblockisnotavailableinthisdocument.
351

4SBFReference
PVTSupportANumber: 4079
"OnChange" interval:defaultPVToutputrate(see4.1.8)
Thisblockcontainsvariousinternalparametersthatcanbeusedformaintenanceandsup-
port.
Thedetaileddefinitionofthisblockisnotavailableinthisdocument.
352

4SBFReference
EndOfPVTNumber: 5921
|     | "OnChange" | interval:defaultPVToutputrate(see4.1.8) |     |
| --- | ---------- | --------------------------------------- | --- |
This block marks the end of transmission of all PVT related blocks belonging to the same
epoch.
| Parameter | Type Units          | Do-Not-Use           | Description |
| --------- | ------------------- | -------------------- | ----------- |
| Sync1     | c1                  |                      |             |
| Sync2     | c1                  |                      |             |
| CRC       | u2                  | BlockHeader,see4.1.1 |             |
| ID        | u2                  |                      |             |
| Length    | u2 1byte            |                      |             |
| TOW       | u4 0.001s4294967295 |                      |             |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
u1[..] Paddingbytes,see4.1.5
Padding
353

4SBFReference
| 4.2.10          | GNSS       | Attitude                                | Blocks |     |     |     |
| --------------- | ---------- | --------------------------------------- | ------ | --- | --- | --- |
| AttEulerNumber: |            |                                         | 5938   |     |     |     |
|                 | "OnChange" | interval:defaultPVToutputrate(see4.1.8) |        |     |     |     |
TheAttEulerblockcontainstheEulerangles(pitch,rollandheading)atthetimespecified
intheTOWandWNcfields(inthereceivertimeframe).
| Parameter | Type | Units Do-Not-Use |     |     | Description |     |
| --------- | ---- | ---------------- | --- | --- | ----------- | --- |
| Sync1     | c1   |                  |     |     |             |     |
c1
Sync2
| CRC | u2  |       | BlockHeader,see4.1.1 |     |     |     |
| --- | --- | ----- | -------------------- | --- | --- | --- |
| ID  | u2  |       |                      |     |     |     |
|     | u2  | 1byte |                      |     |     |     |
Length
| TOW | u4  | 0.001s 4294967295 |     |     |     |     |
| --- | --- | ----------------- | --- | --- | --- | --- |
Receivertimestamp,see4.1.3
| WNc | u2  | 1week 65535 |     |     |     |     |
| --- | --- | ----------- | --- | --- | --- | --- |
NrSV u1 255 Theaverageoverallantennasofthenumberofsatellitescurrently
includedintheattitudecalculations.
Error u1 Bitfieldprovidingerrorinformation.Foreachantennabaseline,two
bitsareusedtoprovideerrorinformation:
Bits0-1:ErrorcodeforMain-Aux1baseline:
|     |     |     | 0:  | Noerror               |     |     |
| --- | --- | --- | --- | --------------------- | --- | --- |
|     |     |     | 1:  | Notenoughmeasurements |     |     |
|     |     |     | 2:  | Reserved              |     |     |
|     |     |     | 3:  | Reserved              |     |     |
Bits2-3:ErrorcodeforMain-Aux2baseline,samedefinitionasbit
0-1.
Bits4-6:Reserved
Bit7: SetwhenGNSS-basedattitudenotrequestedbyuser. In
thatcase,theotherbitsareallzero.
| Mode | u2  |     | Attitudemodecode: |     |     |     |
| ---- | --- | --- | ----------------- | --- | --- | --- |
0: Noattitude
1: Heading,pitch(roll=0),auxantennapositionsobtainedwith
floatambiguities
2: Heading,pitch(roll=0),auxantennapositionsobtainedwith
fixedambiguities
|     |     |     | 3: Heading, | pitch, roll, | aux antenna positions | obtained with |
| --- | --- | --- | ----------- | ------------ | --------------------- | ------------- |
floatambiguities
|     |     |     | 4: Heading, | pitch, roll, | aux antenna positions | obtained with |
| --- | --- | --- | ----------- | ------------ | --------------------- | ------------- |
fixedambiguities
Reserved u2 Reservedforfutureuse,tobeignoredbydecodingsoftware
| Heading | f4  | 1degree −2·1010  | Heading                     |     |     |     |
| ------- | --- | ---------------- | --------------------------- | --- | --- | --- |
| Pitch   | f4  | 1degree −2·1010  | Pitch                       |     |     |     |
| Roll    | f4  | 1degree −2·1010  | Roll                        |     |     |     |
|         | f4  | 1degree/s−2·1010 | Rateofchangeofthepitchangle |     |     |     |
PitchDot
| RollDot    | f4     | 1degree/s−2·1010 | Rateofchangeoftherollangle    |     |     |     |
| ---------- | ------ | ---------------- | ----------------------------- | --- | --- | --- |
| HeadingDot | f4     | 1degree/s−2·1010 | Rateofchangeoftheheadingangle |     |     |     |
| Padding    | u1[..] |                  | Paddingbytes,see4.1.5         |     |     |     |
354

4SBFReference
AttCovEulerNumber: 5939
|     | "OnChange" | interval:defaultPVToutputrate(see4.1.8) |     |
| --- | ---------- | --------------------------------------- | --- |
Thisblockcontainstheelementsofthesymmetricvariance-covariancematrixoftheattitude
anglesreportedintheAttEulerblock
|     |     |   |     |
| --- | --- | --- | --- |
σ2
σ ϕθ σ ϕψ
ϕ
|     |     |       |     |
| --- | --- | ------- | --- |
|     |     | σ σ2  |     |
 σ θψ
θϕ θ
|     |     |   |     |
| --- | --- | --- | --- |
σ σ σ2
ψϕ ψθ ψ
This variance-covariance matrix contains an indication of the accuracy of the estimated
parameters (see diagonal elements) and the correlation between these estimates (see
off-diagonalelements).
In case the receiver is in heading and pitch mode only, only the heading and pitch
variancevalueswillbevalid. Allothercomponentsofthevariance-covariancematrixareset
totheirDo-Not-Usevalue.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
c1
Sync1
| Sync2 | c1  |                      |     |
| ----- | --- | -------------------- | --- |
| CRC   | u2  | BlockHeader,see4.1.1 |     |
u2
ID
| Length | u2 1byte  |            |     |
| ------ | --------- | ---------- | --- |
| TOW    | u4 0.001s | 4294967295 |     |
Receivertimestamp,see4.1.3
u2 1week
| WNc |     | 65535 |     |
| --- | --- | ----- | --- |
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
Error u1 Bitfieldprovidingerrorinformation.Foreachantennabaseline,two
bitsareusedtoprovideerrorinformation:
Bits0-1:ErrorcodeforMain-Aux1baseline:
0: Noerror
1: Notenoughmeasurements
2: Reserved
3: Reserved
Bits2-3:ErrorcodeforMain-Aux2baseline,samedefinitionasbit0-1.
Bits4-6:Reserved
Bit7: SetwhenGNSS-basedattitudenotrequestedbyuser.Inthat
case,theotherbitsareallzero.
| Cov_HeadHead   | f4 1degree2 | −2·1010 Varianceoftheheadingestimate |     |
| -------------- | ----------- | ------------------------------------ | --- |
| Cov_PitchPitch | f4 1degree2 | −2·1010 Varianceofthepitchestimate   |     |
| Cov_RollRoll   | f4 1degree2 | −2·1010 Varianceoftherollestimate    |     |
Cov_HeadPitch f4 1degree2 −2·1010 CovariancebetweenEulerangleestimates.
Futurefunctionality.ThevaluesarecurrentlysettotheirDo-Not-Use
values.
Cov_HeadRoll f4 1degree2 −2·1010 CovariancebetweenEulerangleestimates.
Futurefunctionality.ThevaluesarecurrentlysettotheirDo-Not-Use
values.
|     | f4 1degree2 | −2·1010 CovariancebetweenEulerangleestimates. |     |
| --- | ----------- | --------------------------------------------- | --- |
Cov_PitchRoll
Futurefunctionality.ThevaluesarecurrentlysettotheirDo-Not-Use
values.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
355

4SBFReference
EndOfAttNumber: 5943
|     | "OnChange" | interval:defaultPVToutputrate(see4.1.8) |     |
| --- | ---------- | --------------------------------------- | --- |
ThisblockmarkstheendoftransmissionofallGNSS-attituderelatedblocksbelongingtothe
sameepoch.
| Parameter | Type Units          | Do-Not-Use           | Description |
| --------- | ------------------- | -------------------- | ----------- |
| Sync1     | c1                  |                      |             |
| Sync2     | c1                  |                      |             |
| CRC       | u2                  | BlockHeader,see4.1.1 |             |
| ID        | u2                  |                      |             |
| Length    | u2 1byte            |                      |             |
| TOW       | u4 0.001s4294967295 |                      |             |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
u1[..] Paddingbytes,see4.1.5
Padding
356

4SBFReference
| 4.2.11              | Receiver   | Time Blocks |      |     |     |
| ------------------- | ---------- | ----------- | ---- | --- | --- |
| ReceiverTimeNumber: |            |             | 5914 |     |     |
|                     | "OnChange" | interval:1s |      |     |     |
The block provides the current time with a 1-second resolution in the
ReceiverTime
receivertimescaleandUTC.
The level of synchronization of the receiver time with the satellite system time is pro-
videdintheSyncLevelfield.
UTC time is provided if the UTC parameters have been received from at least one GNSS
satellite. IftheUTCtimeisnotavailable,thecorrespondingfieldsaresettotheirDo-Not-Use
value.
| Parameter | Type Units | Do-Not-Use |     | Description |     |
| --------- | ---------- | ---------- | --- | ----------- | --- |
c1
Sync1
| Sync2 | c1  |                      |     |     |     |
| ----- | --- | -------------------- | --- | --- | --- |
| CRC   | u2  | BlockHeader,see4.1.1 |     |     |     |
u2
ID
| Length | u2 1byte  |            |     |     |     |
| ------ | --------- | ---------- | --- | --- | --- |
| TOW    | u4 0.001s | 4294967295 |     |     |     |
Receivertimestamp,see4.1.3
|     | u2 1week |       |     |     |     |
| --- | -------- | ----- | --- | --- | --- |
| WNc |          | 65535 |     |     |     |
UTCYear i1 1year −128 CurrentyearintheUTCtimescale(2digits).From0to99,or-128ifnot
available
UTCMonth i1 1month −128 CurrentmonthintheUTCtimescale.From1to12,or-128ifnotavail-
able
UTCDay i1 1day −128 CurrentdayintheUTCtimescale.From1to31,or-128ifnotavailable
UTCHour i1 1hour −128 CurrenthourintheUTCtimescale.From0to23,or-128ifnotavailable
UTCMin i1 1minute−128 CurrentminuteintheUTCtimescale.From0to59,or-128ifnotavail-
able
i1 1s CurrentsecondintheUTCtimescale.From0to59,or-128ifnotavail-
| UTCSec |     | −128 |     |     |     |
| ------ | --- | ---- | --- | --- | --- |
able
DeltaLS i1 1s −128 Integer second difference between UTC time and GPS system time.
PositiveifGPStimeisaheadofUTC.Setto-128ifnotavailable.
SyncLevel u1 Bitfieldindicatingthesynchronizationlevelofthereceivertime.Ifbits
0to2areset,fullsynchronizationisachieved:
Bit0: WNSET:ifthisbitisset,thereceiverweeknumberisset.
|     |     | Bit1: | TOWSET:ifthisbitisset, | thereceivertime-of-weekissetto |     |
| --- | --- | ----- | ---------------------- | ------------------------------ | --- |
within20ms.
Bit2: FINETIME:ifthisbitisset,thereceivertime-of-weekiswithin
|     |     |     | the limit specified | by the setClockSyncThreshold | com- |
| --- | --- | --- | ------------------- | ---------------------------- | ---- |
mand.
Bit3: Reserved
Bit4: Reserved
Bits5-7:Reserved
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
357

4SBFReference
xPPSOffsetNumber: 5911
|     | "OnChange" | interval:PPSrate |     |
| --- | ---------- | ---------------- | --- |
The xPPSOffset block contains the offset between the true xPPS pulse and the actual
| pulseoutputbythereceiver. |     | ItisoutputrightaftereachxPPSpulse. |     |
| ------------------------- | --- | ---------------------------------- | --- |
On receivers with more than one independent PPS outputs, this block always refers to
thefirstPPSoutput.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
c1
Sync2
| CRC    | u2        | BlockHeader,see4.1.1 |     |
| ------ | --------- | -------------------- | --- |
| ID     | u2        |                      |     |
| Length | u2 1byte  |                      |     |
| TOW    | u4 0.001s | 4294967295           |     |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
u1 1s Ageofthelastsynchronizationtosystemtime.ThexPPSpulseisregu-
SyncAge
larlyresynchronizedwithsystemtime.Thisfieldindicatesthenumber
ofsecondselapsedsincethelastresynchronization.
SyncAgeisconstrainedtothe0-255srange.Iftheageishigherthan
255s,SyncAgeissetto255.
IfthePPSissynchronizedwiththeinternalreceivertime(Timescale
=3),SyncAgeisalwayssetto0.
TimeScale u1 Time scale to which the xPPS pulse is referenced, as set with the
setPPSParameterscommand:
1: GPStime
2: UTCtime
3: Receivertime
4: GLONASStime
5: Galileotime
6: BeiDoutime
100: FugroAtomiChrontime
Offset f4 1·10−9s OffsetofthexPPSoutputbythereceiverwithrespecttoitstruepo-
sition.OffsetisnegativewhenthexPPSpulseisinadvancewithre-
specttoitstrueposition. Seealsosection1.18foranexplanationof
thexPPSgenerationprinciple,andforadescriptionofthexPPSoffset.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
358

4SBFReference
4.2.12 External Event Blocks
These blocks report the state of the receiver applicable at the instant of a level tran-
sition on one of its “Event” pins. The receiver time is reported in the ExtEvent SBF
block, and the receiver position is reported in the ExtEventPVTCartesian and the
ExtEventPVTGeodeticblocks.
Ifenabled,upondetectionofanevent,thesethreeblocksareoutputinthefollowingorder,
withnootherSBFblocksinbetweenthem:
1. ExtEvent;
2. ExtEventPVTCartesian;
3. ExtEventPVTGeodetic.
AllblocksreferringtothesameeventcontainthesametimestampintheTOWandWNcfields.
359

4SBFReference
| ExtEventNumber: |            |                                    | 5924 |     |     |     |     |
| --------------- | ---------- | ---------------------------------- | ---- | --- | --- | --- | --- |
|                 | "OnChange" | interval:eachtimeaneventisdetected |      |     |     |     |     |
TheExtEventblockcontainsthetimetagofavoltagetransitionononeofthe"Event"input
pins.
| Parameter | Type Units          | Do-Not-Use |                      |     | Description |     |     |
| --------- | ------------------- | ---------- | -------------------- | --- | ----------- | --- | --- |
| Sync1     | c1                  |            |                      |     |             |     |     |
| Sync2     | c1                  |            |                      |     |             |     |     |
| CRC       | u2                  |            | BlockHeader,see4.1.1 |     |             |     |     |
| ID        | u2                  |            |                      |     |             |     |     |
| Length    | u2 1byte            |            |                      |     |             |     |     |
| TOW       | u4 0.001s4294967295 |            |                      |     |             |     |     |
Externaltimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |     |     |
| --- | -------- | ----- | --- | --- | --- | --- | --- |
u1 Inputpinwherethisexternaleventhasbeendetected. Thefollowing
Source
valuesaredefined:
1: EventA
2: EventB
| Polarity | u1  |     |     |     |     |     |     |
| -------- | --- | --- | --- | --- | --- | --- | --- |
0: risingedgeevent
1: fallingedgeevent
Offset f4 1s Event time offset with respect to TOW, including the potential delay
specifiedwiththesetEventParameterscommand.
Thetimeofweekoftheexternaleventisgivenby:
t [s]=TOW/1000+Offset
ext,rx
|     |     |     | t refers | to the receiver | system time | scale. Use the | RxClkBias |
| --- | --- | --- | -------- | --------------- | ----------- | -------------- | --------- |
ext,rx
fieldtoconvertthistimetotheGNSStimescale.
RxClkBias f8 1s −2·1010 Receiverclockbiasatthetimeofevent.Theclockbiasisrelativetothe
timesystemofthelastPVTcomputation(seetheTimeSystemfieldof
|     |     |     | thePVTCartesianorPVTGeodeticblocks). |     |     | Togetthetimeofweek |     |
| --- | --- | --- | ------------------------------------ | --- | --- | ------------------ | --- |
oftheexternaleventinGNSStime,use:
t [s]=TOW/1000+Offset-RxClkBias.
ext,GNSS
|     |     |     | The accuracy  | of the clock | bias is dependent | on the age        | of the last |
| --- | --- | --- | ------------- | ------------ | ----------------- | ----------------- | ----------- |
|     |     |     | PVT solution. | When the     | receiver has been | unable to compute | a PVT       |
duringthelast10minutes,thisfieldissettoitsDo-Not-Usevalue.
u2 1s AgeofthelastPVTsolution. IfthePVTageislargerthan10minutes
Rev1 PVTAge
(600s),thisvalueisclippedto600.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- | --- |
360

4SBFReference
ExtEventPVTCartesianNumber: 4037
"OnChange" interval:each time an external event is
detected
Thisblockcontainstheposition,velocityandtime(PVT)solutionapplicableatthetimeofan
externalevent,inaCartesiancoordinatesystem.
This block has the same structure and description as the PVTCartesian block, ex-
cept that the TOW and WNc fields refer to the time at which the electrical transition on
the event pin has been detected (with a millisecond resolution), and that the position is
computed at the event time, taking into account a possible user-defined delay set by the
setEventParameterscommand.
A user needing the sub-millisecond part of the event time must refer to the Offset
fieldofthecorrespondingExtEventblock. ThecorrespondingExtEventblockisthelast
oftheExtEventblockshavingbeenoutputbythereceiver.
Parameter Type Units Do-Not-Use Description
Sync1 c1
Sync2 c1
CRC u2 BlockHeader,see4.1.1
ID u2
Length u2 1byte
TOW u4 0.001s 4294967295
Externaltimestamp,see4.1.3
WNc u2 1week 65535
Mode u1 BitfieldindicatingtheGNSSPVTmode,asfollows:
Bits0-3: typeofPVTsolution:
0: NoGNSSPVTavailable(theErrorfieldindicatesthe
causeoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5: Reserved
Bit6: Set if the user has entered the command setPVTMode,
Static, , autoandthereceiverisstillintheprocessof
determiningitsfixedposition.
Bit7: 2D/3Dflag: setin2Dmode(heightassumedconstantand
notcomputed).
Error u1 PVTerrorcode.Thefollowingvaluesaredefined:
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
361

4SBFReference
X f8 1m −2·1010 XcoordinateincoordinateframespecifiedbyDatum
Y f8 1m −2·1010 YcoordinateincoordinateframespecifiedbyDatum
Z f8 1m −2·1010 ZcoordinateincoordinateframespecifiedbyDatum
Undulation f4 1m −2·1010 Geoidundulation.SeethesetGeoidUndulationcommand.
Vx f4 1m/s −2·1010 Notapplicable
Vy f4 1m/s −2·1010 Notapplicable
Vz f4 1m/s −2·1010 Notapplicable
COG f4 1degree−2·1010 Courseoverground: thisisdefinedastheangleofthevehiclewith
respecttothelocallevelNorth,rangingfrom0to360,andincreasing
towardseast. SettotheDo-Not-Usevaluewhenthespeedislower
than0.1m/s.
RxClkBias f8 1ms −2·1010 Receiver clock bias relative to the system time reported in the
TimeSystemfield.Positivewhenthereceivertimeisaheadofthesys-
temtime.Totransferthereceivertimetothesystemtime,use:
tsys =trx -RxClkBias
RxClkDrift f4 1ppm −2·1010 ReceiverclockdriftrelativetotheGNSSsystemtime(relativefrequency
error). Positivewhenthereceiverclockrunsfasterthanthesystem
time.
TimeSystem u1 255 Timesystemtowhichtheoffsetisprovidedinthissub-block:
0: GPStime
1: Galileotime
3: GLONASStime
4: BeiDoutime
5: QZSStime
100: FugroAtomiChrontime
Datum u1 255 Thisfielddefinesinwhichdatumthecoordinatesareexpressed:
0: WGS84/ITRS
19: DatumequaltothatusedbytheDGNSS/RTKbasestation
30: ETRS89(ETRF2000realization)
31: NAD83(2011),NorthAmericanDatum(2011)
32: NAD83(PA11),NorthAmericanDatum,Pacificplate(2011)
33: NAD83(MA11),NorthAmericanDatum,Marianasplate(2011)
34: GDA94(2010),GeocentricDatumofAustralia(2010)
35: GDA2020,GeocentricDatumofAustralia2020
36: JGD2011,JapaneseGeodeticDatum2011
250: Firstuser-defineddatum
251: Seconduser-defineddatum
NrSV u1 255 TotalnumberofsatellitesusedinthePVTcomputation.
WACorrInfo u1 0 Bitfieldprovidinginformationaboutwhichwideareacorrectionshave
beenapplied:
Bit0: setiforbitandsatelliteclockcorrectioninformationisused
Bit1: setifrangecorrectioninformationisused
Bit2: setifionosphericinformationisused
Bit3: setiforbitaccuracyinformationisused(UERE/SISA)
Bit4: setifDO229PrecisionApproachmodeisactive
Bits5-6: TypeofRTKcorrections:
0: UnknownornotinRTKmode
1: RTKwithphysicalbase
2: RTKwithvirtualbase
3: RTKfromSSRcorrections(PPP-RTK)
Bit7: Reserved
ReferenceID u2 65535 ThisfieldindicatesthereferenceIDofthedifferentialinformationused.
IncaseofDGNSSorRTKoperation,thisfieldistobeinterpretedasthe
basestationidentifier.InSBASoperation,thisfieldistobeinterpreted
asthePRNofthegeostationarysatelliteused(from120to158).Ifmulti-
plebasestationsormultiplegeostationarysatellitesareusedthevalue
issetto65534.
362

4SBFReference
MeanCorrAge u2 0.01s 65535 IncaseofDGNSSorRTK,thisfieldisthemeanageofthedifferential
corrections.
IncaseofSBASoperation,thisfieldisthemeanageofthe’fastcorrec-
tions’providedbytheSBASsatellites.
IncaseofPPP,thisistheageofthelastreceivedclockororbitcorrec-
tionmessage.
SignalInfo u4 BitfieldindicatingthetypeofGNSSsignalshavingbeenusedinthePVT
0
|     |     |     | computations. | Ifabiti | isset,thesignaltypehavingindexi |     | hasbeen |
| --- | --- | --- | ------------- | ------- | ------------------------------- | --- | ------- |
used.Thesignalnumbersarelistedinsection4.1.10.Bit0(GPS-C/A)is
theLSBofSignalInfo.
AlertFlag u1 0 Bitfieldindicatingintegrityrelatedinformation:
Bits0-1: RAIMintegrityflag:
0: RAIMnotactive(integritynotmonitored)
1: RAIMintegritytestsuccessful
2: RAIMintegritytestfailed
3: Reserved
Bit2: setifintegrityhasfailedasperGalileoHPCA(HMIProbability
ComputationAlgorithm)
Bit3: setifGalileoionosphericstormflagisactive
Bit4: Reserved
Bits5-7: Reserved
| NrBases | u1  | 0   | NumberofbasestationsusedinthePVTcomputation. |     |     |     |     |
| ------- | --- | --- | -------------------------------------------- | --- | --- | --- | --- |
| PPPInfo | u2  | 0   | BitfieldcontainingPPP-relatedinformation:    |     |     |     |     |
1s Bits0-11: Ageofthelastseed,inseconds.Theageisclippedto4091s.
Thisfieldmustbeignoredwhentheseedtypeis0(seebits
13-15below).
Bit12: Reserved
Rev1
Bits13-15:Typeoflastseed:
0: NotseededornotinPPPpositioningmode
1: Manualseed
2: SeededfromDGNSS
3: SeededfromRTKFixed
Latency u2 0.0001s 65535 Timeelapsedbetweenthetimeofapplicabilityofthepositionfixand
thegenerationofthisSBFblockbythereceiver.Thistimeincludesthe
receiverprocessingtime,butnotthecommunicationlatency.
HAccuracy u2 0.01m 2DRMShorizontalaccuracy: twicetheroot-mean-squareofthehor-
65535
|     |     |     | izontal                                | distance error.  | The horizontal | distance            | between the true |
| --- | --- | --- | -------------------------------------- | ---------------- | -------------- | ------------------- | ---------------- |
|     |     |     | position                               | and the computed | position       | is expected         | to be lower than |
|     |     |     | HAccuracywithaprobabilityofatleast95%. |                  |                | Thevalueisclippedto |                  |
65534=655.34m
u2 0.01m 2-sigma vertical accuracy. The vertical distance between the true
| VAccuracy |     | 65535 |                                        |                  |          |                     |                  |
| --------- | --- | ----- | -------------------------------------- | ---------------- | -------- | ------------------- | ---------------- |
|           |     |       | position                               | and the computed | position | is expected         | to be lower than |
|           |     |       | VAccuracywithaprobabilityofatleast95%. |                  |          | Thevalueisclippedto |                  |
65534=655.34m.
| Misc | u1  |     | Bitfieldcontainingmiscellaneousflags: |     |     |     |     |
| ---- | --- | --- | ------------------------------------- | --- | --- | --- | --- |
Bit0: InDGNSSorRTKmode,setifthebaselinepointstothebase
| Rev2 |     |     |     | stationARP.Unsetifitpointstotheantennaphasecenter, |     |     |     |
| ---- | --- | --- | --- | -------------------------------------------------- | --- | --- | --- |
orifunknown.
|     |     |     | Bit1: | Set if the phase | center offset | is compensated | for at the |
| --- | --- | --- | ----- | ---------------- | ------------- | -------------- | ---------- |
rover,unsetifnotorunknown.
Bit2: Proprietary.
Bit3: Proprietary.
Bits4-5: Proprietary.
Bits6-7: Flagindicatingwhetherthemarkerpositionreportedinthis
|     |     |     |     | block is also | the ARP position | (i.e. whether | the ARP-to- |
| --- | --- | --- | --- | ------------- | ---------------- | ------------- | ----------- |
markeroffsetprovidedwiththesetAntennaOffsetcom-
mandiszeroornot)
0: Unknown
1: TheARP-to-markeroffsetiszero
2: TheARP-to-markeroffsetisnotzero
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- | --- |
363

4SBFReference
ExtEventPVTGeodeticNumber: 4038
"OnChange" interval:eachtimeanexternaleventisde-
tected
Thisblockcontainstheposition,velocityandtime(PVT)solutionapplicableatthetimeofan
externalevent,inanellipsoidalcoordinatesystem.
This block has the same structure and description as the PVTGeodetic block, except
that the TOW and WNc fields refer to the time at which the electrical transition on the
event pin has been detected (with a millisecond resolution), and that the position is
computed at the event time, taking into account a possible user-defined delay set by the
setEventParameterscommand.
A user needing the sub-millisecond part of the event time must refer to the Offset
fieldofthecorrespondingExtEventblock. ThecorrespondingExtEventblockisthelast
oftheExtEventblockshavingbeenoutputbythereceiver.
Parameter Type Units Do-Not-Use Description
Sync1 c1
Sync2 c1
CRC u2 BlockHeader,see4.1.1
ID u2
Length u2 1byte
TOW u4 0.001s 4294967295
Externaltimestamp,see4.1.3
WNc u2 1week 65535
Mode u1 BitfieldindicatingtheGNSSPVTmode,asfollows:
Bits0-3: typeofPVTsolution:
0: NoGNSSPVTavailable(theErrorfieldindicatesthe
causeoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5: Reserved
Bit6: Set if the user has entered the command setPVTMode,
Static, , autoandthereceiverisstillintheprocessof
determiningitsfixedposition.
Bit7: 2D/3Dflag: setin2Dmode(heightassumedconstantand
notcomputed).
Error u1 PVTerrorcode.Thefollowingvaluesaredefined:
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: AmbiguitiesnotfixedanduserrequestedtoonlyoutputRTK-
fixedpositions
364

4SBFReference
Latitude f8 1rad −2·1010 Latitude,from−π/2to+π/2,positiveNorthofEquator
Longitude f8 1rad −2·1010 Longitude,from−πto+π,positiveEastofGreenwich
Height f8 1m −2·1010 Ellipsoidalheight(withrespecttotheellipsoidspecifiedbyDatum)
Undulation f4 1m −2·1010 Geoidundulation.SeethesetGeoidUndulationcommand.
Vn f4 1m/s −2·1010 Notapplicable
Ve f4 1m/s −2·1010 Notapplicable
Vu f4 1m/s −2·1010 Notapplicable
COG f4 1degree−2·1010 Courseoverground: thisisdefinedastheangleofthevehiclewith
respecttothelocallevelNorth,rangingfrom0to360,andincreasing
towardseast. SettotheDo-Not-Usevaluewhenthespeedislower
than0.1m/s.
RxClkBias f8 1ms −2·1010 Receiver clock bias relative to the system time reported in the
TimeSystemfield.Positivewhenthereceivertimeisaheadofthesys-
temtime.Totransferthereceivertimetothesystemtime,use:
tsys =trx -RxClkBias
RxClkDrift f4 1ppm −2·1010 ReceiverclockdriftrelativetotheGNSSsystemtime(relativefrequency
error). Positivewhenthereceiverclockrunsfasterthanthesystem
time.
TimeSystem u1 255 Timesystemtowhichtheoffsetisprovidedinthissub-block:
0: GPStime
1: Galileotime
3: GLONASStime
4: BeiDoutime
5: QZSStime
100: FugroAtomiChrontime
Datum u1 255 Thisfielddefinesinwhichdatumthecoordinatesareexpressed:
0: WGS84/ITRS
19: DatumequaltothatusedbytheDGNSS/RTKbasestation
30: ETRS89(ETRF2000realization)
31: NAD83(2011),NorthAmericanDatum(2011)
32: NAD83(PA11),NorthAmericanDatum,Pacificplate(2011)
33: NAD83(MA11),NorthAmericanDatum,Marianasplate(2011)
34: GDA94(2010),GeocentricDatumofAustralia(2010)
35: GDA2020,GeocentricDatumofAustralia2020
36: JGD2011,JapaneseGeodeticDatum2011
250: Firstuser-defineddatum
251: Seconduser-defineddatum
NrSV u1 255 TotalnumberofsatellitesusedinthePVTcomputation.
WACorrInfo u1 0 Bitfieldprovidinginformationaboutwhichwideareacorrectionshave
beenapplied:
Bit0: setiforbitandsatelliteclockcorrectioninformationisused
Bit1: setifrangecorrectioninformationisused
Bit2: setifionosphericinformationisused
Bit3: setiforbitaccuracyinformationisused(UERE/SISA)
Bit4: setifDO229PrecisionApproachmodeisactive
Bits5-6: TypeofRTKcorrections:
0: UnknownornotinRTKmode
1: RTKwithphysicalbase
2: RTKwithvirtualbase
3: RTKfromSSRcorrections(PPP-RTK)
Bit7: Reserved
ReferenceID u2 65535 ThisfieldindicatesthereferenceIDofthedifferentialinformationused.
IncaseofDGNSSorRTKoperation,thisfieldistobeinterpretedasthe
basestationidentifier.InSBASoperation,thisfieldistobeinterpreted
asthePRNofthegeostationarysatelliteused(from120to158).Ifmulti-
plebasestationsormultiplegeostationarysatellitesareusedthevalue
issetto65534.
365

4SBFReference
MeanCorrAge u2 0.01s 65535 IncaseofDGNSSorRTK,thisfieldisthemeanageofthedifferential
corrections.
IncaseofSBASoperation,thisfieldisthemeanageofthe’fastcorrec-
tions’providedbytheSBASsatellites.
IncaseofPPP,thisistheageofthelastreceivedclockororbitcorrec-
tionmessage.
SignalInfo u4 BitfieldindicatingthetypeofGNSSsignalshavingbeenusedinthePVT
0
|     |     |     | computations. | Ifabiti | isset,thesignaltypehavingindexi |     | hasbeen |
| --- | --- | --- | ------------- | ------- | ------------------------------- | --- | ------- |
used.Thesignalnumbersarelistedinsection4.1.10.Bit0(GPS-C/A)is
theLSBofSignalInfo.
AlertFlag u1 0 Bitfieldindicatingintegrityrelatedinformation:
Bits0-1: RAIMintegrityflag:
0: RAIMnotactive(integritynotmonitored)
1: RAIMintegritytestsuccessful
2: RAIMintegritytestfailed
3: Reserved
Bit2: setifintegrityhasfailedasperGalileoHPCA(HMIProbability
ComputationAlgorithm)
Bit3: setifGalileoionosphericstormflagisactive
Bit4: Reserved
Bits5-7: Reserved
| NrBases | u1  | 0   | NumberofbasestationsusedinthePVTcomputation. |     |     |     |     |
| ------- | --- | --- | -------------------------------------------- | --- | --- | --- | --- |
| PPPInfo | u2  | 0   | BitfieldcontainingPPP-relatedinformation:    |     |     |     |     |
1s Bits0-11: Ageofthelastseed,inseconds.Theageisclippedto4091s.
Thisfieldmustbeignoredwhentheseedtypeis0(seebits
13-15below).
Bit12: Reserved
Rev1
Bits13-15:Typeoflastseed:
0: NotseededornotinPPPpositioningmode
1: Manualseed
2: SeededfromDGNSS
3: SeededfromRTKFixed
Latency u2 0.0001s 65535 Timeelapsedbetweenthetimeofapplicabilityofthepositionfixand
thegenerationofthisSBFblockbythereceiver.Thistimeincludesthe
receiverprocessingtime,butnotthecommunicationlatency.
HAccuracy u2 0.01m 2DRMShorizontalaccuracy: twicetheroot-mean-squareofthehor-
65535
|     |     |     | izontal                                | distance error.  | The horizontal | distance            | between the true |
| --- | --- | --- | -------------------------------------- | ---------------- | -------------- | ------------------- | ---------------- |
|     |     |     | position                               | and the computed | position       | is expected         | to be lower than |
|     |     |     | HAccuracywithaprobabilityofatleast95%. |                  |                | Thevalueisclippedto |                  |
65534=655.34m
u2 0.01m 2-sigma vertical accuracy. The vertical distance between the true
| VAccuracy |     | 65535 |                                        |                  |          |                     |                  |
| --------- | --- | ----- | -------------------------------------- | ---------------- | -------- | ------------------- | ---------------- |
|           |     |       | position                               | and the computed | position | is expected         | to be lower than |
|           |     |       | VAccuracywithaprobabilityofatleast95%. |                  |          | Thevalueisclippedto |                  |
65534=655.34m.
| Misc | u1  |     | Bitfieldcontainingmiscellaneousflags: |     |     |     |     |
| ---- | --- | --- | ------------------------------------- | --- | --- | --- | --- |
Bit0: InDGNSSorRTKmode,setifthebaselinepointstothebase
| Rev2 |     |     |     | stationARP.Unsetifitpointstotheantennaphasecenter, |     |     |     |
| ---- | --- | --- | --- | -------------------------------------------------- | --- | --- | --- |
orifunknown.
|     |     |     | Bit1: | Set if the phase | center offset | is compensated | for at the |
| --- | --- | --- | ----- | ---------------- | ------------- | -------------- | ---------- |
rover,unsetifnotorunknown.
Bit2: Proprietary.
Bit3: Proprietary.
Bits4-5: Proprietary.
Bits6-7: Flagindicatingwhetherthemarkerpositionreportedinthis
|     |     |     |     | block is also | the ARP position | (i.e. whether | the ARP-to- |
| --- | --- | --- | --- | ------------- | ---------------- | ------------- | ----------- |
markeroffsetprovidedwiththesetAntennaOffsetcom-
mandiszeroornot)
0: Unknown
1: TheARP-to-markeroffsetiszero
2: TheARP-to-markeroffsetisnotzero
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- | --- |
366

4SBFReference
| ExtEventBaseVectGeodNumber: |     |            |               | 4217 |             |          |
| --------------------------- | --- | ---------- | ------------- | ---- | ----------- | -------- |
|                             |     | "OnChange" | interval:each | time | an external | event is |
detected
Thisblockcontainstherelativepositionandorientationofoneormorebasestationsatthe
timeofanexternalevent. TherelativepositionisexpressedintheEast-North-Updirections.
This block has the same structure and description as the BaseVectorGeod block, ex-
cept that the and fields refer to the time at which the electrical transition on
TOW WNc
the event pin has been detected (with a millisecond resolution), and that the position is
computed at the event time, taking into account a possible user-defined delay set by the
setEventParameterscommand.
A user needing the sub-millisecond part of the event time must refer to the Offset
fieldofthecorrespondingExtEventblock. ThecorrespondingExtEventblockisthelast
oftheExtEventblockshavingbeenoutputbythereceiver.
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
c1
Sync1
| Sync2  | c1                  |                      |     |     |     |     |
| ------ | ------------------- | -------------------- | --- | --- | --- | --- |
| CRC    | u2                  | BlockHeader,see4.1.1 |     |     |     |     |
| ID     | u2                  |                      |     |     |     |     |
| Length | u2 1byte            |                      |     |     |     |     |
| TOW    | u4 0.001s4294967295 |                      |     |     |     |     |
Externaltimestamp,see4.1.3
u2 1week
| WNc |     | 65535 |     |     |     |     |
| --- | --- | ----- | --- | --- | --- | --- |
N u1 Number of baselines for which relative position, velocity and
|     |     | direction              | are provided | in this SBF | block, i.e. | number of    |
| --- | --- | ---------------------- | ------------ | ----------- | ----------- | ------------ |
|     |     | ExtEventVectorInfoGeod |              | sub-blocks. | If N is 0,  | there are no |
baselineavailableforthisepoch.
| SBLength | u1 1byte | Lengthofonesub-block |     |     |     |     |
| -------- | -------- | -------------------- | --- | --- | --- | --- |
ExtEventVectorInfoGeod ... ... AsuccessionofNExtEventVectorInfoGeodsub-blocks,seedefinition
below
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- | --- |
367

4SBFReference
ExtEventVectorInfoGeod sub-blockdefinition:
Parameter Type Units Do-Not-Use Description
NrSV u1 Numberofsatellitesforwhichcorrectionsareavailablefromthe
basestationidentifiedbytheReferenceIDfield.
Error u1 PVTerrorcode.Thefollowingvaluesaredefined:
0: NoError
1: Notenoughmeasurements
2: Notenoughephemeridesavailable
3: DOPtoolarge(largerthan15)
4: Sumofsquaredresidualstoolarge
5: Noconvergence
6: Notenoughmeasurementsafteroutlierrejection
7: Positionoutputprohibitedduetoexportlaws
8: Notenoughdifferentialcorrectionsavailable
9: Basestationcoordinatesunavailable
10: Ambiguitiesnotfixedanduserrequestedtoonlyoutput
RTK-fixedpositions
Mode u1 BitfieldindicatingtheGNSSPVTmode,asfollows:
Bits0-3:typeofPVTsolution:
0: NoGNSSPVTavailable(theErrorfieldindicates
thecauseoftheabsenceofthePVTsolution)
1: Stand-AlonePVT
2: DifferentialPVT
3: Fixedlocation
4: RTKwithfixedambiguities
5: RTKwithfloatambiguities
6: SBASaidedPVT
7: moving-baseRTKwithfixedambiguities
8: moving-baseRTKwithfloatambiguities
9: Reserved
10: PrecisePointPositioning(PPP)
12: Reserved
Bits4-5:Reserved
Bit6: SetiftheuserhasenteredthecommandsetPVTMode,
Static, , autoandthereceiverisstillintheprocess
ofdeterminingitsfixedposition.
Bit7: 2D/3Dflag:setin2Dmode(heightassumedconstantand
notcomputed).
Misc u1 Bitfieldcontainingmiscellaneousflags:
Bit0: SetifthebaselinepointstothebasestationARP.Unsetif
itpointstotheantennaphasecenter,orifunknown.
Bit1: Setifthephasecenteroffsetiscompensatedforatthe
rover(i.e.thebaselinestartsfromtheantennaARP),unset
ifnotorunknown.
Bit2: Proprietary.
Bit3: Proprietary.
Bits4-5:Proprietary.
Bits6-7:Reserved
DeltaEast f8 1m −2·1010 Eastbaselinecomponent(fromrovertobase)
DeltaNorth f8 1m −2·1010 Northbaselinecomponent(fromrovertobase)
DeltaUp f8 1m −2·1010 Upbaselinecomponent(fromrovertobase)
DeltaVe f4 1m/s −2·1010 Eastvelocityofbasewithrespecttorover
DeltaVn f4 1m/s −2·1010 Northvelocityofbasewithrespecttorover
DeltaVu f4 1m/s −2·1010 Upvelocityofbasewithrespecttorover
Azimuth u2 0.01degrees65535 Azimuthofthebasestation(from0to360◦,increasingtowards
east)
Elevation i2 0.01degrees−32768 Elevationofthebasestation(from-90◦to90◦)
ReferenceID u2 BasestationID
368

4SBFReference
CorrAge u2 0.01s 65535 Ageoftheoldestdifferentialcorrectionusedforthisbaselinecom-
putation.
SignalInfo u4 0 Bit field indicating the GNSS signals for which differential
|     |     | corrections             | are available from                    | the base station | identified by |
| --- | --- | ----------------------- | ------------------------------------- | ---------------- | ------------- |
|     |     | ReferenceID.Ifbiti      | isset,correctionsforthesignaltypehav- |                  |               |
|     |     | ingindexi areavailable. | Thesignalnumbersarelistedinsection    |                  |               |
4.1.10.Bit0(GPS-C/A)istheLSBofSignalInfo.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
369

4SBFReference
| ExtEventAttEulerNumber: |     |            |                                            | 4237 |     |     |
| ----------------------- | --- | ---------- | ------------------------------------------ | ---- | --- | --- |
|                         |     | "OnChange" | interval:eachtimeanexternaleventisdetected |      |     |     |
This block contains the Euler angles (pitch, roll and heading) applicable at the time of an
externalevent.
This block has the same structure and description as the AttEuler block, except that the
TOW and WNc fields refer to the time at which the electrical transition on the event pin has
beendetected(withamillisecondresolution),andthatthepositioniscomputedattheevent
time, taking into account a possible user-defined delay set by the setEventParameters
command.
A user needing the sub-millisecond part of the event time must refer to the
Offset
fieldofthecorrespondingExtEventblock. ThecorrespondingExtEventblockisthelast
oftheExtEventblockshavingbeenoutputbythereceiver.
| Parameter | Type Units | Do-Not-Use |                      |     | Description |     |
| --------- | ---------- | ---------- | -------------------- | --- | ----------- | --- |
| Sync1     | c1         |            |                      |     |             |     |
| Sync2     | c1         |            |                      |     |             |     |
| CRC       | u2         |            | BlockHeader,see4.1.1 |     |             |     |
| ID        | u2         |            |                      |     |             |     |
| Length    | u2 1byte   |            |                      |     |             |     |
| TOW       | u4 0.001s  | 4294967295 |                      |     |             |     |
Externaltimestamp,see4.1.3
| WNc  | u2 1week | 65535 |                                                           |     |     |     |
| ---- | -------- | ----- | --------------------------------------------------------- | --- | --- | --- |
|      | u1       |       | Theaverageoverallantennasofthenumberofsatellitescurrently |     |     |     |
| NrSV |          | 255   |                                                           |     |     |     |
includedintheattitudecalculations.
Error u1 Bitfieldprovidingerrorinformation.Foreachantennabaseline,two
bitsareusedtoprovideerrorinformation:
Bits0-1:ErrorcodeforMain-Aux1baseline:
|     |     |     | 0:  | Noerror               |     |     |
| --- | --- | --- | --- | --------------------- | --- | --- |
|     |     |     | 1:  | Notenoughmeasurements |     |     |
|     |     |     | 2:  | Reserved              |     |     |
|     |     |     | 3:  | Reserved              |     |     |
Bits2-3:ErrorcodeforMain-Aux2baseline,samedefinitionasbit
0-1.
Bits4-6:Reserved
Bit7: SetwhenGNSS-basedattitudenotrequestedbyuser. In
thatcase,theotherbitsareallzero.
| Mode | u2  |     | Attitudemodecode: |     |     |     |
| ---- | --- | --- | ----------------- | --- | --- | --- |
0: Noattitude
1: Heading,pitch(roll=0),auxantennapositionsobtainedwith
floatambiguities
2: Heading,pitch(roll=0),auxantennapositionsobtainedwith
fixedambiguities
|     |     |     | 3: Heading, | pitch, roll, | aux antenna positions | obtained with |
| --- | --- | --- | ----------- | ------------ | --------------------- | ------------- |
floatambiguities
|     |     |     | 4: Heading, | pitch, roll, | aux antenna positions | obtained with |
| --- | --- | --- | ----------- | ------------ | --------------------- | ------------- |
fixedambiguities
Reserved u2 Reservedforfutureuse,tobeignoredbydecodingsoftware
| Heading    | f4 1degree          | −2·1010 | Heading               |     |     |     |
| ---------- | ------------------- | ------- | --------------------- | --- | --- | --- |
| Pitch      | f4 1degree          | −2·1010 | Pitch                 |     |     |     |
| Roll       | f4 1degree          | −2·1010 | Roll                  |     |     |     |
| PitchDot   | f4 1degree/s−2·1010 |         | Notapplicable         |     |     |     |
| RollDot    | f4 1degree/s−2·1010 |         | Notapplicable         |     |     |     |
| HeadingDot | f4 1degree/s−2·1010 |         | Notapplicable         |     |     |     |
| Padding    | u1[..]              |         | Paddingbytes,see4.1.5 |     |     |     |
370

4SBFReference
| 4.2.13            | Differential | Correction                                   | Blocks |     |     |     |
| ----------------- | ------------ | -------------------------------------------- | ------ | --- | --- | --- |
| DiffCorrInNumber: |              | 5919                                         |        |     |     |     |
|                   | "OnChange"   | interval:eachtimeaRTCMorCMRmessageisreceived |        |     |     |     |
TheDiffCorrInblockcontainsincomingRTCMorCMRmessages. Thelengthoftheblock
dependsonthemessagetypeandcontents.
| Parameter | Type Units          | Do-Not-Use           |     | Description |     |     |
| --------- | ------------------- | -------------------- | --- | ----------- | --- | --- |
| Sync1     | c1                  |                      |     |             |     |     |
| Sync2     | c1                  |                      |     |             |     |     |
| CRC       | u2                  | BlockHeader,see4.1.1 |     |             |     |     |
| ID        | u2                  |                      |     |             |     |     |
| Length    | u2 1byte            |                      |     |             |     |     |
| TOW       | u4 0.001s4294967295 |                      |     |             |     |     |
Receivertimestamp,see4.1.3
| WNc  | u2 1week | 65535 |     |     |     |     |
| ---- | -------- | ----- | --- | --- | --- | --- |
| Mode | u1       |       |     |     |     |     |
0: RTCMv2
1: CMRv2
2: RTCMv3
3: RTCMV(aproprietaryvariantofRTCM2)
4: SPARTN
5: Reserved
Source u1 255 Indicatesthereceiverconnectionfromwhichthemessagehasbeenre-
ceived:
0: COM1
1: COM2
2: COM3
3: COM4
4: USB1
5: USB2
6: IPconnection
7: SBFfile
8: L-Band(messagedecodedbythebuilt-inL-banddemodulator)
9: NTRIP
10: OTG1
11: OTG2
12: Bluetooth
15: UHFmodem
16: IPRconnection
17: Directcallport
18: IPSconnection
IftheModefieldis0thenthisfieldisavailable:
RTCM2Words u4[N] 30-bitwordsoftheRTCM2message.TheDataWordLength(numberof
32bitwords)isvariableanddependsontheRTCM2messagecontents.
ItcanbecomputedbythefollowingpieceofCcode:
|     |     | N = 2 +     | ((RTCM2Words[1]»9) | & 0x1f);      |               |           |
| --- | --- | ----------- | ------------------ | ------------- | ------------- | --------- |
|     |     | N can range | from 2 to          | 33. The first | two words are | the RTCM2 |
messageheaderandtheyarealwayspresent.
Eachofthewordsisorganizedasfollows:
Bits0-5: 6paritybits.Theyareprovidedforthesakeofcompleteness.
|     |     |     | Paritydoesn’tneedtobechecked, |     | sincetheDiffCorrIn |     |
| --- | --- | --- | ----------------------------- | --- | ------------------ | --- |
blockonlycontainsvalidwords.
Bits6-29: 24information-containingbitsoftheword.Thefirstreceived
bitistheMSB.
Bits30-31:bit0and1oftheprecedingword
IftheModefieldis1thenthisfieldisavailable:
u1[N] NdependsontheCMRmessagetype.
CMRMessage
IftheModefieldis2thenthisfieldisavailable:
371

4SBFReference
| RTCM3Message | u1[N] | NdependsontheRTCM3messagetype. |
| ------------ | ----- | ------------------------------ |
IftheModefieldis3thenthisfieldisavailable:
| RTCMVMessage | u1[N]  | NdependsontheRTCMVmessagetype. |
| ------------ | ------ | ------------------------------ |
| Padding      | u1[..] | Paddingbytes,see4.1.5          |
372

4SBFReference
BaseStationNumber: 5949
"OnChange" interval:block generated each time a differential correc-
tionmessagerelatedtothebasestationcoordi-
natesisreceived
The block contains the ECEF coordinates of the base station the receiver
BaseStation
is currently connected to. This block helps users accessing the base station coordinates
via SBF instead of having to decode the specific differential correction message (see the
DiffCorrInSBFblockabove).
The interpretation to give to the X, Y, Z ECEF coordinates is dependent on the value of
theSourcefield:
ValueofSourceInterpretationofX,Y,Z
0,4or10 CoordinateoftheL1phasecenter
2or8 Antennareferencepoint
9 Proprietary
| Parameter | Type Units | Do-Not-Use           | Description |
| --------- | ---------- | -------------------- | ----------- |
| Sync1     | c1         |                      |             |
| Sync2     | c1         |                      |             |
| CRC       | u2         | BlockHeader,see4.1.1 |             |
| ID        | u2         |                      |             |
| Length    | u2 1byte   |                      |             |
u4 0.001s4294967295
TOW
Receivertimestamp,see4.1.3
| WNc           | u2 1week | 65535            |     |
| ------------- | -------- | ---------------- | --- |
| BaseStationID | u2       | ThebasestationID |     |
| BaseType      | u1       | Basestationtype: |     |
0:Fixed
1:Moving(reservedforfutureuse)
255:Unknown
| Source | u1  | Sourceofthebasestationcoordinates: |     |
| ------ | --- | ---------------------------------- | --- |
0: RTCM2.x(Msg3)
2: RTCM2.x(Msg24)
4: CMR2.x(Msg1)
8: RTCM3.x(Msg1005or1006)
9: RTCMV(Msg3)
10: CMR+(Type2)
| Datum | u1  | 255 Notapplicable |     |
| ----- | --- | ----------------- | --- |
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
X f8 1m AntennaXcoordinateexpressedinthedatumspecifiedbytheDatum
field
| Y       | f8 1m  | AntennaYcoordinate    |     |
| ------- | ------ | --------------------- | --- |
| Z       | f8 1m  | AntennaZcoordinate    |     |
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
373

4SBFReference
RTCMDatumNumber: 4049
"OnChange" interval:block generated each time a set of transformation
parametersisreceived
ThisblockreportsthesourceandtargetdatumnamesastransmittedinRTCM3.xmessage
types1021or1022. Italsoreportsthecorrespondingheightandqualityindicators.
If a service provider only sends out message types 1021 or 1022, this block is trans-
mitted immediately after reception of MT1021 or MT1022. If message types 1023 or 1024
are also sent out, this block is transmitted after the reception of these messages and the
QualityIndfieldissetaccordingly.
Parameter Type Units Do-Not-Use Description
Sync1 c1
Sync2 c1
CRC u2 BlockHeader,see4.1.1
ID u2
Length u2 1byte
TOW u4 0.001s4294967295
Receivertimestamp,see4.1.3
WNc u2 1week 65535
SourceCRS c1[32] NameofthesourceCoordinateReferenceSystem, right-paddedwith
zeros.
TargetCRS c1[32] NameofthetargetCoordinateReferenceSystem,right-paddedwithze-
ros.
Datum u1 SeetheDatumfieldinthePosLocalandPosProjectedSBFblocks.
Datum is set to 255 if this SourceCRS/TargetCRS pair is currently
notusedbythereceiver.
HeightType u1 Height Indicator field from MT1021 and MT1022. This field indi-
cateshowtointerprettheheightreportedinthePosLocalandthe
PosProjectedSBFblocks:
0: Geometricalheight
1: Physicalheight(heightdefinitionintargetCRS)
2: Physicalheight(heightdefinitioninsourceCRS)
QualityInd u1 Bitfieldindicatingthemaximumapproximationerrorafterapplyingthe
transformation:
Bits0-3:horizontalqualityindicator:
0: Unknownquality
1: Qualitybetterthan21mm(fromMT1021/1022)
2: Quality21to50mm(fromMT1021/1022)
3: Quality51to200mm(fromMT1021/1022)
4: Quality201to500mm(fromMT1021/1022)
5: Quality501to2000mm(fromMT1021/1022)
6: Quality2001to5000mm(fromMT1021/1022)
7: Qualityworsethan5001mm(fromMT1021/1022)
9: Quality0to10mm(fromMT1023/1024)
10: Quality11to20mm(fromMT1023/1024)
11: Quality21to50mm(fromMT1023/1024)
12: Quality51to100mm(fromMT1023/1024)
13: Quality101to200mm(fromMT1023/1024)
14: Quality201to500mm(fromMT1023/1024)
15: Qualityworsethan501mm(fromMT1023/1024)
Bits4-7:verticalqualityindicator,samedefinitionasbits0-3.
Padding u1[..] Paddingbytes,see4.1.5
374

4SBFReference
|     | 4.2.14                    | L-Band | Demodulator |             | Blocks |     |     |     |
| --- | ------------------------- | ------ | ----------- | ----------- | ------ | --- | --- | --- |
|     | LBandTrackerStatusNumber: |        |             |             | 4201   |     |     |     |
|     |                           |        | "OnChange"  | interval:1s |        |     |     |     |
TheLBandTrackerStatusblockprovidesgeneralinformationonthetrackingstatusofthe
L-bandsignals.
|     | Parameter | Type Units | Do-Not-Use |                      |     | Description |     |     |
| --- | --------- | ---------- | ---------- | -------------------- | --- | ----------- | --- | --- |
|     | Sync1     | c1         |            |                      |     |             |     |     |
|     | Sync2     | c1         |            |                      |     |             |     |     |
|     | CRC       | u2         |            | BlockHeader,see4.1.1 |     |             |     |     |
|     | ID        | u2         |            |                      |     |             |     |     |
|     |           | u2 1byte   |            |                      |     |             |     |     |
Length
|     | TOW | u4 0.001s4294967295 |     |     |     |     |     |     |
| --- | --- | ------------------- | --- | --- | --- | --- | --- | --- |
Receivertimestamp,see4.1.3
|     | WNc | u2 1week | 65535 |     |     |     |     |     |
| --- | --- | -------- | ----- | --- | --- | --- | --- | --- |
N u1 NumberofL-bandtrackersforwhichdataisprovidedinthisSBFblock,
i.e.numberofTrackDatasub-blocks.
|     | SBLength | u1 1byte |     | Lengthofonesub-block |     |     |     |     |
| --- | -------- | -------- | --- | -------------------- | --- | --- | --- | --- |
TrackData ... ... AsuccessionofNTrackDatasub-blocks,seedefinitionbelow
|     | Padding   | u1[..]               |            | Paddingbytes,see4.1.5 |     |             |     |     |
| --- | --------- | -------------------- | ---------- | --------------------- | --- | ----------- | --- | --- |
|     | TrackData | sub-blockdefinition: |            |                       |     |             |     |     |
|     | Parameter | Type Units           | Do-Not-Use |                       |     | Description |     |     |
Frequency u4 1Hz 0 Nominalfrequencyofthebeamforwhichdataisprovidedinthis
sub-block.
|     |          | u2 1baud |     | Baudrateofthebeam |     |     |     |     |
| --- | -------- | -------- | --- | ----------------- | --- | --- | --- | --- |
|     | Baudrate |          | 0   |                   |     |     |     |     |
ServiceID u2 ServiceIDofthebeam.Setto0fortheLBAS1beam.Setto1forthe
LBAS2beamwhenreceivedthroughanNTRIPconnection.
|     |     |     |     | This field | must be ignored | if the | Status | field is set to anything |
| --- | --- | --- | --- | ---------- | --------------- | ------ | ------ | ------------------------ |
elsethan3(Locked).
FreqOffset f4 1Hz −2·1010 Frequencyoffsetofthedemodulator,ifavailable
|     | CN0      | u2 0.01dB-Hz0 |     | CurrentC/N     | 0 value |     |     |     |
| --- | -------- | ------------- | --- | -------------- | ------- | --- | --- | --- |
|     | AvgPower | i2 0.01dB     |     | Notapplicable. |         |     |     |     |
−32768
|      | AGCGain | i1 1dB | −128 | L-bandAGCgain,indB.                              |     |     |     |     |
| ---- | ------- | ------ | ---- | ------------------------------------------------ | --- | --- | --- | --- |
|      | Mode    | u1     |      | Currentoperationmode:                            |     |     |     |     |
|      |         |        |      | 0: normal                                        |     |     |     |     |
|      | Status  | u1     |      | Currentstatus:                                   |     |     |     |     |
|      |         |        |      | 0: Idle                                          |     |     |     |     |
|      |         |        |      | 1: Search                                        |     |     |     |     |
|      |         |        |      | 2: FrameSearch                                   |     |     |     |     |
|      |         |        |      | 3: Locked                                        |     |     |     |     |
| Rev2 | SVID    | u1     |      | SatelliteID,see4.1.9                             |     |     |     |     |
|      |         | u2 1s  |      | LocktimetotheL-bandsignal,clippedto65535seconds. |     |     |     |     |
Rev1 LockTime
|     | Source | u1  |     | L-bandtrackingmodule: |     |     |     |     |
| --- | ------ | --- | --- | --------------------- | --- | --- | --- | --- |
|     |        |     |     | 0: Unknown            |     |     |     |     |
|     |        |     |     | 1: Internal           |     |     |     |     |
|     |        |     |     | 2: LBRboard           |     |     |     |     |
Rev3
|     |     |     |     | 3: NTRIP. | L-band | data received | over NTRIP. | In that case, the |
| --- | --- | --- | --- | --------- | ------ | ------------- | ----------- | ----------------- |
otherfieldsinthissub-blockarenotapplicableandsetto
theirDo-Not-Usevalue.
|     | Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |
| --- | ------- | ------ | --- | --------------------- | --- | --- | --- | --- |
375

4SBFReference
| LBandBeamsNumber: |     |     | 4204 |     |     |
| ----------------- | --- | --- | ---- | --- | --- |
"OnChange" interval:Blockgeneratedeachtimebeamstatusdataisde-
coded
This block contains the name, longitude and beam frequency of the L-band geostationary
satellitesknownbythereceiver.
| Parameter | Type Units | Do-Not-Use |     | Description |     |
| --------- | ---------- | ---------- | --- | ----------- | --- |
| Sync1     | c1         |            |     |             |     |
| Sync2     | c1         |            |     |             |     |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |     |     |
| ------ | ------------------- | --- | --- | --- | --- |
| ID     | u2                  |     |     |     |     |
| Length | u2 1byte            |     |     |     |     |
| TOW    | u4 0.001s4294967295 |     |     |     |     |
Receivertimestamp,see4.1.3
| WNc | u2 1week |     |     |     |     |
| --- | -------- | --- | --- | --- | --- |
65535
N u1 NumberofL-bandbeamsforwhichdataisprovidedinthisSBFblock,
i.e.numberofBeamInfosub-blocks.
| SBLength | u1 1byte | Lengthofonesub-block |     |     |     |
| -------- | -------- | -------------------- | --- | --- | --- |
... ...
| BeamInfo |        | AsuccessionofNBeamInfosub-blocks,seedefinitionbelow |     |     |     |
| -------- | ------ | --------------------------------------------------- | --- | --- | --- |
| Padding  | u1[..] | Paddingbytes,see4.1.5                               |     |     |     |
sub-blockdefinition:
BeamInfo
| Parameter | Type Units | Do-Not-Use |                                                           | Description |     |
| --------- | ---------- | ---------- | --------------------------------------------------------- | ----------- | --- |
|           | u1         |            | SVIDassociatedtothesatelliteforwhichinformationisprovided |             |     |
SVID
|     |     |     | inthissub-block. | SVIDrangesfrom107to119. | Seealsosection |
| --- | --- | --- | ---------------- | ----------------------- | -------------- |
4.1.9.
| SatName | c1[9] |     | SatelliteName,rightpaddedwithzeros |     |     |
| ------- | ----- | --- | ---------------------------------- | --- | --- |
SatLongitude i2 0.01degrees−32768 SatelliteLongitude(positiveeastofGreenwich)
| BeamFreq | u4 1Hz | 0   | L-bandbeamcenterfrequency |     |     |
| -------- | ------ | --- | ------------------------- | --- | --- |
|          | u1[..] |     | Paddingbytes,see4.1.5     |     |     |
Padding
376

4SBFReference
FugroDDSNumber: 4211
"OnChange" interval:1s
This block contains various internal parameters from the Fugro decoder. It should be used
formaintenanceandsupportonly.
Thedetaileddefinitionofthisblockisnotavailableinthisdocument.
377

4SBFReference
LBandRawNumber: 4212
|     | "OnChange" | interval:outputeachtimenewdataisavailable |     |
| --- | ---------- | ----------------------------------------- | --- |
This block contains the raw user data from an L-band beam. Note that the block may be
emptyforbeamstransmittingproprietarydata.
| Parameter | Type Units          | Do-Not-Use           | Description |
| --------- | ------------------- | -------------------- | ----------- |
| Sync1     | c1                  |                      |             |
| Sync2     | c1                  |                      |             |
| CRC       | u2                  | BlockHeader,see4.1.1 |             |
| ID        | u2                  |                      |             |
| Length    | u2 1byte            |                      |             |
| TOW       | u4 0.001s4294967295 |                      |             |
Externaltimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
u2 NumberofUserDatabytesintheUserDatafield.
N
Frequency u4 1Hz Nominalfrequencyofthebeamforwhichdataisprovidedinthisblock.
0
| UserData | u1[N] | TheUserDatabytes |     |
| -------- | ----- | ---------------- | --- |
Rev1 Channel u1 ThechannelnumberoftheLBRchanneltowhichthedatabelongs.
u1[..] Paddingbytes,see4.1.5
Padding
378

4SBFReference
FugroStatusNumber: 4214
|     | "OnChange" | interval:1s |     |
| --- | ---------- | ----------- | --- |
This block contains various internal parameters from the Fugro decoder. It should be used
formaintenanceandsupportonly.
| Parameter | Type Units          | Do-Not-Use           | Description |
| --------- | ------------------- | -------------------- | ----------- |
| Sync1     | c1                  |                      |             |
| Sync2     | c1                  |                      |             |
| CRC       | u2                  | BlockHeader,see4.1.1 |             |
| ID        | u2                  |                      |             |
| Length    | u2 1byte            |                      |             |
| TOW       | u4 0.001s4294967295 |                      |             |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
u1[2] Reservedforfutureuse,tobeignoredbydecodingsoftware
Reserved
| Status | u4  | BitfieldindicatingtheFugrostatus: |     |
| ------ | --- | --------------------------------- | --- |
Bit0: LicenseExpiredError
Bit1: OutofRegionError
Bit2: ErrorWet
Bit3: LinkError
Bit4: NoMeasurementsError
Bit5: NoEphemeridesError
Bit6: NoPositionError
Bit7: NoTimeError
Bit8: VelocityError
Bit9: StationsError
Bit10: MessageMappingError
Bit11: AltitudeError
Bit12: SpoofingAlertError
Bit13: Reserved
Bit14: Resultrejected
Bit15: NoPPPEngineError
Bit16: NoL1StationsWarning
Bit17: NoL1AlmanacWarning
Bit18: NoL1DatumMessageWarning
Bit19: NoL1MappingMessageWarning
Bit20: NoL1CorrectionsWarning
Bits21-24:Reserved
Bit25: SpoofingAlertWarning
Bit26: NoStaticInitializationModeWarning
Bit27: SatellitesUpdatedWarning
Bit28: GlobalBeamsUpdatedWarning
Bit29: EllipsoidsUpdatedWarning
Bit30: Datum’sUpdatedWarning
Bit31: UpdateNeededWarning
| SubStartingTime | i4 1s | 0 SubscriptionstartingtimeinGPSSec. |     |
| --------------- | ----- | ----------------------------------- | --- |
SubExpirationTime i4 1s 0 SubscriptionexpirationtimeinGPSSec.
| SubHourGlass | i4 1s | SubscriptionHourGlassinSec. |     |
| ------------ | ----- | --------------------------- | --- |
379

4SBFReference
SubscribedMode u4 SubscribedMode:
Bit0: EngineModeXP
Bit1: EngineModeHP
Bit2: EngineModeG2
Bit3: EngineModeL1
Bit4: EngineModeG4
Bit5: Reserved
Bit6: EngineModePLUS
Bit7: EngineModeVBS
Bit8: GPS
Bit9: GLONASS
Bit10: Galileo
Bit11: BeiDou
Bits12-16:Reserved
Bit17: AuthenticationEnabled
Bits18-31:Reserved
SubCurrentMode u4 CurrentMode:
Bit0: EngineModeXP
Bit1: EngineModeHP
Bit2: EngineModeG2
Bit3: EngineModeL1
Bit4: EngineModeG4
Bit5: Reserved
Bit6: EngineModePLUS
Bit7: EngineModeVBS
Bit8: GPS
Bit9: GLONASS
Bit10: Galileo
Bit11: BeiDou
Bits12-16:Reserved
Bit17: AuthenticationEnabled
Bits18-31:Reserved
SubLinkVector u4 4294967295 SubscriptionLinkVector
CRCGoodCount u4 4294967295 MessageCRCGoodCount
CRCBadCount u4 4294967295 MessageCRCBadCount
LbandTrackerStatusIdxu2 0 Bit field indicating which TrackData sub-blocks of the
LbandTrackerStatus describe the beams currently used
Rev1
bytheFugrolibrary. Ifbiti isset,theTrackDatasub-blockwith
indexidescribesabeamthatisusedbytheFugrolibrary.
Padding u1[..] Paddingbytes,see4.1.5
380

4SBFReference
| 4.2.15               | Status | Blocks     |                                         |      |     |     |     |
| -------------------- | ------ | ---------- | --------------------------------------- | ---- | --- | --- | --- |
| ChannelStatusNumber: |        |            |                                         | 4013 |     |     |     |
|                      |        | "OnChange" | interval:defaultPVToutputrate(see4.1.8) |      |     |     |     |
Thisblockdescribesthecurrentsatelliteallocationandtrackingstatusoftheactivereceiver
channels. Activechannelsarechannelstowhichasatellitehasbeenallocated.
This block uses a two-level sub-block structure analogous to that of the block.
MeasEpoch
For each active channel, a ChannelSatInfo sub-block contains all satellite-dependent
information such as health, azimuth and elevation. Each of these sub-blocks contains N2
ChannelStateInfosub-blocks,N2beingthenumberofactiveantennasinagivenchannel
(for single-antenna receivers, N2 is one). The ChannelStateInfo reports information
suchasthetrackingstatusandPVTusageofagivensignaltypetrackedonagivenantenna.
InactivechannelsarenotcontainedintheChannelStatusblock.
Health, tracking and PVT status fields are available for each satellite. These status fields
consistofasequenceofupto8two-bitfields. Each2-bitfieldcontainsthestatusofoneof
the signals transmitted by the satellite. The position of the 2 bits corresponding to a given
signal is dependent on the constellation, but is otherwise fixed. It is indicated in the tables
below.
GPS:
| Reserved | Reserved | L1C   | L5  | L2C | P2(Y) | P1(Y) | L1CA |
| -------- | -------- | ----- | --- | --- | ----- | ----- | ---- |
| 15 14    | 13 12    | 11 10 | 9 8 | 7 6 | 5 4   | 3 2   | 1 0  |
GLONASS:
| Reserved | Reserved | Reserved | L3  | L2CA | L2P | L1P | L1CA |
| -------- | -------- | -------- | --- | ---- | --- | --- | ---- |
| 15 14    | 13 12    | 11 10    | 9 8 | 7 6  | 5 4 | 3 2 | 1 0  |
Galileo:
| Reserved | E5ab  | E5b   | E5a | E6BC | Reserved | L1BC | Reserved |
| -------- | ----- | ----- | --- | ---- | -------- | ---- | -------- |
| 15 14    | 13 12 | 11 10 | 9 8 | 7 6  | 5 4      | 3 2  | 1 0      |
SBAS:
| Reserved | Reserved | Reserved | Reserved | Reserved | Reserved | L5  | L1  |
| -------- | -------- | -------- | -------- | -------- | -------- | --- | --- |
| 15 14    | 13 12    | 11 10    | 9 8      | 7 6      | 5 4      | 3 2 | 1 0 |
BeiDou:
| Reserved | Reserved | B2b   | B2a | B1C | B3I | B2I | B1I |
| -------- | -------- | ----- | --- | --- | --- | --- | --- |
| 15 14    | 13 12    | 11 10 | 9 8 | 7 6 | 5 4 | 3 2 | 1 0 |
QZSS:
| L5S   | L1CB  | L1S   | L1C | L6  | L5  | L2C | L1CA |
| ----- | ----- | ----- | --- | --- | --- | --- | ---- |
| 15 14 | 13 12 | 11 10 | 9 8 | 7 6 | 5 4 | 3 2 | 1 0  |
NavIC/IRNSS:
Reserved Reserved Reserved Reserved Reserved Reserved Reserved L5
| 15 14 | 13 12 | 11 10 | 9 8 | 7 6 | 5 4 | 3 2 | 1 0 |
| ----- | ----- | ----- | --- | --- | --- | --- | --- |
381

4SBFReference
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
c1
Sync2
| CRC | u2  |     | BlockHeader,see4.1.1 |     |     |     |
| --- | --- | --- | -------------------- | --- | --- | --- |
| ID  | u2  |     |                      |     |     |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- | --- |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |     |
| --- | -------- | ----- | --- | --- | --- | --- |
N u1 NumberofchannelsforwhichstatusareprovidedinthisSBFblock,i.e.
|     |     |     | numberofChannelSatInfosub-blocks. |     | IfNis0,therearenoactive |     |
| --- | --- | --- | --------------------------------- | --- | ----------------------- | --- |
channelsavailableforthisepoch.
SB1Length u1 1byte Length of a ChannelSatInfo sub-block, excluding the nested
ChannelStateInfosub-blocks
| SB2Length | u1 1byte |     | LengthofaChannelStateInfosub-block |     |     |     |
| --------- | -------- | --- | ---------------------------------- | --- | --- | --- |
Reserved u1[3] Reservedforfutureuse,tobeignoredbydecodingsoftware
... ...
SatInfo AsuccessionofNChannelSatInfosub-blocks,seedefinitionbelow
|     | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |
| --- | ------ | --- | --------------------- | --- | --- | --- |
Padding
sub-blockdefinition:
ChannelSatInfo
| Parameter | Type Units | Do-Not-Use |                      | Description |     |     |
| --------- | ---------- | ---------- | -------------------- | ----------- | --- | --- |
|           | u1         |            | SatelliteID,see4.1.9 |             |     |     |
SVID
FreqNr u1 ForGLONASSFDMAsignals,thisisthefrequencynumber,withanoff-
0
setof8.Itrangesfrom1(correspondingtoanactualfrequencynum-
berof-7)to21(correspondingtoanactualfrequencynumberof13).
Otherwise,FreqNrisreservedandmustbeignoredbythedecoding
software.
|     | u1[2] |     | Reservedforfutureuse,tobeignoredbydecodingsoftware |     |     |     |
| --- | ----- | --- | -------------------------------------------------- | --- | --- | --- |
Reserved1
| Azimuth/RiseSet | u2  |     | bitfield: |     |     |     |
| --------------- | --- | --- | --------- | --- | --- | --- |
1degree511 Bits0-8: Azimuth[0,359].0isNorth,andAzimuthincreasestowards
East.
Bits9-13: Reserved
Bits14-15:Rise/SetIndicator:
3
0: Satellitesetting
1: Satelliterising
3: Elevationrateunknown
HealthStatus u2 Sequenceof2-bithealthstatusfields,eachofthemtakingoneofthe
followingvalues:
0:healthunknown,ornotapplicable
1:healthy
3:unhealthy
|     |     |     | The 2-bit health | status is a | condensed version of | the health sta- |
| --- | --- | --- | ---------------- | ----------- | -------------------- | --------------- |
tusassentbythesatellite.ForSBAS,thehealthstatusissetfromthe
almanacdata(MT17).
Elevation i1 1degree−128 Elevation[-90,90]relativetolocalhorizontalplane
| N2  | u1  |     | Number of      | ChannelStateInfo | blocks                  | following this |
| --- | --- | --- | -------------- | ---------------- | ----------------------- | -------------- |
|     |     |     | ChannelSatInfo | block. There     | is one ChannelStateInfo | sub-           |
blockperantenna.
|     | u1  |     | Channelnumber,seesection4.1.11. |     |     |     |
| --- | --- | --- | ------------------------------- | --- | --- | --- |
RxChannel
Reserved2 u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- |
StateInfo ... ... AsuccessionofN2ChannelStateInfosub-blocks,seedefinitionbelow
382

4SBFReference
| ChannelStateInfo | sub-blockdefinition:              |             |
| ---------------- | --------------------------------- | ----------- |
| Parameter        | Type Units                        | Description |
| Antenna          | u1 Antennanumber(0formainantenna) |             |
u1 Reservedforfutureuse,tobeignoredbydecodingsoftware
Reserved
TrackingStatus u2 Sequenceof2-bittrackingstatusfields,eachofthemtakingoneofthefollowingvalues:
0:idleornotapplicable
1:Search
2:Sync
3:Tracking
PVTStatus u2 Sequenceof2-bitPVTstatusfields,eachofthemtakingoneofthefollowingvalues:
0:notused
1:waitingforephemeris
2:used
3:rejected
| PVTInfo | u2 Internalinfo              |     |
| ------- | ---------------------------- | --- |
| Padding | u1[..] Paddingbytes,see4.1.5 |     |
383

4SBFReference
| ReceiverStatusNumber: |     |                        | 4014 |     |     |     |
| --------------------- | --- | ---------------------- | ---- | --- | --- | --- |
|                       |     | "OnChange" interval:1s |      |     |     |     |
The ReceiverStatus block provides general information on the status of the re-
ceiver.
| Parameter | Type Units | Do-Not-Use           |     | Description |     |     |
| --------- | ---------- | -------------------- | --- | ----------- | --- | --- |
| Sync1     | c1         |                      |     |             |     |     |
| Sync2     | c1         |                      |     |             |     |     |
|           | u2         | BlockHeader,see4.1.1 |     |             |     |     |
CRC
| ID     | u2       |     |     |     |     |     |
| ------ | -------- | --- | --- | --- | --- | --- |
| Length | u2 1byte |     |     |     |     |     |
u4 0.001s4294967295
TOW
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |     |
| --- | -------- | ----- | --- | --- | --- | --- |
CPULoad u1 1% 255 Loadonthereceiver’sCPU.Theloadshouldstaybelow80%innormal
operation.Higherloadsmightresultindataloss.
ExtError u1 Bitfieldreportingexternalerrors,i.e. errorsdetectedinexternaldata.
Upondetectionofanerror,thecorrespondingbitissetforadurationof
onesecond,andthenresets.
Bit0: SISERROR:setifaviolationofthesignal-in-spaceICDhasbeen
|     |     |     | detected         | for at least one satellite     | while that | satellite is re- |
| --- | --- | --- | ---------------- | ------------------------------ | ---------- | ---------------- |
|     |     |     | portedashealthy. | Usethecommand"lif,SisError"for |            |                  |
details.
|     |     | Bit1: | DIFFCORRERROR: | set when | an anomaly has | been detected |
| --- | --- | ----- | -------------- | -------- | -------------- | ------------- |
inanincomingdifferentialcorrectionstream,causingthere-
|     |     |     | ceivertofailtodecodethecorrections. |     | Usethecommand |     |
| --- | --- | --- | ----------------------------------- | --- | ------------- | --- |
"lif,DiffCorrError"fordetails.
|     |     | Bit2: | EXTSENSORERROR: | set when | a malfunction | has been de- |
| --- | --- | ----- | --------------- | -------- | ------------- | ------------ |
tectedonatleastoneoftheexternalsensorsconnectedto
|     |     |     | thereceiver. | Usethecommand"lif, | ExtSensorError" |     |
| --- | --- | --- | ------------ | ------------------ | --------------- | --- |
fordetails.
Bit3: SETUPERROR:setwhenaconfiguration/setuperrorhasbeen
|     |     |     | detected.    | An example of     | such error is when | a remote |
| --- | --- | --- | ------------ | ----------------- | ------------------ | -------- |
|     |     |     | NTRIP Caster | is not reachable. | Use the command    | "lif,    |
SetupError"fordetails.
Bits4-7: Reserved
UpTime u4 1s Numberofsecondselapsedsincethestart-upofthereceiver,orsince
thelastreset.
384

4SBFReference
RxState u4 Bitfieldindicatingthestatusofkeycomponentsofthereceiver:
Bit0: Reserved
Bit1: ACTIVEANTENNA:thisbitissetwhenanactiveGNSSantenna
issensed,i.e. whencurrentisdrawnfromtheantennacon-
nector.
Bit2: EXT_FREQ:thisbitissetifanexternalfrequencyreferenceis
detectedatthe10MHzinput,andclearedifthereceiveruses
itsowninternalclock.
Bit3: EXT_TIME:thisbitissetifapulsehasbeendetectedonthe
TimeSyncinput.
Bit4: WNSET:seecorrespondingbitintheSyncLevelfieldofthe
ReceiverTimeblock.
Bit5: TOWSET:seecorrespondingbitintheSyncLevelfieldofthe
ReceiverTimeblock.
Bit6: FINETIME:seecorrespondingbitintheSyncLevelfieldof
theReceiverTimeblock.
Bit7: INTERNALDISK_ACTIVITY:thisbitissetforonesecondeach
timedataisloggedtotheinternaldisk(DSK1). Ifthelogging
rateislargerthan1Hz,setcontinuously.
Bit8: INTERNALDISK_FULL: this bit is set when the internal disk
(DSK1)isfull. Adiskisfullwhenitisfilledto95%ofitstotal
capacity.
Bit9: INTERNALDISK_MOUNTED: this bit is set when the internal
disk(DSK1)ismounted.
Bit10: INT_ANT:thisbitissetwhentheGNSSRFsignalistakenfrom
theinternalantennainput,andclearedwhenitcomesfrom
theexternalantennainput(onlyapplicableonreceivermod-
elsfeaturinganinternalantennainput).
Bit11: REFOUT_LOCKED: if set, the 10-MHz frequency provided at
theREFOUTconnectorislockedtoGNSStime. Otherwiseit
isfree-running.
Bit12: Reserved
Bit13: EXTERNALDISK_ACTIVITY:thisbitissetforonesecondeach
timedataisloggedtotheexternaldisk(DSK2).Ifthelogging
rateislargerthan1Hz,setcontinuously.
Bit14: EXTERNALDISK_FULL: this bit is set when the external disk
(DSK2)isfull. Adiskisfullwhenitisfilledto95%ofitstotal
capacity.
Bit15: EXTERNALDISK_MOUNTED:thisbitissetwhentheexternal
disk(DSK2)ismounted.
Bit16: PPS_IN_CAL:thisbitissetwhenPPSINdelaycalibrationison-
going.OnlyapplicabletoPolaRx5TRreceivers.
Bit17: DIFFCORR_IN:thisbitissetforonesecondeachtimediffer-
entialcorrectionsaredecoded.Iftheinputrateislargerthan
1Hz,setcontinuously.
Bit18: INTERNET:thisbitissetwhenthereceiverhasInternetaccess.
Ifnotset,thereiseithernoInternetaccess,orthereceiver
couldnotreliablydeterminethestatus.
Bits19-31:Reserved
385

4SBFReference
RxError u4 Bitfieldindicatingwhetheranerroroccurredpreviously. Ifthisfieldis
notequaltozero,atleastoneerrorhasbeendetected.
Bit0: Reserved
Bit1: Reserved
Bit2: Reserved
Bit3: SOFTWARE:setupondetectionofasoftwarewarningorerror.
Thisbitisresetbythecommand"lif, error".
Bit4: WATCHDOG: set when the watchdog expired at least once
sincethelastpower-on.
Bit5: ANTENNA: set when antenna overcurrent condition is de-
tected.
Bit6: CONGESTION:setwhenanoutputdatacongestionhasbeen
detectedonatleastoneofthecommunicationportsofthe
receiverduringthelastsecond.
Bit7: Reserved
Bit8: MISSEDEVENT: set when an external event congestion has
beendetectedduringthelastsecond.Itindicatesthatthere-
ceiverisreceivingtoomanyeventsonitsEVENTxpins.
Bit9: CPUOVERLOAD:setwhentheCPUloadislargerthan90%.
Bit10: INVALIDCONFIG:setifoneormoreconfigurationfile(e.g.per-
missions)isinvalidorabsent.
Bit11: OUTOFGEOFENCE:setifthereceiveriscurrentlyoutofitsper-
Rev1
mittedregionofoperation(geofencing).
Bit12: Reserved
Bit13: Reserved
Bit14: Reserved
Bit15: Reserved
Bit16: Reserved
Bits17-31:Reserved
N u1 NumberofAGCStatesub-blocksthisblockcontains.
SBLength u1 1byte LengthofaAGCStatesub-block.
CmdCount u1 0 Commandcycliccounter,incrementedeachtimeacommandisentered
thatchangesthereceiverconfiguration. Afterthecounterhasreached
255,itresetsto1.
Temperature u1 1◦C 0 Receivertemperaturewithanoffsetof100.Remove100togetthetem-
peratureindegreeCelsius.
AGCState ... ... AsuccessionofNAGCStatesub-blocks,seedefinitionbelow
Padding u1[..] Paddingbytes,see4.1.5
386

4SBFReference
| AGCState sub-blockdefinition: |                       |                                                |     |             |     |     |
| ----------------------------- | --------------------- | ---------------------------------------------- | --- | ----------- | --- | --- |
| Parameter                     | Type Units Do-Not-Use |                                                |     | Description |     |     |
| FrontEndID                    | u1                    | BitfieldindicatingthefrontendcodeandantennaID: |     |             |     |     |
Bits0-4:frontendcode:
|     |     | 0:  | GPSL1/E1                           |     |     |     |
| --- | --- | --- | ---------------------------------- | --- | --- | --- |
|     |     | 1:  | GLOL1                              |     |     |     |
|     |     | 2:  | E6                                 |     |     |     |
|     |     | 3:  | GPSL2                              |     |     |     |
|     |     | 4:  | GLOL2                              |     |     |     |
|     |     | 5:  | L5/E5a/B2a                         |     |     |     |
|     |     | 6:  | E5b/B2b                            |     |     |     |
|     |     | 7:  | E5(a+b)                            |     |     |     |
|     |     | 8:  | CombinedGPS/GLONASS/SBAS/GalileoL1 |     |     |     |
|     |     | 9:  | CombinedGPS/GLONASSL2              |     |     |     |
|     |     | 10: | MSS/L-band                         |     |     |     |
|     |     | 11: | B1                                 |     |     |     |
|     |     | 12: | B3                                 |     |     |     |
|     |     | 13: | S-band                             |     |     |     |
|     |     | 14: | CombinedBeiDouB3andGalileoE6       |     |     |     |
Bits5-7:AntennaID:0formain,1forAux1and2forAux2
|     | i1 1dB | AGCgain,indB. |     |     |     |     |
| --- | ------ | ------------- | --- | --- | --- | --- |
Gain −128
|     |     | The Do-Not-Use | value is used | to indicate | that the frontend | PLL is |
| --- | --- | -------------- | ------------- | ----------- | ----------------- | ------ |
notlocked.
SampleVar u1 0 NormalizedvarianceoftheIFsamples. Thenominalvalueforthisvari-
anceis100.
BlankingStat u1 1% Currentpercentageofsamplesbeingblankedbythepulseblankingunit.
Thisfieldisalways0forreceiverwithoutpulseblankingunit.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- | --- |
387

4SBFReference
| SatVisibilityNumber: |            |     | 4012        |     |
| -------------------- | ---------- | --- | ----------- | --- |
|                      | "OnChange" |     | interval:1s |     |
Thisblockcontainstheazimuthandelevationofallthesatellitesabovethehorizonforwhich
theephemerisoralmanacisavailable.
| Parameter | Type Units          | Do-Not-Use           |     | Description |
| --------- | ------------------- | -------------------- | --- | ----------- |
| Sync1     | c1                  |                      |     |             |
| Sync2     | c1                  |                      |     |             |
| CRC       | u2                  | BlockHeader,see4.1.1 |     |             |
| ID        | u2                  |                      |     |             |
| Length    | u2 1byte            |                      |     |             |
| TOW       | u4 0.001s4294967295 |                      |     |             |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |
| --- | -------- | ----- | --- | --- |
u1 NumberofsatellitesforwhichinformationisprovidedinthisSBFblock,
N
i.e.numberofSatInfosub-blocks.
| SBLength | u1 1byte | LengthofoneSatInfosub-block |     |     |
| -------- | -------- | --------------------------- | --- | --- |
SatInfo ... ... AsuccessionofNSatInfosub-blocks,seedefinitionbelow
| Padding                      | u1[..]     | Paddingbytes,see4.1.5 |                                                       |             |
| ---------------------------- | ---------- | --------------------- | ----------------------------------------------------- | ----------- |
| SatInfo sub-blockdefinition: |            |                       |                                                       |             |
| Parameter                    | Type Units | Do-Not-Use            |                                                       | Description |
| SVID                         | u1         |                       | SatelliteID,see4.1.9                                  |             |
|                              | u1         |                       | ForGLONASSFDMAsignals,thisisthefrequencynumber,withan |             |
| FreqNr                       |            | 0                     |                                                       |             |
offsetof8.Itrangesfrom1(correspondingtoanactualfrequency
numberof-7)to21(correspondingtoanactualfrequencynumber
of13).Otherwise,FreqNrisreservedandmustbeignoredbythe
decodingsoftware.
Azimuth u2 0.01degrees65535 Azimuth.0isNorth,andazimuthincreasestowardsEast.
Elevation i2 0.01degrees−32768 Elevationrelativetolocalhorizontalplane.
| RiseSet | u1  |     | Rise/setindicator: |     |
| ------- | --- | --- | ------------------ | --- |
0: satellitesetting
1: satelliterising
255: elevationrateunknown
| SatelliteInfo | u1  |     | Satellitevisibilityinfobasedon: |     |
| ------------- | --- | --- | ------------------------------- | --- |
1: almanac
2: ephemeris
255: unknown
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --- | --------------------- | --- |
388

4SBFReference
InputLinkNumber: 4090
|     | "OnChange" | interval:1s |     |
| --- | ---------- | ----------- | --- |
TheInputLinkblockreportsstatisticsofthenumberofbytesandmessagesreceivedand
acceptedoneachactiveconnectiondescriptor.
Per connection descriptor, the receiver maintains two byte counters (NrBytesReceived
and NrBytesAccepted) and two message counters (NrMsgReceived and
NrMsgAccepted), which are reported in the sub-blocks. These counters provide use-
fulinformationonthequalityofthetransmissionlink,andofthebandwidthefficiency.
These counters (as well as the age of the last message) are reset simultaneously on
thefollowingevents:
• start-upofthereceiver
• overflowofoneofthecounters
• changeofinputtype
• deactivationofaconnectiondescriptor,e.g. ondisconnectionofUSBorIPports.
Thereisonesub-blockperconnectiondescriptorforwhichstatisticsisavailable.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |
| --- | --- | -------------------- | --- |
| ID  | u2  |                      |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |
| --- | ------------------- | --- | --- |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
N u1 Numberofconnectiondescriptorsforwhichcommunicationlinkstatis-
ticsareincluded
| SBLength | u1 1byte | LengthofoneInputStatsSubsub-block. |     |
| -------- | -------- | ---------------------------------- | --- |
InputStats ... ... AsuccessionofNInputStatsSubsub-blocks,seedefinitionbelow
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
389

4SBFReference
InputStatsSub sub-blockdefinition:
Parameter Type Units Do-Not-Use Description
CD u1 Identifieroftheconnectiontowhichthisinformationapplies:
ValueofConnectiontype Example
CD
0-31 COMx,withx=CD 1:COM1
32-47 USBx,withx=CD-32 33:USB1
48-63 OTGx,withx=CD-48 49:OTG1
64-95 IPx,withx=CD-54 64:IP10
96-127 DSKx,withx=CD-96 97:DSK1
128-159 NTRx,withx=CD-128(NTRIPconnections) 129:NTR1
160-191 IPSx,withx=CD-160(IPserverconnections) 161:IPS1
192 BT01(Bluetoothconnection)
193 BT02(Bluetoothconnection)
196 UHF1(UHFModem)
200-205 IPRx,withx=CD-200(IPreceiveconnections) 201:IPR1
210 DCL1(cellulardata-callconnection)
214 CAN1(CANstreaminterface)
215-219 Reserved
220 SPI1(SPIinterface)
221-255 Reserved
Type u1 Typeofdata:
0: none
1: DaisyChain(includes"echo"messages)
32: CMD
33: SBF
34: AsciiDisplay(seesetDataInOutcommand)
35: RINEX
36: CGGTTS
40: BINEX
64: NMEA
96: RTCMv2
97: RTCMv3
98: CMRv2
99: RTCMV(aproprietaryvariantofRTCMv2)
100: SPARTN
101: LBMP
110: rawLBAS1frome.g.NTRIP
111: rawLBAS2frome.g.NTRIP
118: rawLBANDdatafromBeam1
119: rawLBANDdatafromBeam2
120: rawLBANDdatafromBeam3
121: rawLBANDdatafromBeam4
128: Reserved
129: Reserved
130: Reserved
131: SBG(IMUsensor)
132: Reserved
133: Reserved
134: Reserved
135: Reserved
136: Reserved
137: ADIS
160: ASCIIIn
AgeOfLastMessage u2 1s 65535 Ageofthelastacceptedmessage.
Iftheageisolderthan65534s,itisclippedto65534s.
NrBytesReceived u4 1byte 4294967295 Totalnumberofbytesreceived(7)
390

4SBFReference
NrBytesAccepted u4 1byte 4294967295 Totalnumberofbytes(7)inmessagesthatpassedthecheckforthis
typeofinput(CRC,paritycheck,...).
|     |     | The ratio | of NrBytesAccepted | to NrBytesReceived | gives |
| --- | --- | --------- | ------------------ | ------------------ | ----- |
anindicationofthequalityofthecommunicationlink.
|     | u4 1message | TotalnumberofmessagesoftypeTypereceived. |     |     |     |
| --- | ----------- | ---------------------------------------- | --- | --- | --- |
NrMsgReceived
NrMsgAccepted u4 1message TotalnumberofmessagesoftypeTypethatwereinterpretedand
usedbythereceiver.
|     |     | The ratio | of NrMsgAccepted | to NrMsgReceived | gives an in- |
| --- | --- | --------- | ---------------- | ---------------- | ------------ |
dicationofthebandwidthusageefficiency
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
(7) Notethat,forRTCM2.x,one8-bitbytecontains6RTCMdatabits.
391

4SBFReference
OutputLinkNumber: 4091
|     | "OnChange" | interval:1s |     |
| --- | ---------- | ----------- | --- |
The OutputLink block reports statistics of the number of bytes sent on each active
connectiondescriptor.
Per connection descriptor, the receiver maintains two byte counters NrBytesProduced
and NrBytesSent, which are reported in the sub-block. They provide an indication of the
amountofdataoutputanddatalostonagivenconnection.
Thesecountersareresetsimultaneouslyonthefollowingevents:
• start-upofthereceiver
• overflowofoneofthecounters
• deactivationofaconnectiondescriptor,e.g. ondisconnectionofUSBorIPports
• changeofCOMportsettings.
There is one sub-block per connection descriptor for which statistics is
OutputStatsSub
available. Each OutputStatsSub sub-block contains a number of OutputTypeSub sub-
blocks. Thesesub-blocksindicatewhichdatatypehasbeenoutputthroughtheconnection
inquestionduringthelastsecond. Ifnooutputhappenedduringthelastsecond,thereisno
OutputTypeSubsub-block.
| Parameter | Type Units | Do-Not-Use           | Description |
| --------- | ---------- | -------------------- | ----------- |
| Sync1     | c1         |                      |             |
| Sync2     | c1         |                      |             |
| CRC       | u2         | BlockHeader,see4.1.1 |             |
| ID        | u2         |                      |             |
| Length    | u2 1byte   |                      |             |
u4 0.001s4294967295
TOW
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535                                                  |     |
| --- | -------- | ------------------------------------------------------ | --- |
| N1  | u1       | NumberofOutputStatsSubsub-blocksinthisOutputLinkblock. |     |
SB1Length u1 1byte Length of an OutputStatsSub sub-block, excluding the nested
OutputTypeSubsub-block
| SB2Length | u1 1byte | LengthofanOutputTypeSubsub-block |     |
| --------- | -------- | -------------------------------- | --- |
| Reserved  | u1[3]    | Reservedforfutureuse             |     |
OutputStats ... ... AsuccessionofN1OutputStatsSubsub-blocks,seedefinitionbelow
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
392

4SBFReference
| OutputStatsSub | sub-blockdefinition: |     |     |             |     |     |
| -------------- | -------------------- | --- | --- | ----------- | --- | --- |
| Parameter      | Type Units           |     |     | Description |     |     |
CD u1 Identifieroftheconnectiontowhichthisinformationapplies:
|     |     | ValueofConnectiontype |     |     |     | Example |
| --- | --- | --------------------- | --- | --- | --- | ------- |
CD
|     |     | 0-31 COMx,withx=CD                             |     |     |     | 1:COM1   |
| --- | --- | ---------------------------------------------- | --- | --- | --- | -------- |
|     |     | 32-47 USBx,withx=CD-32                         |     |     |     | 33:USB1  |
|     |     | 48-63 OTGx,withx=CD-48                         |     |     |     | 49:OTG1  |
|     |     | 64-95 IPx,withx=CD-54                          |     |     |     | 64:IP10  |
|     |     | 96-127 DSKx,withx=CD-96                        |     |     |     | 97:DSK1  |
|     |     | 128-159 NTRx,withx=CD-128(NTRIPconnections)    |     |     |     | 129:NTR1 |
|     |     | 160-191 IPSx,withx=CD-160(IPserverconnections) |     |     |     | 161:IPS1 |
192 BT01(Bluetoothconnection)
193 BT02(Bluetoothconnection)
196 UHF1(UHFModem)
|     |     | 200-205 IPRx,withx=CD-200(IPreceiveconnections) |     |     |     | 201:IPR1 |
| --- | --- | ----------------------------------------------- | --- | --- | --- | -------- |
210 DCL1(cellulardata-callconnection)
214 CAN1(CANstreaminterface)
215-219 Reserved
220 SPI1(SPIinterface)
221-255 Reserved
N2 u1 Number of OutputTypeSub sub-blocks included at the end of this
OutputStatsSubsub-block
AllowedRate u2 1kbyte/sMaximumdataraterecommendedonthisconnection
NrBytesProduced u4 1byte Totalnumberofbytesproducedbythereceiver.SeealsotheNrBytesSentfield.
NrBytesSent u4 1byte Total number of bytes actually sent (i.e. without congestions or transmission
errors).
|     |     | The ratio | of          | to              | gives an indication | of the |
| --- | --- | --------- | ----------- | --------------- | ------------------- | ------ |
|     |     |           | NrBytesSent | NrBytesProduced |                     |        |
amountofbandwidthoverload.
|     |     | NrBytesSent | and NrBytesProduced | are 32-bit | counters. If one | of them |
| --- | --- | ----------- | ------------------- | ---------- | ---------------- | ------- |
overflows,bothcountersareresettozero.
NrClients u1 Numberofclientscurrentlyconnectedtothisconnection. Mostconnectiontypes
canonlyserveoneclientatatime,buteachIPserver(IPS)portcanserveupto
eightsimultaneousclients.
Rev1 Note that when NrClients is more than one, the fields NrBytesProduced
andNrBytesSentarethenumberofbytesproducedandsenttoeachindividual
client.
| Reserved | u1[3]  | Reservedforfutureuse  |     |     |     |     |
| -------- | ------ | --------------------- | --- | --- | --- | --- |
|          | u1[..] | Paddingbytes,see4.1.5 |     |     |     |     |
Padding
|     | ... ... | AsuccessionofN2OutputTypeSubsub-blocks,seedefinitionbelow |     |     |     |     |
| --- | ------- | --------------------------------------------------------- | --- | --- | --- | --- |
OutputType
393

4SBFReference
OutputTypeSub sub-blockdefinition:
Parameter Type Units Description
Type u1 Typeofdata:
0: none
1: DaisyChain(includes"echo"messages)
32: CMD
33: SBF
34: AsciiDisplay(seesetDataInOutcommand)
35: RINEX
36: CGGTTS
40: BINEX
64: NMEA
96: RTCMv2
97: RTCMv3
98: CMRv2
99: RTCMV(aproprietaryvariantofRTCMv2)
118: rawLBANDdatafromBeam1
119: rawLBANDdatafromBeam2
120: rawLBANDdatafromBeam3
121: rawLBANDdatafromBeam4
Percentage u1 1% Percentageoftheproducedbytesthatbelongtothistype(duringthelastsecond)
Padding u1[..] Paddingbytes,see4.1.5
394

4SBFReference
| NTRIPClientStatusNumber: |     |     | 4053 |
| ------------------------ | --- | --- | ---- |
"OnChange" interval:1s
ThisblockreportsthecurrentstatusoftheNTRIPclientconnections.
| Parameter | Type Units | Do-Not-Use           | Description |
| --------- | ---------- | -------------------- | ----------- |
| Sync1     | c1         |                      |             |
| Sync2     | c1         |                      |             |
| CRC       | u2         | BlockHeader,see4.1.1 |             |
| ID        | u2         |                      |             |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |
| --- | ------------------- | --- | --- |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
N u1 NumberofNTRIPclientconnectionsforwhichstatusisprovidedinthis
block,i.e.numberofNTRIPClientConnectionsub-blocks.
| SBLength | u1 1byte | LengthofoneNTRIPClientConnectionsub-block |     |
| -------- | -------- | ----------------------------------------- | --- |
... ... AsuccessionofNNTRIPClientConnectionsub-blocks,
NTRIPClientConnection seedefinition
below
| Padding               | u1[..]     | Paddingbytes,see4.1.5 |             |
| --------------------- | ---------- | --------------------- | ----------- |
| NTRIPClientConnection |            | sub-blockdefinition:  |             |
| Parameter             | Type Units |                       | Description |
CDIndex u1 IndexoftheNTRIPconnection(1forNTR1,2forNTR2,etc)forwhichstatusisprovided
inthissub-block.
| Status | u1  | NTRIPclientstatus: |     |
| ------ | --- | ------------------ | --- |
0: Connectiondisabled
1: Initializing
2: Running, differentialcorrectionsarebeingreceivedandthelinkstatisticsis
availableintheInputLinkblock.
3: Errordetected,theerrorcodeisprovidedinthenextfield.
4: Retrying,clientencounteredanerror,wearetryingtoreconnect. Theerror
codeisprovidedinthenextfield.
5: DisabledsincethesettingsareaduplicateofanotheractiveNTRIPconnection.
| ErrorCode | u1  | NTRIPerrorcode: |     |
| --------- | --- | --------------- | --- |
0: Noerror
1: Initializationerror(e.g.sourcetableretrievalfailure)
2: Authenticationerror
3: Connectionerror
4: Mountpointdoesnotexist
5: Mountpointunavailable
6: WaitingforGGA
7: GGAsendingdisabledwhenrequiredbymountpoint
8: Resolvinghostfailed
9: Outofregion
10: TLSsetuperror
11: TLShandshakeerror
12: TLSfingerprinterror
13: TLStimenotknown
254: Unknownerror
Info u1 BitfieldindicatingmiscellaneousinfoabouttheConnectionstatus:
Bit0: TLSwasusedtomakesecureNTRIPconnectionifthisbitisset
Bits1-7:Reserved
|     | u1[..] | Paddingbytes,see4.1.5 |     |
| --- | ------ | --------------------- | --- |
Padding
395

4SBFReference
| NTRIPServerStatusNumber: |     |     | 4122 |
| ------------------------ | --- | --- | ---- |
"OnChange" interval:1s
ThisblockreportsthecurrentstatusoftheNTRIPserverconnections.
| Parameter | Type Units | Do-Not-Use           | Description |
| --------- | ---------- | -------------------- | ----------- |
| Sync1     | c1         |                      |             |
| Sync2     | c1         |                      |             |
| CRC       | u2         | BlockHeader,see4.1.1 |             |
| ID        | u2         |                      |             |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |
| --- | ------------------- | --- | --- |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
N u1 NumberofNTRIPserverconnectionsforwhichstatusisprovidedinthis
block,i.e.numberofNTRIPServerConnectionsub-blocks.
| SBLength | u1 1byte | LengthofoneNTRIPServerConnectionsub-block |     |
| -------- | -------- | ----------------------------------------- | --- |
... ... AsuccessionofNNTRIPServerConnectionsub-blocks,
NTRIPServerConnection seedefinition
below
| Padding               | u1[..]     | Paddingbytes,see4.1.5 |             |
| --------------------- | ---------- | --------------------- | ----------- |
| NTRIPServerConnection |            | sub-blockdefinition:  |             |
| Parameter             | Type Units |                       | Description |
CDIndex u1 IndexoftheNTRIPconnection(1forNTR1,2forNTR2,etc)forwhichstatusisprovided
inthissub-block.
| Status | u1  | NTRIPserverstatus: |     |
| ------ | --- | ------------------ | --- |
0: Connectiondisabled
1: Initializing
2: Running,differentialcorrectionsarebeingsentandthelinkstatisticsisavail-
ableintheOutputLinkblock.
3: Errordetected,theerrorcodeisprovidedinthenextfield.
4: Errordetected.Currentlytryingtoreconnect.Theerrorcodeisprovidedinthe
nextfield.
5: DisabledsincethesettingsareaduplicateofanotheractiveNTRIPconnection.
| ErrorCode | u1  | NTRIPerrorcode: |     |
| --------- | --- | --------------- | --- |
0: Noerror
1: Initializationerror
2: Authenticationerror
3: Connectionerror
4: Mountpointdoesnotexist
5: Configurationconflicterror
6: Resolvinghostfailed
7: TLSsetuperror
8: TLShandshakeerror
9: TLSfingerprinterror
10: TLStimenotknown
254: Unknownerror
|     | u1  | BitfieldindicatingmiscellaneousinfoabouttheConnectionstatus: |     |
| --- | --- | ------------------------------------------------------------ | --- |
Info
Bit0: TLSwasusedtomakesecureNTRIPconnectionifthisbitisset
Bits1-7:Reserved
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
396

4SBFReference
| IPStatusNumber: |     | 4058 |     |     |     |
| --------------- | --- | ---- | --- | --- | --- |
"OnChange" interval:outputeachtimeoneormoreIPparameterschange
This block contains information on the receiver’s Ethernet interface (hostname, IP address,
gateway,netmaskandMACaddress).
| Parameter | Type Units          | Do-Not-Use |                      | Description |     |
| --------- | ------------------- | ---------- | -------------------- | ----------- | --- |
| Sync1     | c1                  |            |                      |             |     |
| Sync2     | c1                  |            |                      |             |     |
| CRC       | u2                  |            | BlockHeader,see4.1.1 |             |     |
| ID        | u2                  |            |                      |             |     |
| Length    | u2 1byte            |            |                      |             |     |
| TOW       | u4 0.001s4294967295 |            |                      |             |     |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |             |                                         |     |
| --- | -------- | ----- | ----------- | --------------------------------------- | --- |
|     | u1[6]    |       | MACaddress. | ThefirstbytecorrespondstotheMSBofthead- |     |
MACAddress
dress.
IPAddress u1[16] Allelementssetto0IPaddress.Forfutureupgradability,thisfieldcancontaina128-
|     |     |     | bitIPv6address. | Inthecurrentfirmwareversion, | thefirst12 |
| --- | --- | --- | --------------- | ---------------------------- | ---------- |
bytesarealwayssetto0,andthelast4bytescontaintheIPv4IP
address,oraresettozeroiftheIPaddressisnotknownornot
applicable.
Gateway u1[16] Allelementssetto0Gatewayaddress.Forfutureupgradability,thisfieldcancontain
a128-bitIPv6address.Inthecurrentfirmwareversion,thefirst
12bytesarealwayssetto0,andthelast4bytescontaintheIPv4
IPaddress,oraresettozeroifthegatewayaddressisnotknown
ornotapplicable.
Netmask u1 255 Numberofbitsusedtoidentifythenetwork(CIDRnotation).
Reserved u1[3] Reservedforfutureuse,tobeignoredbydecodingsoftware.
HostName c1[32] ReceiverhostnameontheEthernetinterface, oremptyifnot
| Rev1    |        |     | known.                |     |     |
| ------- | ------ | --- | --------------------- | --- | --- |
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |
397

4SBFReference
| DynDNSStatusNumber: |            |             | 4105 |     |     |     |
| ------------------- | ---------- | ----------- | ---- | --- | --- | --- |
|                     | "OnChange" | interval:1s |      |     |     |     |
ThisblockcontainsdynamicDNS(DynDNS)statusinformation.
| Parameter | Type Units | Do-Not-Use |                      | Description |     |     |
| --------- | ---------- | ---------- | -------------------- | ----------- | --- | --- |
| Sync1     | c1         |            |                      |             |     |     |
| Sync2     | c1         |            |                      |             |     |     |
| CRC       | u2         |            | BlockHeader,see4.1.1 |             |     |     |
| ID        | u2         |            |                      |             |     |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- | --- |
Receivertimestamp,see4.1.3
| WNc    | u2 1week | 65535 |               |     |     |     |
| ------ | -------- | ----- | ------------- | --- | --- | --- |
| Status | u1       |       | DynDNSstatus: |     |     |     |
0: DynDNSdisabled
1: UpdatingIPaddress
|     |     |     | 2: IPaddressupdatedattheDynDNSserver. |     |     | DynDNSis |
| --- | --- | --- | ------------------------------------- | --- | --- | -------- |
readytouse.
|     |     |     | 254: Error detected, | the error code | is provided | in the next |
| --- | --- | --- | -------------------- | -------------- | ----------- | ----------- |
field.
| ErrorCode | u1  |     | DynDNSerrorcode: |     |     |     |
| --------- | --- | --- | ---------------- | --- | --- | --- |
0: Noerror
1: Unspecifiederror
2: Abusiveupdate
3: Usernameandpasswordmismatch
4: Notacrediteduser
5: Hostnameisnotafully-qualifieddomainname
6: Hostnamedoesnotexistinthisuseraccount
7: Hostnameblockedforupdateabuse
8: Badagent
9: DNSerror
10: DynDNSserverproblemormaintenance
11: DynDNSservernotreachable
IPAddress u1[16] Allelementssetto0IPaddressthathasbeenregisteredattheDynDNSserver. For
futureupgradability,thisfieldcancontaina128-bitIPv6address.
Inthecurrentfirmwareversion,thefirst12bytesarealwaysset
Rev1
to0,andthelast4bytescontaintheIPv4IPaddress,orareset
tozeroiftheIPaddressisnotknownornotapplicable(e.g.be-
causeregistrationfailed).
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- |
398

4SBFReference
| QualityIndNumber: |            |             | 4082 |     |     |     |
| ----------------- | ---------- | ----------- | ---- | --- | --- | --- |
|                   | "OnChange" | interval:1s |      |     |     |     |
The QualityInd block contains quality indicators for the main functions of the receiver.
Eachqualityindicatorisavaluefrom0to10,0correspondingtopoorqualityand10tovery
highquality.
| Parameter | Type Units | Do-Not-Use |     | Description |     |     |
| --------- | ---------- | ---------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |     |             |     |     |
| Sync2     | c1         |            |     |             |     |     |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |     |     |     |
| ------ | ------------------- | --- | --- | --- | --- | --- |
| ID     | u2                  |     |     |     |     |     |
| Length | u2 1byte            |     |     |     |     |     |
| TOW    | u4 0.001s4294967295 |     |     |     |     |     |
Receivertimestamp,see4.1.3
| WNc | u2 1week |     |     |     |     |     |
| --- | -------- | --- | --- | --- | --- | --- |
65535
| N   | u1  |     | Numberofqualityindicatorscontainedinthisblock |     |     |     |
| --- | --- | --- | --------------------------------------------- | --- | --- | --- |
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
Indicators u2[N] Nsuccessivequalityindicators,codedasfollows:
Bits0-7: Qualityindicatortype:
0: Overallquality
1: GNSSsignalsfrommainantenna
2: GNSSsignalsfromaux1antenna
11: RFpowerlevelfromthemainantenna
12: RFpowerlevelfromtheaux1antenna
21: CPUheadroom
25: OCXOstability(onlyavailableonPolaRx5Sre-
ceivers)
30: Basestationmeasurements.Thisindicatoris
onlyavailableinRTKmode.Alowvaluecould
forexamplehintatseveremultipathorinter-
ferenceatthebasestation,oralsoationo-
sphericscintillation.
|     |     |     | 31: | RTK post-processing. | This indicator | is only |
| --- | --- | --- | --- | -------------------- | -------------- | ------- |
availablewhenthepositionmodeisnotRTK.
|     |     |     |     | It indicates | the likelihood of getting | a cm- |
| --- | --- | --- | --- | ------------ | ------------------------- | ----- |
accurateRTKpositionwhenpost-processing
thecurrentdata.
|     |     | Allelementssetto15Bits8-11: | Valueofthisqualityindicator(from0forlowquality |     |     |     |
| --- | --- | --------------------------- | ---------------------------------------------- | --- | --- | --- |
to10forhighquality,or15ifunknown)
Bits12-15:Reservedforfutureuse,tobeignoredbydecoding
software.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- |
399

4SBFReference
| DiskStatusNumber: |            |             | 4059 |     |     |
| ----------------- | ---------- | ----------- | ---- | --- | --- |
|                   | "OnChange" | interval:1s |      |     |     |
Thisblockreportsthesizeandusageofthedisksmountedonthereceiver.
| Parameter | Type Units | Do-Not-Use |                      | Description |     |
| --------- | ---------- | ---------- | -------------------- | ----------- | --- |
| Sync1     | c1         |            |                      |             |     |
| Sync2     | c1         |            |                      |             |     |
| CRC       | u2         |            | BlockHeader,see4.1.1 |             |     |
| ID        | u2         |            |                      |             |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |     |     |
| --- | ------------------- | --- | --- | --- | --- |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |                                              |     |     |
| --- | -------- | ----- | -------------------------------------------- | --- | --- |
| N   | u1       |       | NumberofDiskDatasub-blocksthisblockcontains. |     |     |
|     | u1 1byte |       | LengthofoneDiskDatasub-blocksinbytes.        |     |     |
SBLength
| Reserved | u1[4] |     | Reservedforfutureuse |     |     |
| -------- | ----- | --- | -------------------- | --- | --- |
DiskData ... ... AsuccessionofNDiskDatasub-blocks,seedefinitionbelow
| Padding                       | u1[..]     |            | Paddingbytes,see4.1.5                              |             |     |
| ----------------------------- | ---------- | ---------- | -------------------------------------------------- | ----------- | --- |
| DiskData sub-blockdefinition: |            |            |                                                    |             |     |
| Parameter                     | Type Units | Do-Not-Use |                                                    | Description |     |
| DiskID                        | u1         |            | IDofthedisk,startingat1fortheinternalSDMemoryCard. |             |     |
| Status                        | u1         |            | Bitfield:                                          |             |     |
Bit0: DISK_MOUNTED:bitsetwhenthediskismounted.
Bit1: DISK_FULL:bitsetwhenthediskisfull.Adiskisfullwhenit
isfilledto95%ofitstotalcapacity.
Bit2: DISK_ACTIVITY:bitsetforonesecondeachtimedataiswrit-
|     |     |     | tentothedisk. | Iftheloggingrateislargerthan1Hz, | set |
| --- | --- | --- | ------------- | -------------------------------- | --- |
continuously.
Bit3: LOGGING_ENABLED:bitsetwhenatleastonefileisopenon
thedisk,regardlessoftheloggingrate.
Bit4: MOUNTING:bitsetwhendiskisbeingmounted.
Rev1
Bit5: FORMATTING:bitsetwhendiskisbeingformatted.
Bits6-7:Reserved
65535(8)
DiskUsageMSB u2 16MSBofthetotaldiskusage. Thediskusageinbytesisgivenby
DiskUsageMSB*4294967296+DiskUsageLSB.
DiskUsageLSB u4 4294967295(8) 32LSBofthetotaldiskusage. Thediskusageinbytesisgivenby
DiskUsageMSB*4294967296+DiskUsageLSB.
| DiskSize | u4 1Mbyte0 |     | Totalsizeofthedisk,inmegabytes. |     |     |
| -------- | ---------- | --- | ------------------------------- | --- | --- |
CreateDeleteCountu1 Counterincrementedbyoneeachtimeafileorafolderiscreatedor
|     |     |     | deletedonthisdisk. | Thiscounterstartsatzeroatreceiverstart-up |     |
| --- | --- | --- | ------------------ | ----------------------------------------- | --- |
andrestartsatzeroafterhavingreached255.
| Error | u1  | 255 | Diskerror: |     |     |
| ----- | --- | --- | ---------- | --- | --- |
0: Noerror
1: Diskpartitionistoolarge
2: Diskdoesnothaveanypartition
Rev1
3: Filesystemcheckandrecoveryfailed
4: DiskinuseoverUSB
254: Diskmountfailedduetounknownerror
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |
| ------- | ------ | --- | --------------------- | --- | --- |
(8) ThediskusageisinvalidifbothDiskUsageMSBis65535andDiskUsageLSBis4294967295.
400

4SBFReference
RFStatusNumber: 4092
|     | "OnChange" | interval:1s |     |     |     |
| --- | ---------- | ----------- | --- | --- | --- |
The RFStatus block reports on the quality of the radio-frequency (RF) signal received by
theantenna(s). TheRFBandsub-blocksprovidealistofthefrequencybandswhereinterfer-
enceshavebeendetectedand/ormitigated,andtheFlagsfieldcontainswarningsthatthe
receiver’soutputmaybeaffectedbynon-authenticRFsignals.
| Parameter | Type Units | Do-Not-Use           | Description |     |     |
| --------- | ---------- | -------------------- | ----------- | --- | --- |
| Sync1     | c1         |                      |             |     |     |
| Sync2     | c1         |                      |             |     |     |
| CRC       | u2         | BlockHeader,see4.1.1 |             |     |     |
| ID        | u2         |                      |             |     |     |
| Length    | u2 1byte   |                      |             |     |     |
u4 0.001s4294967295
TOW
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |
| --- | -------- | ----- | --- | --- | --- |
N u1 NumberofRFbandsforwhichdataisprovidedinthisSBFblock, i.e.
numberofRFBandsub-blocks.
| SBLength | u1 1byte | Lengthofonesub-block |     |     |     |
| -------- | -------- | -------------------- | --- | --- | --- |
| Flags    | u1       | Bitfield:            |     |     |     |
Bit0: SetwhenthereceiverdeterminedthattheGNSSsignalsatitsRF
connectormaynotbeauthenticandthatitsoutput(positionor
rawmeasurements)maythereforebemisleading.Thereceiver
maybeconnectedtoaGNSSsimulator,orbesubjecttoaspoof-
ingattack.
Thisbitisbasedonasetofbuilt-inteststochecktheauthen-
ticityoftheGNSSsignals.Inadditiontothosetests,Navigation
MessageAuthentication(NMA)isperformedaswell.IfNMAver-
ificationfails,bit1issetinstead.
Notethatbit0maybesetevenifnointerferenceisdetected(i.e.
withnoassociatedRFBandsub-blocks).
|     |     | Bit1: Set when | a non-authentic | navigation message | is detected by |
| --- | --- | -------------- | --------------- | ------------------ | -------------- |
NMAchecks(e.g.GalileoOSNMAorFugroAtomiChronNMA).
Bits2-7:Reserved
Reserved u1[3] Reservedforfutureuse,tobeignoredbydecodingsoftware.
RFBand ... ... AsuccessionofNRFBandsub-blocks,seedefinitionbelow
u1[..] Paddingbytes,see4.1.5
Padding
sub-blockdefinition:
RFBand
| Parameter | Type Units |     | Description |     |     |
| --------- | ---------- | --- | ----------- | --- | --- |
Frequency u4 1Hz CenterfrequencyoftheRFbandaddressedbythissub-block.
|     | u2 1kHz | BandwidthoftheRFband. |     |     |     |
| --- | ------- | --------------------- | --- | --- | --- |
Bandwidth
| Info | u1  | InfoonthisRFband: |     |     |     |
| ---- | --- | ----------------- | --- | --- | --- |
Bits0-3:Mode:
1: ThisRFbandissuppressedbyanotchfiltersetmanuallywiththecom-
mandsetNotchFiltering.
2: Thereceiverdetectedinterferenceinthisband,andsuccessfullycan-
celedit.
8: Thereceiverdetectedinterferenceinthisband.Nomitigationapplied.
Bits4-5:Reserved
Bits6-7:AntennaID:0formain,1forAux1and2forAux2
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |     |     |
| ------- | ------ | --------------------- | --- | --- | --- |
401

4SBFReference
P2PPStatusNumber: 4238
|     | "OnChange" | interval:1s |     |
| --- | ---------- | ----------- | --- |
This block reports the status of the active P2PP (Point-to-Point Protocol) sessions. See the
setPointToPointcommandfordetails.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
| Sync2     | c1         |            |             |
u2 BlockHeader,see4.1.1
CRC
| ID     | u2       |     |     |
| ------ | -------- | --- | --- |
| Length | u2 1byte |     |     |
u4 0.001s4294967295
TOW
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
N u1 NumberofactiveP2PPsessionsforwhichstatusisprovidedinthisblock,
i.e.numberofP2PPSessionsub-blocks.
| SBLength | u1 1byte | LengthofoneP2PPSessionsub-block |     |
| -------- | -------- | ------------------------------- | --- |
... ... AsuccessionofNP2PPSessionsub-blocks,seedefinitionbelow
P2PPSession
| Padding     | u1[..]               | Paddingbytes,see4.1.5 |             |
| ----------- | -------------------- | --------------------- | ----------- |
| P2PPSession | sub-blockdefinition: |                       |             |
| Parameter   | Type Units           |                       | Description |
SessionID u1 IndexoftheP2PPsession(1forP2PP1,2forP2PP2,etc)forwhichstatusisprovidedin
thissub-block.
Port u1 IndexfortheCOMporttheP2PPsessionisconfiguredon(1forCOM1,2forCOM2,
etc).
|     | u1  | Bitfield: |     |
| --- | --- | --------- | --- |
Status
Bit0: Mode:BitsetiftheP2PPsessionisinServermode,andunsetifitisinClient
mode(futurefunctionality).
Bits1-7:P2PPstatus:
0: Initializing
1: WaitingforConnection
2: Connected
3: Disconnecting
4: Error,seeErrorCodefieldbelow
| ErrorCode | u1  | P2PPerror: |     |
| --------- | --- | ---------- | --- |
1: Noerror
2: Configuration
3: PortAcquisition
4: PortLock
5: StartDaemon
6: ServerAuthentication
7: ClientAuthentication
8: TimeoutonActivity
9: TimeoutonNegotiation
10: LinkNegotiation
255: Unspecified
|     | u1[..] | Paddingbytes,see4.1.5 |     |
| --- | ------ | --------------------- | --- |
Padding
402

4SBFReference
| GALAuthStatusNumber: |            |     |             | 4245 |     |     |     |
| -------------------- | ---------- | --- | ----------- | ---- | --- | --- | --- |
|                      | "OnChange" |     | interval:1s |      |     |     |     |
The GALAuthStatus block contains the current status of the Galileo OSNMA authentica-
tion.
| Parameter | Type Units | Do-Not-Use |                      |     | Description |     |     |
| --------- | ---------- | ---------- | -------------------- | --- | ----------- | --- | --- |
| Sync1     | c1         |            |                      |     |             |     |     |
| Sync2     | c1         |            |                      |     |             |     |     |
|           | u2         |            | BlockHeader,see4.1.1 |     |             |     |     |
CRC
| ID     | u2       |     |     |     |     |     |     |
| ------ | -------- | --- | --- | --- | --- | --- | --- |
| Length | u2 1byte |     |     |     |     |     |     |
u4 0.001s4294967295
TOW
Receivertimestamp,see4.1.3
| WNc         | u2 1week | 65535 |           |     |     |     |     |
| ----------- | -------- | ----- | --------- | --- | --- | --- | --- |
| OSNMAStatus | u2       |       | Bitfield: |     |     |     |     |
Bits0-2: status:
0: Disabled
1: Initializing
2: Waitingfortrustedtimeinformation
3: Initfailed-inconsistenttime
4: Initfailed-KROOTsignatureinvalid
5: Initfailed-invalidparamreceived
6: Authenticating
|     |     | 255 | Bits3-10: | OSNMAinitializationprogress,expressedinpercent[0-100]. |     |     |     |
| --- | --- | --- | --------- | ------------------------------------------------------ | --- | --- | --- |
ThisvaluewillonlybeencodedwhentheOSNMAStatusis
|     |     |     |     | initializing. Avalueof255indicatesanalertconditionofthe |     |     |     |
| --- | --- | --- | --- | ------------------------------------------------------- | --- | --- | --- |
OSNMAoperationresultinginOSNMAnotbeingavailable.
|     |     | 7   | Bits11-13:Trustedtimesource: |     |     |     |     |
| --- | --- | --- | ---------------------------- | --- | --- | --- | --- |
0: NTP
1: L-Band
7: Unknown
Bit14: IndicatesiftheMerkletreerenewalisinprogress:
0: No
1: Yes
Bit15: Reserved
TrustedTimeDelta f4 1s −2·1010 Time difference between external trusted and receiver time, positive
whenreceivertimelagstrustedtime.
GalActiveMask u8 Bit field indicating the Galileo satellites for which OSNMA results are
|     |     |     | available. | Ifbiti isset, | OSNMAauthenticationisavailableforGalileo |     |     |
| --- | --- | --- | ---------- | ------------- | ---------------------------------------- | --- | --- |
satellitei+1.
GalAuthenticMask u8 Bit field indicating the Galileo satellites successfully authenticated by
|     |     |     | OSNMA.          | If bit i is set, the | navigation message                    | from Galileo   | satellite |
| --- | --- | --- | --------------- | -------------------- | ------------------------------------- | -------------- | --------- |
|     |     |     | i+1isauthentic. | Ifbiti               | isnotsetandthecorrespondingbitissetin |                |           |
|     |     |     | GalActiveMask,  | the navigation       | message from                          | that satellite | is non-   |
authentic.
GpsActiveMask u8 BitfieldindicatingtheGPSsatellitesforwhichOSNMAresultsareavail-
|     |     |     | able. Ifbiti | isset,OSNMAauthenticationisavailableforGPSsatellite |     |     |     |
| --- | --- | --- | ------------ | --------------------------------------------------- | --- | --- | --- |
i+1.
u8 BitfieldindicatingtheGPSsatellitessuccessfullyauthenticatedbyOS-
GpsAuthenticMask
|     |     |     | NMA. If | bit is set, the | navigation message | from GPS satellite | i+1 |
| --- | --- | --- | ------- | --------------- | ------------------ | ------------------ | --- |
i
|     |     |     | is authentic. | If bit is | not set and the corresponding | bit | is set in |
| --- | --- | --- | ------------- | --------- | ----------------------------- | --- | --------- |
i
|     |     |     | GpsActiveMask, | the navigation | message from | that satellite | is non- |
| --- | --- | --- | -------------- | -------------- | ------------ | -------------- | ------- |
authentic.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |     |     |     |
| ------- | ------ | --- | --------------------- | --- | --- | --- | --- |
403

4SBFReference
| 4.2.16               | Miscellaneous |     | Blocks                                       |             |               |      |
| -------------------- | ------------- | --- | -------------------------------------------- | ----------- | ------------- | ---- |
| ReceiverSetupNumber: |               |     | 5902                                         |             |               |      |
|                      | "OnChange"    |     | interval:Blockgeneratedeachtimeauser-command |             |               |      |
|                      |               |     | is entered                                   | to change   | one or more   | val- |
|                      |               |     | ues in the                                   | block (e.g. | when entering | the  |
setMarkerParameterscommand)
TheReceiverSetupblockcontainsparametersrelatedtothereceiveranditsinstallation.
WhengeneratingRINEXfiles,thisblockdefinestheRINEXfilenameandthecontentsofthe
header.
For all fields containing a string, if the length of the string is lower than the size of the
correspondingfield,theunusedbytesaresettozero.
| Parameter | Type Units          | Do-Not-Use |                      | Description |     |     |
| --------- | ------------------- | ---------- | -------------------- | ----------- | --- | --- |
| Sync1     | c1                  |            |                      |             |     |     |
| Sync2     | c1                  |            |                      |             |     |     |
| CRC       | u2                  |            | BlockHeader,see4.1.1 |             |     |     |
| ID        | u2                  |            |                      |             |     |     |
| Length    | u2 1byte            |            |                      |             |     |     |
| TOW       | u4 0.001s4294967295 |            |                      |             |     |     |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |     |     |     |
| --- | -------- | ----- | --- | --- | --- | --- |
Reserved u1[2] 2bytesreservedforfutureuse,tobeignoredbydecodingsoftware
| MarkerName | c1[60] |     | Markername(setwithsetMarkerParameters).   |     |     |     |
| ---------- | ------ | --- | ----------------------------------------- | --- | --- | --- |
|            | c1[20] |     | Markernumber(setwithsetMarkerParameters). |     |     |     |
MarkerNumber
| Observer       | c1[20] |     | Observername(setwithsetObserverParameters).   |     |     |     |
| -------------- | ------ | --- | --------------------------------------------- | --- | --- | --- |
| Agency         | c1[40] |     | Observeragency(setwithsetObserverParameters). |     |     |     |
| RxSerialNumber | c1[20] |     | Receiverserialnumber.                         |     |     |     |
| RxName         | c1[20] |     | ReceiverGNSSenginename.                       |     |     |     |
| RxVersion      | c1[20] |     | Receiverfirmwareversion.                      |     |     |     |
AntSerialNbr c1[20] Serialnumberofthemainantenna(setwithsetAntennaOffset).
AntType c1[20] Typeofthemainantenna(setwithsetAntennaOffset).
deltaH f4 1m δHoffsetofthemainantenna(setwithsetAntennaOffset).
deltaE f4 1m δEoffsetofthemainantenna(setwithsetAntennaOffset).
deltaN f4 1m δNoffsetofthemainantenna(setwithsetAntennaOffset).
Rev1 MarkerType c1[20] Markertype(setwiththesetMarkerParameterscommand).
Rev2 GNSSFWVersion c1[40] Versionthefirmwareinstalledonthereceiver.
| Rev3 ProductName | c1[40] |     | Productname. |     |     |     |
| ---------------- | ------ | --- | ------------ | --- | --- | --- |
Latitude f8 1rad −2·1010 Latitudeofthereferenceposition,from−π/2to+π/2,positiveNorthof
Equator.UsethesetPVTModecommandtosetthereferenceposition.
Longitude f8 1rad −2·1010 Longitude of the reference position, from −π to +π, positive East of
Greenwich. UsethesetPVTModecommandtosetthereferencepo-
sition.
f4 1m −2·1010 Ellipsoidalheightofthereferenceposition(withrespecttoWGS84el-
Height
lipsoid).UsethesetPVTModecommandtosetthereferenceposition.
Rev4
StationCode c1[10] Stationcode(setwithsetMarkerParameters). Thisfieldcanforex-
amplecontainsthefour-letterIGSstationcodeassignedtothereceiver.
MonumentIdx u1 Monumentindex(setwithsetMarkerParameters).Thisindexisused
toidentifythemonumentwhentherearemultiplemonumentsatthe
samestation.
404

4SBFReference
ReceiverIdx u1 Receiverindex(setwithsetMarkerParameters). Thisindexisused
toidentifythereceiverwhentherearemultiplereceiversatthesame
| Rev4 |     | monument. |
| ---- | --- | --------- |
CountryCode c1[3] ISO 3-character country code (set with the setMarkerParameters
command).
| Reserved1 | c1[21] | Reserved.             |
| --------- | ------ | --------------------- |
| Padding   | u1[..] | Paddingbytes,see4.1.5 |
405

4SBFReference
| RxMessageNumber: |     | 4103 |     |
| ---------------- | --- | ---- | --- |
"OnChange" interval:block generated each time a message needs to be
sent
ThereceivergeneratesASCIImessagestohelpusersfollowtheprogressofprocessessuch
asfileloggingorFTPpush(activitylog). ThesemessagesareoutputintheRxMessageblock,
and they can also be retrieved from the command line using the lif,RxMessages com-
mand.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
| Sync2     | c1         |            |             |
BlockHeader,see4.1.1
| CRC    | u2                  |     |     |
| ------ | ------------------- | --- | --- |
| ID     | u2                  |     |     |
| Length | u2 1byte            |     |     |
| TOW    | u4 0.001s4294967295 |     |     |
Receivertimestamp,see4.1.3
| WNc | u2 1week |     |     |
| --- | -------- | --- | --- |
65535
| Type | u1  | 255 Typeofmessagecontainedinthisblock: |     |
| ---- | --- | -------------------------------------- | --- |
1: Asynchronouscommandreply
2: Messageaboutinternallogging
3: MessageaboutFTPpush
4: MessageaboutReceiverStatus
5: MessagefromslaveGNSSreceiver
6: MessageaboutCloudIt
| Severity | u1  | Messageseverity: |     |
| -------- | --- | ---------------- | --- |
255
1: Info
2: Warning
3: Error
MessageID u4 0 Auniquevalueassociatedtoeachmessage.Thisisacounterstart-
ingat1forthefirstmessageafterbootandincrementingateach
message.
StringLn u2 LengthofMessageincharacters,includingtheterminating\0.
| Reserved2 | u1[2]        | Reserved,contentstobeignored.  |     |
| --------- | ------------ | ------------------------------ | --- |
| Message   | c1[StringLn] | Receivermessageterminatedby\0. |     |
| Padding   | u1[..]       | Paddingbytes,see4.1.5          |     |
406

4SBFReference
CommandsNumber: 4015
|     | "OnChange" | interval:eachtimeausercommandisentered |     |
| --- | ---------- | -------------------------------------- | --- |
Everytimetheusersendsacommand,aCommandsblockisoutputonallportsforwhichthis
blockisenabled. TheCommandsSBFblockisinsertedintheSBFstreamattheverymoment
whenthecommandstartstotakeeffect.
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
| Sync1     | c1         |            |             |
c1
Sync2
| CRC | u2  | BlockHeader,see4.1.1 |     |
| --- | --- | -------------------- | --- |
| ID  | u2  |                      |     |
u2 1byte
Length
| TOW | u4 0.001s4294967295 |     |     |
| --- | ------------------- | --- | --- |
Receivertimestamp,see4.1.3
| WNc | u2 1week | 65535 |     |
| --- | -------- | ----- | --- |
Reserved u1[2] Reservedforfutureuse,tobeignoredbydecodingsoftware.
u1[N] Commanddata,thisisthecommandintheSNMP’format(reservedfor
CmdData
maintenanceandsupportonly).
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
407

4SBFReference
| CommentNumber: |     | 5936 |     |     |
| -------------- | --- | ---- | --- | --- |
"OnChange" interval:block generated each time a comment is entered with
setObserverComment
TheCommentblockcontainsacommentstringasenteredwiththesetObserverComment
command.
| Parameter | Type | Units Do-Not-Use |     | Description |
| --------- | ---- | ---------------- | --- | ----------- |
| Sync1     | c1   |                  |     |             |
c1
Sync2
| CRC | u2  |       | BlockHeader,see4.1.1 |     |
| --- | --- | ----- | -------------------- | --- |
| ID  | u2  |       |                      |     |
|     | u2  | 1byte |                      |     |
Length
| TOW | u4  | 0.001s4294967295 |     |     |
| --- | --- | ---------------- | --- | --- |
Receivertimestamp,see4.1.3
| WNc | u2  | 1week 65535 |     |     |
| --- | --- | ----------- | --- | --- |
CommentLn u2 LengthoftheCommentstring,incharacters. Themaximum
lengthofacommentis120characters.
c1[CommentLn] Commentstring,asenteredwiththesetObserverComment
Comment
command. Notethatthisstringisnotterminatedbythe"\0"
character.
| Padding | u1[..] |     | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --- | --------------------- | --- |
408

4SBFReference
BBSamplesNumber: 4040
"OnChange" interval:block generated each time new baseband samples
areready(typicallyat2Hz)
The BBSamples block contains a series of successive complex baseband samples. These
samplescanbeusedforsignalmonitoringandforspectralanalysisoftheGNSSbandssup-
portedbythereceiver.
| Parameter | Type Units | Do-Not-Use           | Description |
| --------- | ---------- | -------------------- | ----------- |
| Sync1     | c1         |                      |             |
| Sync2     | c1         |                      |             |
| CRC       | u2         | BlockHeader,see4.1.1 |             |
| ID        | u2         |                      |             |
| Length    | u2 1byte   |                      |             |
u4 0.001s4294967295
TOW
Externaltimestamp,see4.1.3
| WNc  | u2 1week | 65535                                              |     |
| ---- | -------- | -------------------------------------------------- | --- |
| N    | u2       | Numberofcomplexbasebandsamplescontainedinthisblock |     |
| Info | u1       | Bitfieldasfollows:                                 |     |
Bits0-2: AntennaID:antennafromwhichthesampleshavebeentaken:
0formain,1forAux1and2forAux2.
Bits3-7: Reserved
Reserved u1[3] Reservedforfutureuse,tobeignoredbydecodingsoftware.
| SampleFreq | u4 1Hz | SamplingfrequencyinHz. |     |
| ---------- | ------ | ---------------------- | --- |
LOFreq u4 1Hz Frequencyofthelocaloscillator(LO)usedtodown-converttheRFsignal
tobaseband.
Samples u2[N] Nsuccessivecomplexbasebandsamples(I+jQ),codedasfollows:
Bits0-7: 8-bitQcomponent,two’scomplement.
Bits8-15:8-bitIcomponent,two’scomplement.
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
409

4SBFReference
| ASCIIInNumber: |     | 4075 |     |
| -------------- | --- | ---- | --- |
"OnChange" interval:blockgeneratedeachtimeanASCIIstringisreceived
The ASCIIIn block contains a string that has been received on one of the receiver’s
connectionports.
More specifically, this block is output each time an end-of-line character is received on
a communication port configured to receive ASCIIIn input (with the setDataInOut
command). The string reported in this block contains all characters received since the
previousoccurrenceofanend-of-linecharacter.
The maximum length of the string is 2000 characters. If there are more than 2000
characters between the occurrence of two successive end-of-line characters, the string is
discarded
| Parameter | Type Units | Do-Not-Use | Description |
| --------- | ---------- | ---------- | ----------- |
c1
Sync1
| Sync2 | c1  |                      |     |
| ----- | --- | -------------------- | --- |
| CRC   | u2  | BlockHeader,see4.1.1 |     |
u2
ID
| Length | u2 1byte            |     |     |
| ------ | ------------------- | --- | --- |
| TOW    | u4 0.001s4294967295 |     |     |
Receivertimestamp,see4.1.3
|     | u2 1week |       |     |
| --- | -------- | ----- | --- |
| WNc |          | 65535 |     |
CD u1 Identifier of the connection from which the data has been re-
ceived:
ValueofConnectiontype Example
CD
0-31 COMx,withx=CD 1:COM1
32-47 USBx,withx=CD-32 33:USB1
48-63 OTGx,withx=CD-48 49:OTG1
64-95 IPx,withx=CD-54 64:IP10
128-159 NTRx,withx=CD-128(NTRIPconnections) 129:NTR1
192 BT01(Bluetoothconnection)
193 BT02(Bluetoothconnection)
196 UHF1(UHFModem)
200-205 IPRx,withx=CD-200(IPreceiveconnections)201:IPR1
210 DCL1(cellulardata-callconnection)
214 CAN1(CANstreaminterface)
215-255 Reserved
| Reserved1   | u1[3]  | Reserved,contentstobeignored.      |     |
| ----------- | ------ | ---------------------------------- | --- |
| StringLn    | u2     | LengthofASCIIStringincharacters.   |     |
| SensorModel | c1[20] | Notsupported,reservedforfutureuse. |     |
| SensorType  | c1[20] | Notsupported,reservedforfutureuse. |     |
| Reserved2   | u1[20] | Reserved,contentstobeignored.      |     |
c1[StringLn] ASCIIstring.Notethatthisstringisnotterminatedbythe"\0"char-
ASCIIString
acter.Thestringdoesnotincludetheend-of-linecharacter(s)(car-
rierreturnand/orlinefeed).
| Padding | u1[..] | Paddingbytes,see4.1.5 |     |
| ------- | ------ | --------------------- | --- |
410

4SBFReference
| EncapsulatedOutputNumber: |     |            |                 | 4097 |                 |          |      |
| ------------------------- | --- | ---------- | --------------- | ---- | --------------- | -------- | ---- |
|                           |     | "OnChange" | interval:output |      | each time       | an RTCM, | CMR, |
|                           |     |            |                 | NMEA | or ASCIIDisplay | message  | is   |
output
TheEncapsulatedOutputblockencapsulatesnon-SBFoutputmessagesintoSBF.Itisen-
abledwiththeEncapsulateoptionofthesetDataInOutcommand.
| Parameter | Type Units | Do-Not-Use |                      | Description |     |     |     |
| --------- | ---------- | ---------- | -------------------- | ----------- | --- | --- | --- |
| Sync1     | c1         |            |                      |             |     |     |     |
| Sync2     | c1         |            |                      |             |     |     |     |
| CRC       | u2         |            | BlockHeader,see4.1.1 |             |     |     |     |
| ID        | u2         |            |                      |             |     |     |     |
| Length    | u2 1byte   |            |                      |             |     |     |     |
u4 0.001s4294967295
TOW
Receivertimestamp,see4.1.3
| WNc  | u2 1week | 65535 |                                                |     |     |     |     |
| ---- | -------- | ----- | ---------------------------------------------- | --- | --- | --- | --- |
| Mode | u1       |       | TypeofthemessageencapsulatedinthePayloadfield: |     |     |     |     |
0: RTCMv2
1: CMRv2
2: RTCMv3
4: NMEA
5: ASCIIDisplay
Reserved u1 Reservedforfutureuse,tobeignoredbydecodingsoftware.
| N          | u2     |     | LengthofPayloadinbytes. |     |     |     |     |
| ---------- | ------ | --- | ----------------------- | --- | --- | --- | --- |
| ReservedId | u2     |     | Reservedforfutureuse    |     |     |     |     |
| Payload    | u1[N]  |     | Encapsulatedmessage.    |     |     |     |     |
| Padding    | u1[..] |     | Paddingbytes,see4.1.5   |     |     |     |     |
411

CHAPTER4. SBFREFERENCE
| 4.3 SBF | Change            | Log |     |     |     |     |
| ------- | ----------------- | --- | --- | --- | --- | --- |
| Date    | ChangeDescription |     |     |     |     |     |
Apr10,2020 Added the NTRIPServerStatus block for the NTRIP server connection
status
Feb11,2020 Added the block containing the raw BeiDou B2b navigation
BDSRawB2b
symbols
May16,2019 Addedthe P2PPStatusblocktoreportthestatusofthePoint-to-Pointses-
sions
Apr26,2019 Addedthe QZSAlmblockcontainingQZSSalmanacparameters
| Apr8,2019 | RenamedIRNSSRawto |     |     |     |     |     |
| --------- | ----------------- | --- | --- | --- | --- | --- |
NAVICRaw
Mar12,2019 Addedthe BDSAlmblockcontainingBeiDoualmanacparameters
Apr19,2018 Added the BDSRawB1C block containing the raw BeiDou B1C navigation
symbols
Apr19,2018 Added the BDSRawB2a block containing the raw BeiDou B2a navigation
symbols
Sep21,2017 Addedthe LBandRawblockcontainingrawL-Banddatabytes
Jun20,2017 Addedthe BDSIonand BDSUtcblockscontainingBeiDouionosphericand
UTCoffsetparameters
| Jun15,2017 | Added the |         | and     | blocks | to supplement | the |
| ---------- | --------- | ------- | ------- | ------ | ------------- | --- |
|            |           | Meas3PP | Meas3MP |        |               |     |
Meas3Rangesblock
Mar6,2017 Addedthe Meas3Ranges, Meas3CN0HiResand Meas3Dopplerblocks
containingGNSSmeasurements
| Mar1,2017 | RenamedCMPNavto | BDSNavandCMPRawto |     | BDSRaw |     |     |
| --------- | --------------- | ----------------- | --- | ------ | --- | --- |
Nov10,2015 Addedthe RxMessageblockcontainingthereceiveractivitylog
Feb04,2015 Addedthe QZSNavblockcontainingdecodedQZSSnavigationdata
Jan13,2015 Addedthe PosProjectedblockcontainingplanegridcoordinates
| Dec12,2014 | Addedthebasemeasurementsqualityindicator |     |     |     |     |     |
| ---------- | ---------------------------------------- | --- | --- | --- | --- | --- |
Nov6,2014 Addedthe RFStatusblockforinterferencemitigationmonitoring
| April30,2014 | AddednewvaluesfortheDatumfield |     |     |     |     |     |
| ------------ | ------------------------------ | --- | --- | --- | --- | --- |
April22,2014 Added the DiskStatus block reporting the disk usage and free space of
thedisksavailableonthereceiver
Feb21,2014 Addedthe NTRIPClientStatusblockfortheNTRIPclientconnectionsta-
tus
March14,2013Addedthe QualityIndblockcontainingvariousqualityindicators
Feb19,2013 AddedtheCMPNavblockcontainingdecodedBeiDounavigationdata
Feb8,2013 Fixedtypo: fieldt_oGof GALGstGpschangedtotypeu4andunitsofsec-
onds
Jan8,2013 Added fields HAccuracy, VAccuracy and Misc to the PVTCartesian
and PVTGeodeticblocks
| Dec19,2012 | AddedPRNs139and140tothelistofSBASsatellites |                |     |     |     |     |
| ---------- | ------------------------------------------- | -------------- | --- | --- | --- | --- |
| Oct25,2012 | Added RTCMDatumand                          | PosLocalblocks |     |     |     |     |
| Oct19,2012 | Added GEORawL5block                         |                |     |     |     |     |
Oct1,2012 AddednewsignaltypeforL-bandandSBASL5signals(value23and25)
| Sep29,2012 | Added      |     | block and | added | field | to  |
| ---------- | ---------- | --- | --------- | ----- | ----- | --- |
|            | LBandBeams |     |           |       | SVID  |     |
LBandTrackerStatusblock
Sep20,2012 AddedfieldPPPInfotothe PVTCartesianand PVTGeodeticblocks
| Feb28,2012 | Added GALSARRLMblock |     |     |     |     |     |
| ---------- | -------------------- | --- | --- | --- | --- | --- |
Feb6,2012 AddedQZSSsignalsand QZSRawL1CA, QZSRawL2Cand QZSRawL5blocks
412

APPENDIXA. ATTITUDEANGLES
Appendix A
Attitude Angles
Theattitudeofthevehicleisdefinedastheanglesbetweenthevehiclereferenceframeand
the local-level reference frame (defined by the East, North and Up directions). The vehicle
referenceframeisdefinedasfollows. ItisattachedtothevehicleandhasitsXaxispointing
along the longitudinal vehicle axis, the Y axis pointing towards the vehicle starboard (right)
sideandtheZaxispointingdown,asillustratedinFigureA-1.
X(cid:13)
v(cid:13)
Z(cid:13)
v(cid:13) Y(cid:13)
v(cid:13)
FigureA-1:Vehiclereferenceframe.
SeptentrioreceiversexpressthevehicleattitudeinEuleranglesusingtheheading-pitch-roll
rotationsequence. Morespecifically,Euleranglesaredefinedassuccessiverotationsofthe
vehicle frame (X, Y, Z axes) relative to the local-level East-North-Up reference frame. The
rotation sequence is shown in Figure A-2. The heading (ψ) of the vehicle is defined as the
right-handed rotation of the vehicle about the Z axis (0o ≤ ψ ≤ 360o). The pitch (θ) of the
vehicle is defined as the right-handed rotation about the vehicle Y axis (−90o ≤ θ ≤ 90o).
The roll (ϕ) of the vehicle is defined as the right-handed rotation about the vehicle X axis
(−180o ≤ ϕ ≤ 180o).
StartingfromthesituationwhereXpointstotheNorth,YtotheEastandZdown,thefollowing
successiverotationsdefinetheattitudeofthevehicle. Notethattheorderoftherotationsis
important.
413

|                                    |     | APPENDIXA. ATTITUDEANGLES |     |
| ---------------------------------- | --- | ------------------------- | --- |
| 1. Rotatethroughangleψ aboutZaxis; |     |                           |     |
2. RotatethroughangleθaboutnewYaxis;
3. RotatethroughangleϕaboutnewXaxis;
N(cid:13)
|     | U(cid:13) | U(cid:13) |     |
| --- | --------- | --------- | --- |
X(cid:13)
v(cid:13)
|     | pitch(cid:13) X(cid:13) v(cid:13) | roll(cid:13) |     |
| --- | --------------------------------- | ------------ | --- |
heading(cid:13)
| E(cid:13) | Y(cid:13) N(cid:13) | X (cid:13) |           |
| --------- | ------------------- | ---------- | --------- |
| Z(cid:13) | v(cid:13)           | v (cid:13) | E(cid:13) |
v(cid:13) Y(cid:13)
v(cid:13) Y(cid:13) v(cid:13)
| top-view(cid:13) | side-view(cid:13) | back-view(cid:13) |     |
| ---------------- | ----------------- | ----------------- | --- |
Z(cid:13)
|     | Z(cid:13) | v(cid:13) |     |
| --- | --------- | --------- | --- |
v(cid:13)
FigureA-2:Euleranglesequence.
414

APPENDIXB. LISTOFSBFBLOCKS
| Appendix    | B      |     |
| ----------- | ------ | --- |
| List of SBF | Blocks |     |
ThefollowingtableprovidesthelistoftheSBFblocknamesandnumbersavailableonmosaic-
X5 andashortdescriptionoftheassociatedcontents. Theblocknumberiscontainedinbits
0to12oftheblockIDfield(seesection4.1.1).
The"FlexRate"columnindicateswhetheragivenblockcanbeoutputatauser-definedrate
andthe"esoc"columnwhetheritcanbeusedasanargumentoftheexeSBFOncecommand
(seealsosection4.1.8). The"Timestamp"columnindicateswhichtypeoftimeisencodedin
theblocktimestamp(seesection4.1.3fordetails).
| Blockname | BlockContentdescription | Flex esoc Time |
| --------- | ----------------------- | -------------- |
|           | No                      | Rate Stamp     |
MeasurementBlocks
| MeasEpoch   | 4027 Measurementsetofoneepoch               | • • R |
| ----------- | ------------------------------------------- | ----- |
| MeasExtra   | 4000 Additionalinfosuchasobservablevariance | • • R |
| Meas3Ranges | 4109 Code,phaseandCN0measurements           | • • R |
Meas3CN0HiRes 4110 ExtensionofMeas3RangescontainingfractionalC/N0values • • R
Meas3Doppler 4111 ExtensionofMeas3RangescontainingDopplervalues • • R
Meas3PP 4112 ExtensionofMeas3Rangescontainingproprietaryflagsfordatapost- • • R
processing.
Meas3MP 4113 ExtensionofMeas3Rangescontainingmultipathcorrectionsappliedby • • R
thereceiver.
| EndOfMeas | 5922 Measurementepochmarker | • • R |
| --------- | --------------------------- | ----- |
NavigationPageBlocks
| GPSRawCA   | 4017 GPSCAnavigationsubframe         | S   |
| ---------- | ------------------------------------ | --- |
| GPSRawL2C  | 4018 GPSL2Cnavigationframe           | S   |
| GPSRawL5   | 4019 GPSL5navigationframe            | S   |
| GLORawCA   | 4026 GLONASSCAnavigationstring       | S   |
| GALRawFNAV | 4022 GalileoF/NAVnavigationpage      | S   |
| GALRawINAV | 4023 GalileoI/NAVnavigationpage      | S   |
| GALRawCNAV | 4024 GalileoC/NAVnavigationpage      | S   |
| GEORawL1   | 4020 SBASL1navigationmessage         | S   |
| GEORawL5   | 4021 SBASL5navigationmessage         | S   |
| BDSRaw     | 4047 BeiDounavigationpage            | S   |
| BDSRawB1C  | 4218 BeiDouB1Cnavigationframe        | S   |
| BDSRawB2a  | 4219 BeiDouB2anavigationframe        | S   |
| BDSRawB2b  | 4242 BeiDouB2bnavigationframe        | S   |
| QZSRawL1CA | 4066 QZSSL1C/AorL1C/Bnavigationframe | S   |
| QZSRawL2C  | 4067 QZSSL2Cnavigationframe          | S   |
| QZSRawL5   | 4068 QZSSL5navigationframe           | S   |
| NAVICRaw   | 4093 NavIC/IRNSSsubframe             | S   |
GPSDecodedMessageBlocks
| GPSNav  | 5891 GPSephemerisandclock              | • S |
| ------- | -------------------------------------- | --- |
| GPSAlm  | 5892 AlmanacdataforaGPSsatellite       | • S |
| GPSIon  | 5893 IonospheredatafromtheGPSsubframe5 | • S |
| GPSUtc  | 5894 GPS-UTCdatafromGPSsubframe5       | • S |
| GPSCNav | 4042 CNAVEphemerisdataforonesatellite. | • S |
GLONASSDecodedMessageBlocks
415

APPENDIXB. LISTOFSBFBLOCKS
| Blockname | BlockContentdescription              | Flex esoc Time |
| --------- | ------------------------------------ | -------------- |
|           | No                                   | Rate Stamp     |
| GLONav    | 4004 GLONASSephemerisandclock        | • S            |
| GLOAlm    | 4005 AlmanacdataforaGLONASSsatellite | • S            |
| GLOTime   | 4036 GLO-UTC,GLO-GPSandGLO-UT1data   | • S            |
GalileoDecodedMessageBlocks
| GALNav    | 4002 Galileoephemeris,clock,healthandBGD | • S |
| --------- | ---------------------------------------- | --- |
| GALAlm    | 4003 AlmanacdataforaGalileosatellite     | • S |
| GALIon    | 4030 NeQuickIonospheremodelparameters    | • S |
| GALUtc    | 4031 GST-UTCdata                         | • S |
| GALGstGps | 4032 GST-GPSdata                         | • S |
| GALSARRLM | 4034 Search-and-rescuereturnlinkmessage  | S   |
BeiDouDecodedMessageBlocks
| BDSNav | 4081 BeiDouephemerisandclock               | • S |
| ------ | ------------------------------------------ | --- |
| BDSAlm | 4119 AlmanacdataforaBeiDousatellite        | • S |
| BDSIon | 4120 BeiDouIonosphericdelaymodelparameters | • S |
| BDSUtc | 4121 BDT-UTCdata                           | • S |
QZSSDecodedMessageBlocks
| QZSNav | 4095 QZSSephemerisandclock        | • S |
| ------ | --------------------------------- | --- |
| QZSAlm | 4116 AlmanacdataforaQZSSsatellite | S   |
•
SBASL1DecodedMessageBlocks
| GEOMT00         | 5925 MT00:SBASDon’tuseforsafetyapplications | S   |
| --------------- | ------------------------------------------- | --- |
| GEOPRNMask      | 5926 MT01:PRNMaskassignments                | S   |
| GEOFastCorr     | 5927 MT02-05/24:FastCorrections             | S   |
| GEOIntegrity    | 5928 MT06:Integrityinformation              | S   |
| GEOFastCorrDegr | 5929 MT07:Fastcorrectiondegradationfactors  | S   |
| GEONav          | 5896 MT09:SBASnavigationmessage             | S   |
•
| GEODegrFactors | 5930 MT10:Degradationfactors | S   |
| -------------- | ---------------------------- | --- |
5918 MT12:SBASNetworkTime/UTCoffsetparameters S
GEONetworkTime
5897 MT17:SBASsatellitealmanac S
| GEOAlm |     | •   |
| ------ | --- | --- |
5931 MT18:Ionosphericgridpointmask S
GEOIGPMask
5932 MT24/25:Longtermsatelliteerrorcorrections S
GEOLongTermCorr
5933 MT26:Ionosphericdelaycorrections S
GEOIonoDelay
5917 MT27:SBASServiceMessage S
GEOServiceLevel
GEOClockEphCovMatrix5934 MT28:Clock-EphemerisCovarianceMatrix S
GNSSPosition,VelocityandTimeBlocks
4006 GNSSposition,velocity,andtimeinCartesiancoordinates R
| PVTCartesian |     | • • |
| ------------ | --- | --- |
4007 GNSSposition,velocity,andtimeingeodeticcoordinates R
| PVTGeodetic |     | • • |
| ----------- | --- | --- |
5905 Positioncovariancematrix(X,Y,Z) R
| PosCovCartesian |     | • • |
| --------------- | --- | --- |
5906 Positioncovariancematrix(Lat,Lon,Alt) R
| PosCovGeodetic |     | • • |
| -------------- | --- | --- |
5907 Velocitycovariancematrix(X,Y,Z) R
| VelCovCartesian |     | • • |
| --------------- | --- | --- |
5908 Velocitycovariancematrix(North,East,Up) R
| VelCovGeodetic |     | • • |
| -------------- | --- | --- |
4001 Dilutionofprecision R
| DOP |     | • • |
| --- | --- | --- |
4044 Position,varianceandbaselineinCartesiancoordinates R
| PosCart |     | • • |
| ------- | --- | --- |
4052 Positioninalocaldatum R
| PosLocal |     | • • |
| -------- | --- | --- |
4094 Planegridcoordinates R
| PosProjected |     | • • |
| ------------ | --- | --- |
4043 XYZrelativepositionandvelocitywithrespecttobase(s) R
| BaseVectorCart |     | • • |
| -------------- | --- | --- |
4028 ENUrelativepositionandvelocitywithrespecttobase(s) R
| BaseVectorGeod |     | • • |
| -------------- | --- | --- |
PVTSupport 4076 Internalparametersformaintenanceandsupport • • R
PVTSupportA 4079 Internalparametersformaintenanceandsupport • • R
| EndOfPVT | 5921 PVTepochmarker | • • R |
| -------- | ------------------- | ----- |
GNSSAttitudeBlocks
| AttEuler    | 5938 GNSSattitudeexpressedasEulerangles | • • R |
| ----------- | --------------------------------------- | ----- |
| AttCovEuler | 5939 Covariancematrixofattitude         | • • R |
| EndOfAtt    | 5943 GNSSattitudeepochmarker            | • • R |
ReceiverTimeBlocks
| ReceiverTime | 5914 CurrentreceiverandUTCtime                 | • • R |
| ------------ | ---------------------------------------------- | ----- |
| xPPSOffset   | 5911 OffsetofthexPPSpulsewithrespecttoGNSStime | R     |
ExternalEventBlocks
| ExtEvent | 5924 Timeattheinstantofanexternalevent | E   |
| -------- | -------------------------------------- | --- |
ExtEventPVTCartesian4037 Cartesianpositionattheinstantofanevent E
ExtEventPVTGeodetic 4038 Geodeticpositionattheinstantofanevent E
ExtEventBaseVectGeod4217 ENUrelativepositionwithrespecttobase(s)attheinstantofanevent E
ExtEventAttEuler 4237 GNSSattitudeexpressedasEuleranglesattheinstantofanevent E
DifferentialCorrectionBlocks
| DiffCorrIn  | 5919 IncomingRTCMorCMRmessage                  | R   |
| ----------- | ---------------------------------------------- | --- |
| BaseStation | 5949 Basestationcoordinates                    | R   |
| RTCMDatum   | 4049 DatuminformationfromtheRTKserviceprovider | R   |
L-BandDemodulatorBlocks
LBandTrackerStatus 4201 StatusoftheL-bandsignaltracking • • R
416

APPENDIXB. LISTOFSBFBLOCKS
| Blockname   | BlockContentdescription              | Flex esoc Time |
| ----------- | ------------------------------------ | -------------- |
|             | No                                   | Rate Stamp     |
| LBandBeams  | 4204 L-bandsatellite/beaminformation | • R            |
| FugroDDS    | 4211 DDS(DebugDataStream)fromFugro   | E              |
| LBandRaw    | 4212 L-Bandrawuserdata               | E              |
| FugroStatus | 4214 FugroStatusInformation          | R              |
StatusBlocks
ChannelStatus 4013 Statusofthetrackingforallreceiverchannels • • R
ReceiverStatus 4014 Overallstatusinformationofthereceiver • • R
SatVisibility 4012 Azimuth/elevationofvisiblesatellites • • R
| InputLink         | 4090 Statisticsoninputstreams    | • • R |
| ----------------- | -------------------------------- | ----- |
| OutputLink        | 4091 Statisticsonoutputstreams   | • • R |
| NTRIPClientStatus | 4053 NTRIPclientconnectionstatus | • • R |
| NTRIPServerStatus | 4122 NTRIPserverconnectionstatus | • • R |
IPStatus 4058 IPaddress,gatewayandMACaddressofEthernetinterface • R
| DynDNSStatus | 4105 DynDNSstatus          | • • R |
| ------------ | -------------------------- | ----- |
| QualityInd   | 4082 Qualityindicators     | • • R |
| DiskStatus   | 4059 Internalloggingstatus | • • R |
RFStatus 4092 Radio-frequencyinterferencemitigationstatus • • R
| P2PPStatus | 4238 P2PPclient/serverstatus | R   |
| ---------- | ---------------------------- | --- |
• •
| GALAuthStatus | 4245 GalileoOSNMAauthenticationstatus | R   |
| ------------- | ------------------------------------- | --- |
• •
MiscellaneousBlocks
ReceiverSetup 5902 Generalinformationaboutthereceiverinstallation R
•
| RxMessage | 4103 Receivermessage | R   |
| --------- | -------------------- | --- |
•
| Commands | 4015 Commandsenteredbytheuser | R   |
| -------- | ----------------------------- | --- |
•
| Comment | 5936 Commententeredbytheuser | R   |
| ------- | ---------------------------- | --- |
•
| BBSamples | 4040 Basebandsamples              | E   |
| --------- | --------------------------------- | --- |
| ASCIIIn   | 4075 ASCIIinputfromexternalsensor | R   |
4097 SBFencapsulationofnon-SBFmessages R
EncapsulatedOutput
417

APPENDIXC. LISTOFNMEASENTENCES
| Appendix | C    |           |     |
| -------- | ---- | --------- | --- |
| List of  | NMEA | Sentences |     |
ThefollowingtableprovidesalistoftheNMEAmessagessupportedbyyourreceiver.Thefirst
columnisthemessageidentifiertobeusedinthesetNMEAOutputandtheexeNMEAOnce
commands.
ForafulldescriptionoftheNMEAmessages,pleaserefertotheNMEA0183standard.
| Message NMEAFor-ShortDescription |                |            | Comment     |
| -------------------------------- | -------------- | ---------- | ----------- |
| Identifier matter                |                |            |             |
| ALM ALM                          | GPSAlmanacData |            |             |
| AVR AVR                          | Trimble        | Navigation | proprietary |
$PTNL,AVRsentence
| DTM DTM | DatumReference              |            |                                           |
| ------- | --------------------------- | ---------- | ----------------------------------------- |
| GBS GBS | GNSSSatelliteFaultDetection |            |                                           |
| GFA GFA | GNSSFixAccuracyandIntegrity |            |                                           |
| GGA GGA | GPSFixData                  |            | GPSQualityIndicatorfieldissetto5inPPPmode |
| GGK GGK | Trimble                     | Navigation | proprietary                               |
$PTNL,GGKsentence
| GGQ GGQ | LeicaReal-TimePositionwithCQ |            |                 |
| ------- | ---------------------------- | ---------- | --------------- |
| GLL GLL | Geographic                   | Position - | Latitude/Longi- |
tude
| GMP GMP | GNSSMapProjectionFixData       |     |     |
| ------- | ------------------------------ | --- | --- |
| GNS GNS | GNSSFixData                    |     |     |
| GRS GRS | GNSSRangeResiduals             |     |     |
| GSA GSA | GNSSDOPandActiveSatellites     |     |     |
| GST GST | GNSSPseudorangeErrorStatistics |     |     |
| GSV GSV | GNSSSatellitesinView           |     |     |
| HDT HDT | Heading,True                   |     |     |
HRP HRP Heading,Roll,Pitch Septentrioproprietary,seesectionC.1.1
| LLK LLK | LeicaLocalPositionandGDOP    |     |     |
| ------- | ---------------------------- | --- | --- |
| LLQ LLQ | LeicaLocalPositionandQuality |     |     |
RBD RBD Rover-BaseDirection Septentrioproprietary,seesectionC.1.2
RBP RBP Rover-BasePosition Septentrioproprietary,seesectionC.1.3
RBV RBV Rover-BaseVelocity Septentrioproprietary,seesectionC.1.4
| RMC RMC | RecommendedMinimumSpecificGNSS |     |     |
| ------- | ------------------------------ | --- | --- |
Data
| ROT ROT | RateofTurn |     |     |
| ------- | ---------- | --- | --- |
SNC SNC NTRIPClientStatus Septentrioproprietary,seesectionC.1.5
TFM TFM Used Coordinate Transformation Mes-Septentrioproprietary,seesectionC.1.6
sages
| THS THS | TrueHeadingandStatus |     |     |
| ------- | -------------------- | --- | --- |
418

|            |                          |     |     |         | APPENDIXC. | LISTOFNMEASENTENCES |     |
| ---------- | ------------------------ | --- | --- | ------- | ---------- | ------------------- | --- |
| Message    | NMEAFor-ShortDescription |     |     | Comment |            |                     |     |
| Identifier | matter                   |     |     |         |            |                     |     |
TXTbase TXT TextTransmission Text from a base station in RTCM message type
|     |     |     |     | 1029.                             | The text identifier | is set to | 1, and the |
| --- | --- | --- | --- | --------------------------------- | ------------------- | --------- | ---------- |
|     |     |     |     | textmessageisintheform“nnnn:<base |                     |           | txt>”,     |
wherennnnisthebasestationID.
| VTG | VTG CourseOverGroundandGroundSpeed |     |     |     |     |     |     |
| --- | ---------------------------------- | --- | --- | --- | --- | --- | --- |
| ZDA | ZDA TimeandDate                    |     |     |     |     |     |     |
in sentences containing satellite-per-satellite data, data for BeiDou satellites are en-
Note:
coded using System ID 4 (BD) and satellite ID 1-36. Data for NavIC/IRNSS, QZSS and SBAS
satelliteswithaPRN>151arenotencodedinNMEA.
| Appendix   |                                              | C.1 Proprietary |       | NMEA  | Sentences |     |     |
| ---------- | -------------------------------------------- | --------------- | ----- | ----- | --------- | --- | --- |
| C.1.1      | HRP                                          | : Heading,      | Roll, | Pitch |           |     |     |
| Field      | Description                                  |                 |       |       |           |     |     |
| $PSSN,HRP, | Startofsentence                              |                 |       |       |           |     |     |
| hhmmss.ss, | UTCofHRP(HoursMinutesSeconds.DecimalSeconds) |                 |       |       |           |     |     |
| xxxxxx,    | Date:ddmmyy                                  |                 |       |       |           |     |     |
| x.x,       | Heading,degreesTrue                          |                 |       |       |           |     |     |
| x.x,       | Roll,degrees                                 |                 |       |       |           |     |     |
| x.x,       | Pitch,degrees                                |                 |       |       |           |     |     |
| x.x,       | Headingstandarddeviation,degrees             |                 |       |       |           |     |     |
| x.x,       | Rollstandarddeviation,degrees                |                 |       |       |           |     |     |
| x.x,       | Pitchstandarddeviation,degrees               |                 |       |       |           |     |     |
| xx,        | Numberofsatellitesusedforattitudecomputation |                 |       |       |           |     |     |
Modeindicator:
0:Noattitudeavailable
1:Heading,Pitchwithfloatambiguities
2:Heading,Pitchwithfixedambiguities
3:Heading,Pitch,Rollwithfloatambiguities
x,
4:Heading,Pitch,Rollwithfixedambiguities
5:Heading,Pitchfromvelocity(dead-reckoning)
6:Heading,Pitch,Rollfromnon-RTKINS
7:Heading,Pitch,RollfromRTKINS
8:Heading,Pitch,RollfromINScoasting
x.x,a Magnetic variation, degrees (E=East, W=West, see also the setMagneticVariance com-
mand)
| *hh      | Checksumdelimiterandchecksumfield |     |     |     |     |     |     |
| -------- | --------------------------------- | --- | --- | --- | --- | --- | --- |
| <CR><LF> | Endofsentence                     |     |     |     |     |     |     |
419

APPENDIXC. LISTOFNMEASENTENCES
| C.1.2      | RBD                                          | : Rover-Base | Direction |
| ---------- | -------------------------------------------- | ------------ | --------- |
| Field      | Description                                  |              |           |
| $PSSN,RBD, | Startofsentence                              |              |           |
| hhmmss.ss, | UTCofRBD(HoursMinutesSeconds.DecimalSeconds) |              |           |
| xxxxxx,    | Date:ddmmyy                                  |              |           |
x.x, Azimuthofthebaseasseenfromrover(0to360increasingtowardseast),degreesTrue
| x.x, | Elevationofthebaseasseenfromrover(-90to90),degrees |     |     |
| ---- | -------------------------------------------------- | --- | --- |
| xx,  | Numberofsatellitesusedforbaselinecomputation       |     |     |
Qualityindicator:
0:Invalid
| x,  | 2:DPGS |     |     |
| --- | ------ | --- | --- |
4:RTK
5:FloatRTK
Basemotionindicator:
| x,  | 0:Staticbase |     |     |
| --- | ------------ | --- | --- |
1:Movingbase
| x.x,       | CorrectionAge,seconds                        |              |          |
| ---------- | -------------------------------------------- | ------------ | -------- |
| c–c,       | Roverserialnumber                            |              |          |
| xxxx       | BasestationID                                |              |          |
| *hh        | Checksumdelimiterandchecksumfield            |              |          |
| <CR><LF>   | Endofsentence                                |              |          |
| C.1.3      | RBP                                          | : Rover-Base | Position |
| Field      | Description                                  |              |          |
| $PSSN,RBP, | Startofsentence                              |              |          |
| hhmmss.ss, | UTCofRBP(HoursMinutesSeconds.DecimalSeconds) |              |          |
| xxxxxx,    | Date:ddmmyy                                  |              |          |
x.x, North(True)baselinecomponent(positivewhenbaseisnorthofrover),meters
x.x, Eastbaselinecomponent(positivewhenbaseiseastofrover),meters
x.x, Upbaselinecomponent(positivewhenbaseishigherthanrover),meters
| xx, | Numberofsatellitesusedforbaselinecomputation |     |     |
| --- | -------------------------------------------- | --- | --- |
Qualityindicator:
0:Invalid
| x,  | 2:DPGS |     |     |
| --- | ------ | --- | --- |
4:RTK
5:FloatRTK
Basemotionindicator:
| x,  | 0:Staticbase |     |     |
| --- | ------------ | --- | --- |
1:Movingbase
| x.x,     | CorrectionAge,seconds             |     |     |
| -------- | --------------------------------- | --- | --- |
| c–c,     | Roverserialnumber                 |     |     |
| xxxx     | BasestationID                     |     |     |
| *hh      | Checksumdelimiterandchecksumfield |     |     |
| <CR><LF> | Endofsentence                     |     |     |
420

APPENDIXC. LISTOFNMEASENTENCES
| C.1.4      | RBV                                          | : Rover-Base |     | Velocity |     |
| ---------- | -------------------------------------------- | ------------ | --- | -------- | --- |
| Field      | Description                                  |              |     |          |     |
| $PSSN,RBV, | Startofsentence                              |              |     |          |     |
| hhmmss.ss, | UTCofRBV(HoursMinutesSeconds.DecimalSeconds) |              |     |          |     |
| xxxxxx,    | Date:ddmmyy                                  |              |     |          |     |
x.x, Rateofchangeofbaselinevector(rovertobase),northcomponent,m/s
x.x, Rateofchangeofbaselinevector(rovertobase),eastcomponent,m/s
x.x, Rateofchangeofbaselinevector(rovertobase),upcomponent,m/s
| xx, | Numberofsatellitesusedforbaselinecomputation |     |     |     |     |
| --- | -------------------------------------------- | --- | --- | --- | --- |
Qualityindicator:
0:Invalid
| x,  | 2:DPGS |     |     |     |     |
| --- | ------ | --- | --- | --- | --- |
4:RTK
5:FloatRTK
Basemotionindicator:
| x,  | 0:Staticbase |     |     |     |     |
| --- | ------------ | --- | --- | --- | --- |
1:Movingbase
| x.x,     | CorrectionAge,seconds             |         |        |        |     |
| -------- | --------------------------------- | ------- | ------ | ------ | --- |
| c–c,     | Roverserialnumber                 |         |        |        |     |
| xxxx     | BasestationID                     |         |        |        |     |
| *hh      | Checksumdelimiterandchecksumfield |         |        |        |     |
| <CR><LF> | Endofsentence                     |         |        |        |     |
| C.1.5    | SNC                               | : NTRIP | Client | Status |     |
ThisproprietarysentenceistheNMEAequivalentoftheNTRIPClientStatusSBFblock.
| Field      | Description     |     |     |     |     |
| ---------- | --------------- | --- | --- | --- | --- |
| $PSSN,SNC, | Startofsentence |     |     |     |     |
[
| x,         | messagerevision                                    |     |     |     |     |
| ---------- | -------------------------------------------------- | --- | --- | --- | --- |
| xxxxxxxxx, | timeofweek,milliseconds                            |     |     |     |     |
| xxxx,      | weeknumber                                         |     |     |     |     |
| <SNCSub>   | asuccessionofSNCSubsub-messages,seedefinitionbelow |     |     |     |     |
]
| *hh      | Checksumdelimiterandchecksumfield |     |     |     |     |
| -------- | --------------------------------- | --- | --- | --- | --- |
| <CR><LF> | Endofsentence                     |     |     |     |     |
SNCSubdefinition:
| Field | Description |     |     |     |     |
| ----- | ----------- | --- | --- | --- | --- |
[
| x,  | CDIndexfieldoftheNTRIPClientStatusSBFblock   |     |     |     |     |
| --- | -------------------------------------------- | --- | --- | --- | --- |
| x,  | StatusfieldoftheNTRIPClientStatusSBFblock    |     |     |     |     |
| x,  | ErrorCodefieldoftheNTRIPClientStatusSBFblock |     |     |     |     |
| x   | InfofieldoftheNTRIPClientStatusSBFblock      |     |     |     |     |
]
Example:
$PSSN,SNC,[0,379359000,1840,[1,2,0,0]]*68
| C.1.6 | TFM | : Used | RTCM | Coordinate | Transforma- |
| ----- | --- | ------ | ---- | ---------- | ----------- |
tion Messages
This proprietary sentence indicates which RTCM coordinate transformation messages have
beenreceivedandusedinthepositioncomputation.
421

APPENDIXC. LISTOFNMEASENTENCES
Field Description
$PSSN,TFM, Startofsentence
hhmmss.ss, UTCtime(HoursMinutesSeconds.DecimalSeconds)
x, Heightindicator,acopyoftheHeightIndicatorfieldinRTCMmessage1021or1022. Nullif
unknown.
Message1021/1022usage(theyareexclusive).Possiblefieldvalues:
1021:Messagetype1021used;
xxxx,
1022:Messagetype1022used;
null:neither1021nor1022used.
Message1023/1024usage(theyareexclusive).Possiblefieldvalues:
1023:Messagetype1023used;
xxxx,
1024:Messagetype1024used;
null:neither1023nor1024used.
Message1025/1026/1027usage(theyareexclusive).Possiblefieldvalues:
1025:Messagetype1025used;
xxxx 1026:Messagetype1026used;
1027:Messagetype1027used;
null:neither1025nor1026nor1027used.
*hh Checksumdelimiterandchecksumfield
<CR><LF> Endofsentence
Example:
$PSSN,TFM,104751.00,2,1021,1023,1025*5F
422

APPENDIXD. LISTOFCMRANDRTCMMESSAGES
| Appendix | D   |          |     |          |
| -------- | --- | -------- | --- | -------- |
| List of  | CMR | and RTCM |     | Messages |
This appendix provides a list of all the CMR and RTCM (v2.x and v3.x) messages supported
bythereceiver.
| Appendix | D.1 | CMR | Messages |     |
| -------- | --- | --- | -------- | --- |
MessageIden-ShortDescription
tifier
| CMR0     | Observables                 |      |      |          |
| -------- | --------------------------- | ---- | ---- | -------- |
| CMR1     | ReferenceStationCoordinates |      |      |          |
| CMR2     | ReferenceStationDescription |      |      |          |
| CMR3     | GLONASSObservables          |      |      |          |
| CMR0p    | CMR+variant                 |      |      |          |
| CMR0w    | CMR-Wvariant                |      |      |          |
| Appendix | D.2                         | RTCM | v2.x | Messages |
MessageIden-ShortDescription
tifier
| RTCM1    | DifferentialGPSCorrections            |      |      |          |
| -------- | ------------------------------------- | ---- | ---- | -------- |
| RTCM3    | GPSReferenceStationParameters         |      |      |          |
| RTCM9    | GPSPartialCorrectionSet               |      |      |          |
| RTCM15   | IonosphericDelay                      |      |      |          |
| RTCM16   | GPSSpecialMessage                     |      |      |          |
| RTCM17   | GPSEphemeridesMessage                 |      |      |          |
| RTCM18   | RTKUncorrectedCarrierPhases           |      |      |          |
| RTCM19   | RTKUncorrectedPseudoranges            |      |      |          |
| RTCM20   | RTKCarrierPhaseCorrections            |      |      |          |
| RTCM21   | RTK/Hi-AccuracyPseudorangeCorrections |      |      |          |
| RTCM22   | ExtendedReferenceStationParameters    |      |      |          |
| RTCM23   | AntenneTypeDefinitionRecord           |      |      |          |
| RTCM24   | AntennaReferencePoint(ARP)            |      |      |          |
| RTCM31   | DifferentialGLONASSCorrections        |      |      |          |
| RTCM32   | GLONASSReferenceStationParameters     |      |      |          |
| RTCM34   | GLONASSPartialCorrectionSet           |      |      |          |
| RTCM59   | ProprietaryMessage                    |      |      |          |
| Appendix | D.3                                   | RTCM | v3.x | Messages |
423

APPENDIXD. LISTOFCMRANDRTCMMESSAGES
MessageIden-ShortDescription
tifier
RTCM1001 L1-OnlyGPSRTKObservables
RTCM1002 ExtendedL1-OnlyGPSRTKObservables
RTCM1003 L1&L2GPSRTKObservables
RTCM1004 ExtendedL1&L2GPSRTKObservables
RTCM1005 StationaryRTKReferenceStationARP
RTCM1006 StationaryRTKReferenceStationARPwithAntennaHeight
RTCM1007 AntennaDescriptor
RTCM1008 AntennaDescriptorandSerialNumber
RTCM1009 L1-OnlyGLONASSRTKObservables
RTCM1010 ExtendedL1-OnlyGLONASSRTKObservables
RTCM1011 L1&L2GLONASSRTKObservables
RTCM1012 ExtendedL1&L2GLONASSRTKObservables
RTCM1013 SystemParameters
RTCM1015 NetworkRTK(MAC),GPSIonosphericCorrectionDifferences
RTCM1016 NetworkRTK(MAC),GPSGeometricCorrectionDifferences
RTCM1017 NetworkRTK(MAC),GPSCombinedGeometricandIonosphericCorrectionDifferences
RTCM1019 GPSSatelliteEphemerisData
RTCM1020 GlonassSatelliteEphemerisData
RTCM1021 Helmert-AbridgedMolodenskiTransformationParameters
RTCM1022 Molodenski-BadekasTransformationParameters
RTCM1023 Residuals,EllipsoidalGridRepresentation
RTCM1024 Residuals,PlaneGridRepresentation
RTCM1025 Projection Parameters, Projection Types other than Lambert Conic Conformal (2 SP) and
ObliqueMercator
RTCM1026 ProjectionParameters,ProjectionTypeLCC2SP(LambertConicConformal(2SP))
RTCM1027 ProjectionParameters,ProjectionTypeOM(ObliqueMercator)
RTCM1029 UnicodeTextString
RTCM1033 ReceiverandAntennaDescriptors
RTCM1037 NetworkRTK(MAC),GLONASSIonosphericCorrectionDifferences
RTCM1038 NetworkRTK(MAC),GLONASSGeometricCorrectionDifferences
RTCM1039 NetworkRTK(MAC),GLONASSCombinedGeometricandIonosphericCorrectionDifferences
RTCM1042 BDSSatelliteEphemerisData
RTCM1044 QZSSSatelliteEphemerisData
RTCM1045 GalileoF/NAVSatelliteEphemerisData
RTCM1046 GalileoI/NAVSatelliteEphemerisData
RTCM1071 GPSMSM1,CompactPseudoranges
RTCM1072 GPSMSM2,CompactPhaseRanges
RTCM1073 GPSMSM3,CompactPseudorangesandPhaseRanges
RTCM1074 GPSMSM4,FullPseudorangesandPhaseRangesplusCNR
RTCM1075 GPSMSM5,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR
RTCM1076 GPSMSM6,FullPseudorangesandPhaseRangesplusCNR(highresolution)
RTCM1077 GPSMSM7,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR(highresolution)
RTCM1081 GLONASSMSM1,CompactPseudoranges
RTCM1082 GLONASSMSM2,CompactPhaseRanges
RTCM1083 GLONASSMSM3,CompactPseudorangesandPhaseRanges
RTCM1084 GLONASSMSM4,FullPseudorangesandPhaseRangesplusCNR
RTCM1085 GLONASSMSM5,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR
RTCM1086 GLONASSMSM6,FullPseudorangesandPhaseRangesplusCNR(highresolution)
RTCM1087 GLONASSMSM7,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR(highresolution)
RTCM1091 GalileoMSM1,CompactPseudoranges
RTCM1092 GalileoMSM2,CompactPhaseRanges
RTCM1093 GalileoMSM3,CompactPseudorangesandPhaseRanges
RTCM1094 GalileoMSM4,FullPseudorangesandPhaseRangesplusCNR
RTCM1095 GalileoMSM5,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR
RTCM1096 GalileoMSM6,FullPseudorangesandPhaseRangesplusCNR(highresolution)
RTCM1097 GalileoMSM7,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR(highresolution)
RTCM1101 SBASMSM1,CompactPseudoranges
RTCM1102 SBASMSM2,CompactPhaseRanges
424

APPENDIXD. LISTOFCMRANDRTCMMESSAGES
MessageIden-ShortDescription
tifier
RTCM1103 SBASMSM3,CompactPseudorangesandPhaseRanges
RTCM1104 SBASMSM4,FullPseudorangesandPhaseRangesplusCNR
RTCM1105 SBASMSM5,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR
RTCM1106 SBASMSM6,FullPseudorangesandPhaseRangesplusCNR(highresolution)
RTCM1107 SBASMSM7,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR(highresolution)
RTCM1111 QZSSMSM1,CompactPseudoranges
RTCM1112 QZSSMSM2,CompactPhaseRanges
RTCM1113 QZSSMSM3,CompactPseudorangesandPhaseRanges
RTCM1114 QZSSMSM4,FullPseudorangesandPhaseRangesplusCNR
RTCM1115 QZSSMSM5,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR
RTCM1116 QZSSMSM6,FullPseudorangesandPhaseRangesplusCNR(highresolution)
RTCM1117 QZSSMSM7,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR(highresolution)
RTCM1121 BeiDouMSM1,CompactPseudoranges
RTCM1122 BeiDouMSM2,CompactPhaseRanges
RTCM1123 BeiDouMSM3,CompactPseudorangesandPhaseRanges
RTCM1124 BeiDouMSM4,FullPseudorangesandPhaseRangesplusCNR
RTCM1125 BeiDouMSM5,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR
RTCM1126 BeiDouMSM6,FullPseudorangesandPhaseRangesplusCNR(highresolution)
RTCM1127 BeiDouMSM7,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR(highresolution)
RTCM1131 NavIC/IRNSSMSM1,CompactPseudoranges
RTCM1132 NavIC/IRNSSMSM2,CompactPhaseRanges
RTCM1133 NavIC/IRNSSMSM3,CompactPseudorangesandPhaseRanges
RTCM1134 NavIC/IRNSSMSM4,FullPseudorangesandPhaseRangesplusCNR
RTCM1135 NavIC/IRNSSMSM5,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR
RTCM1136 NavIC/IRNSSMSM6,FullPseudorangesandPhaseRangesplusCNR(highresolution)
RTCM1137 NavIC/IRNSSMSM7,FullPseudoranges,PhaseRanges,PhaseRangeRateandCNR(highresolu-
tion)
RTCM1230 GLONASSL1&L2Code-PhaseBiases
425

INDEXOFCOMMANDS
Index of Commands
A
AGCMode
setAGCMode,getAGCMode
sam,gam,105
AntennaInfo
lstAntennaInfo
lai,67
AntennaLocation
setAntennaLocation,getAntennaLocation
sal,gal,138
AntennaOffset
setAntennaOffset,getAntennaOffset
sao,gao,109
AttitudeOffset
setAttitudeOffset,getAttitudeOffset
sto,gto,139
B
BBSamplingMode
setBBSamplingMode,getBBSamplingMode
sbbs,gbbs,106
C
CalibCommonDelay
setCalibCommonDelay,getCalibCommonDelay
scco,gcco,91
CalibSignalDelay
setCalibSignalDelay,getCalibSignalDelay
scsi,gcsi,92
ChannelAllocation
setChannelAllocation,getChannelAllocation
sca,gca,93
CheckInternetAvailability
setCheckInternetAvailability,getCheckInternetAvailability
scia,gcia,162
ClockSyncThreshold
setClockSyncThreshold,getClockSyncThreshold
scst,gcst,150
CMRv2Formatting
setCMRv2Formatting,getCMRv2Formatting
sc2f,gc2f,218
426

INDEXOFCOMMANDS
CMRv2Interval
setCMRv2Interval,getCMRv2Interval
sc2i,gc2i,219
CMRv2Message2
setCMRv2Message2,getCMRv2Message2
sc2m,gc2m,220
CMRv2Output
setCMRv2Output,getCMRv2Output
sc2o,gc2o,221
CMRv2Usage
setCMRv2Usage,getCMRv2Usage
sc2u,gc2u,222
CN0Mask
setCN0Mask,getCN0Mask
scm,gcm,95
CommandHelp
lstCommandHelp
help,68
COMSettings
setCOMSettings,getCOMSettings
scs,gcs,163
ConfigFile
lstConfigFile
lcf,69
CopyConfigFile
exeCopyConfigFile,getCopyConfigFile
eccf,gccf,70
CrossDomainWebAccess
setCrossDomainWebAccess,getCrossDomainWebAccess
scda,gcda,164
CurrentUser
lstCurrentUser
lcu,86
D
DaisyChainMode
setDaisyChainMode,getDaisyChainMode
sdcm,gdcm,165
DataInOut
setDataInOut,getDataInOut
sdio,gdio,166
DefaultAccessLevel
setDefaultAccessLevel,getDefaultAccessLevel
sdal,gdal,87
DiffCorrMaxAge
setDiffCorrMaxAge,getDiffCorrMaxAge
sdca,gdca,110
DiffCorrUsage
setDiffCorrUsage,getDiffCorrUsage
sdcu,gdcu,111
DiskFullAction
setDiskFullAction,getDiskFullAction
427

INDEXOFCOMMANDS
sdfa,gdfa,223
DiskInfo
lstDiskInfo
ldi,224
DynamicDNS
setDynamicDNS,getDynamicDNS
sdds,gdds,168
E
EchoMessage
exeEchoMessage,getEchoMessage
eecm,gecm,169
ElevationMask
setElevationMask,getElevationMask
sem,gem,112
ENHTransfoHorizontal
setENHTransfoHorizontal,getENHTransfoHorizontal
smth,gmth,146
ENHTransfoVertical
setENHTransfoVertical,getENHTransfoVertical
smtv,gmtv,147
EthernetMode
setEthernetMode,getEthernetMode
seth,geth,71
EventParameters
setEventParameters,getEventParameters
sep,gep,151
F
FileNaming
setFileNaming,getFileNaming
sfn,gfn,225
FTPPushRINEX
setFTPPushRINEX,getFTPPushRINEX
sfpr,gfpr,234
FTPPushSBF
setFTPPushSBF,getFTPPushSBF
sfps,gfps,235
FTPPushTest
exeFTPPushTest,getFTPPushTest
efpt,gfpt,236
FTPUpgrade
exeFTPUpgrade,getFTPUpgrade
efup,gfup,72
G
GalOSNMAPublicKeys
lstGalOSNMAPublicKeys
lopk,135
setGalOSNMAPublicKeys,getGalOSNMAPublicKeys
sopk,gopk,136
GalOSNMAUsage
setGalOSNMAUsage,getGalOSNMAUsage
428

INDEXOFCOMMANDS
sou,gou,137
GeodeticDatum
setGeodeticDatum,getGeodeticDatum
sgd,ggd,141
GeoidUndulation
setGeoidUndulation,getGeoidUndulation
sgu,ggu,113
GlobalFileNamingOptions
setGlobalFileNamingOptions,getGlobalFileNamingOptions
sfno,gfno,227
GNSSAttitude
setGNSSAttitude,getGNSSAttitude
sga,gga,140
GPIOFunctionality
setGPIOFunctionality,getGPIOFunctionality
sgpf,ggpf,73
H
HealthMask
setHealthMask,getHealthMask
shm,ghm,114
HttpsSettings
setHttpsSettings,getHttpsSettings
shs,ghs,171
I
InternalFile
lstInternalFile
lif,74
IonosphereModel
setIonosphereModel,getIonosphereModel
sim,gim,115
IPFiltering
setIPFiltering,getIPFiltering
sipf,gipf,172
IPKeepAlive
setIPKeepAlive,getIPKeepAlive
sipk,gipk,173
IPPortSettings
setIPPortSettings,getIPPortSettings
sipp,gipp,174
IPReceiveSettings
setIPReceiveSettings,getIPReceiveSettings
sirs,girs,175
IPServerSettings
setIPServerSettings,getIPServerSettings
siss,giss,176
IPSettings
setIPSettings,getIPSettings
sips,gips,177
L
LBandBeams
429

INDEXOFCOMMANDS
lstLBandBeams
llbb,237
setLBandBeams,getLBandBeams
slbb,glbb,238
LBandCustomServiceID
setLBandCustomServiceID,getLBandCustomServiceID
slcs,glcs,239
LBandNTRIPDelivery
setLBandNTRIPDelivery,getLBandNTRIPDelivery
slnd,glnd,240
LBandSelectMode
setLBandSelectMode,getLBandSelectMode
slsm,glsm,241
LEDMode
setLEDMode,getLEDMode
slm,glm,75
LocalCoordOperation
setLocalCoordOperation,getLocalCoordOperation
slco,glco,148
LocalCoordOperations
lstLocalCoordOperations
llc,149
LogIn
LogIn
login,88
LogOut
LogOut
logout,89
M
MagneticVariance
setMagneticVariance,getMagneticVariance
smv,gmv,117
ManageDisk
exeManageDisk,getManageDisk
emd,gmd,228
MarkerParameters
setMarkerParameters,getMarkerParameters
smp,gmp,159
Meas3MaxRefInterval
setMeas3MaxRefInterval,getMeas3MaxRefInterval
smrf,gmrf,195
MIBDescription
lstMIBDescription
lmd,76
MultipathMitigation
setMultipathMitigation,getMultipathMitigation
smm,gmm,96
N
NetworkRTKConfig
setNetworkRTKConfig,getNetworkRTKConfig
430

INDEXOFCOMMANDS
snrc,gnrc,118
NMEAOnce
exeNMEAOnce,getNMEAOnce
enoc,gnoc,189
NMEAOutput
setNMEAOutput,getNMEAOutput
sno,gno,190
NMEAPrecision
setNMEAPrecision,getNMEAPrecision
snp,gnp,192
NMEATalkerID
setNMEATalkerID,getNMEATalkerID
snti,gnti,193
NMEAVersion
setNMEAVersion,getNMEAVersion
snv,gnv,194
NotchFiltering
setNotchFiltering,getNotchFiltering
snf,gnf,107
NtpClient
setNtpClient,getNtpClient
snc,gnc,152
NTPServer
setNTPServer,getNTPServer
sntp,gntp,153
NtripCasterMountPoints
setNtripCasterMountPoints,getNtripCasterMountPoints
snmp,gnmp,182
NtripCasterMPFormat
setNtripCasterMPFormat,getNtripCasterMPFormat
smpf,gmpf,183
NtripCasterSettings
setNtripCasterSettings,getNtripCasterSettings
sncs,gncs,184
NtripCasterUsers
setNtripCasterUsers,getNtripCasterUsers
sncu,gncu,185
NtripSettings
setNtripSettings,getNtripSettings
snts,gnts,186
NTRIPSourceTable
lstNTRIPSourceTable
lnst,187
NtripTlsSettings
setNtripTlsSettings,getNtripTlsSettings
sntt,gntt,188
O
ObserverComment
setObserverComment,getObserverComment
soc,goc,160
ObserverParameters
431

INDEXOFCOMMANDS
setObserverParameters,getObserverParameters
sop,gop,161
P
PeriodicEcho
setPeriodicEcho,getPeriodicEcho
spe,gpe,178
PointToPoint
setPointToPoint,getPointToPoint
sp2p,gp2p,180
PortFirewall
setPortFirewall,getPortFirewall
spfw,gpfw,181
PowerMode
exePowerMode,getPowerMode
epwm,gpwm,85
PPSParameters
setPPSParameters,getPPSParameters
spps,gpps,154
PTPServer
setPTPServer,getPTPServer
sptp,gptp,156
PVTMode
setPVTMode,getPVTMode
spm,gpm,119
R
RAIMLevels
setRAIMLevels,getRAIMLevels
srl,grl,121
ReceiverCapabilities
getReceiverCapabilities
grc,77
ReceiverDynamics
setReceiverDynamics,getReceiverDynamics
srd,grd,122
ReceiverInterface
getReceiverInterface
gri,80
RecordedFile
lstRecordedFile
lrf,229
RegisteredApplications
exeRegisteredApplications,getRegisteredApplications
era,gra,81
RemoveFile
exeRemoveFile,getRemoveFile
erf,grf,230
ResetNavFilter
exeResetNavFilter,getResetNavFilter
ernf,grnf,123
ResetReceiver
432

INDEXOFCOMMANDS
exeResetReceiver,getResetReceiver
erst,grst,82
RINEXLogging
setRINEXLogging,getRINEXLogging
srxl,grxl,231
RTCMv2Compatibility
setRTCMv2Compatibility,getRTCMv2Compatibility
sr2c,gr2c,202
RTCMv2EphemerisHoldoff
setRTCMv2EphemerisHoldoff,getRTCMv2EphemerisHoldoff
sr2h,gr2h,203
RTCMv2Formatting
setRTCMv2Formatting,getRTCMv2Formatting
sr2f,gr2f,204
RTCMv2Interval
setRTCMv2Interval,getRTCMv2Interval
sr2i,gr2i,205
RTCMv2IntervalObs
setRTCMv2IntervalObs,getRTCMv2IntervalObs
sr2b,gr2b,206
RTCMv2Message16
setRTCMv2Message16,getRTCMv2Message16
sr2m,gr2m,207
RTCMv2Output
setRTCMv2Output,getRTCMv2Output
sr2o,gr2o,208
RTCMv2Usage
setRTCMv2Usage,getRTCMv2Usage
sr2u,gr2u,209
RTCMv3CRSTransfo
setRTCMv3CRSTransfo,getRTCMv3CRSTransfo
sr3t,gr3t,210
RTCMv3Delay
setRTCMv3Delay,getRTCMv3Delay
sr3d,gr3d,211
RTCMv3Formatting
setRTCMv3Formatting,getRTCMv3Formatting
sr3f,gr3f,212
RTCMv3Interval
setRTCMv3Interval,getRTCMv3Interval
sr3i,gr3i,213
RTCMv3Message1029
setRTCMv3Message1029,getRTCMv3Message1029
sr3m,gr3m,214
RTCMv3Output
setRTCMv3Output,getRTCMv3Output
sr3o,gr3o,215
RTCMv3Usage
setRTCMv3Usage,getRTCMv3Usage
sr3u,gr3u,217
433

INDEXOFCOMMANDS
S
SatelliteTracking
setSatelliteTracking,getSatelliteTracking
sst,gst,97
SatelliteUsage
setSatelliteUsage,getSatelliteUsage
ssu,gsu,124
SBASCorrections
setSBASCorrections,getSBASCorrections
ssbc,gsbc,126
SBFGroups
setSBFGroups,getSBFGroups
ssgp,gsgp,196
SBFOnce
exeSBFOnce,getSBFOnce
esoc,gsoc,197
SBFOutput
setSBFOutput,getSBFOutput
sso,gso,199
SignalTracking
setSignalTracking,getSignalTracking
snt,gnt,99
SignalUsage
setSignalUsage,getSignalUsage
snu,gnu,128
SmoothingInterval
setSmoothingInterval,getSmoothingInterval
ssi,gsi,101
StaticPosCartesian
setStaticPosCartesian,getStaticPosCartesian
sspc,gspc,129
StaticPosGeodetic
setStaticPosGeodetic,getStaticPosGeodetic
sspg,gspg,131
T
TimeSyncSource
setTimeSyncSource,getTimeSyncSource
stss,gtss,157
TimingSystem
setTimingSystem,getTimingSystem
sts,gts,158
TrackingLoopParameters
setTrackingLoopParameters,getTrackingLoopParameters
stlp,gtlp,103
TroposphereModel
setTroposphereModel,getTroposphereModel
stm,gtm,132
TroposphereParameters
setTroposphereParameters,getTroposphereParameters
stp,gtp,134
434

INDEXOFCOMMANDS
U
UMSDOnConnect
setUMSDOnConnect,getUMSDOnConnect
suoc,guoc,233
USBInternetAccess
setUSBInternetAccess,getUSBInternetAccess
suia,guia,84
UserAccessLevel
setUserAccessLevel,getUserAccessLevel
sual,gual,90
UserDatum
setUserDatum,getUserDatum
sud,gud,143
UserDatumVel
setUserDatumVel,getUserDatumVel
sudv,gudv,144
UserEllipsoid
setUserEllipsoid,getUserEllipsoid
sue,gue,145
W
WBIMitigation
setWBIMitigation,getWBIMitigation
swbi,gwbi,108
435

INDEXOFSBFBLOCKS
| Index           | of SBF | Blocks |
| --------------- | ------ | ------ |
| ASCIIIn,        | 410    |        |
| AttCovEuler,    | 355    |        |
| AttEuler,       | 354    |        |
| BaseStation,    | 373    |        |
| BaseVectorCart, | 346    |        |
| BaseVectorGeod, | 349    |        |
| BBSamples,      | 409    |        |
| BDSAlm,         | 301    |        |
| BDSIon,         | 302    |        |
| BDSNav,         | 299    |        |
| BDSRaw,         | 273    |        |
| BDSRawB1C,      | 274    |        |
| BDSRawB2a,      | 275    |        |
| BDSRawB2b,      | 276    |        |
| BDSUtc,         | 303    |        |
| ChannelStatus,  | 381    |        |
| Commands,       | 407    |        |
| Comment,        | 408    |        |
| DiffCorrIn,     | 371    |        |
| DiskStatus,     | 400    |        |
DOP, 337
| DynDNSStatus,       | 398 |     |
| ------------------- | --- | --- |
| EncapsulatedOutput, |     | 411 |
EndOfAtt,
356
| EndOfMeas,            | 263 |     |
| --------------------- | --- | --- |
| EndOfPVT,             | 353 |     |
| ExtEvent,             | 360 |     |
| ExtEventAttEuler,     |     | 370 |
| ExtEventBaseVectGeod, |     | 367 |
| ExtEventPVTCartesian, |     | 361 |
ExtEventPVTGeodetic,
364
| FugroDDS,      | 377 |     |
| -------------- | --- | --- |
| FugroStatus,   | 379 |     |
| GALAlm,        | 294 |     |
| GALAuthStatus, | 403 |     |
| GALGstGps,     | 297 |     |
| GALIon,        | 295 |     |
436

INDEXOFSBFBLOCKS
GALNav, 291
GALRawCNAV, 270
GALRawFNAV, 268
GALRawINAV, 269
GALSARRLM, 298
GALUtc, 296
GEOAlm, 315
GEOClockEphCovMatrix, 320
GEODegrFactors, 313
GEOFastCorr, 309
GEOFastCorrDegr, 311
GEOIGPMask, 316
GEOIntegrity, 310
GEOIonoDelay, 318
GEOLongTermCorr, 317
GEOMT00, 307
GEONav, 312
GEONetworkTime, 314
GEOPRNMask, 308
GEORawL1, 271
GEORawL5, 272
GEOServiceLevel, 319
GLOAlm, 289
GLONav, 288
GLORawCA, 267
GLOTime, 290
GPSAlm, 283
GPSCNav, 286
GPSIon, 284
GPSNav, 281
GPSRawCA, 264
GPSRawL2C, 265
GPSRawL5, 266
GPSUtc, 285
InputLink, 389
IPStatus, 397
LBandBeams, 376
LBandRaw, 378
LBandTrackerStatus, 375
Meas3CN0HiRes, 259
Meas3Doppler, 260
Meas3MP, 262
Meas3PP, 261
Meas3Ranges, 258
MeasEpoch, 251
MeasExtra, 256
NAVICRaw, 280
NTRIPClientStatus, 395
NTRIPServerStatus, 396
437

INDEXOFSBFBLOCKS
OutputLink, 392
P2PPStatus, 402
PosCart, 338
PosCovCartesian, 329
PosCovGeodetic, 331
PosLocal, 342
PosProjected, 344
PVTCartesian, 321
PVTGeodetic, 325
PVTSupport, 351
PVTSupportA, 352
QualityInd, 399
QZSAlm, 306
QZSNav, 304
QZSRawL1CA, 277
QZSRawL2C, 278
QZSRawL5, 279
ReceiverSetup, 404
ReceiverStatus, 384
ReceiverTime, 357
RFStatus, 401
RTCMDatum, 374
RxMessage, 406
SatVisibility, 388
VelCovCartesian, 333
VelCovGeodetic, 335
xPPSOffset, 358
438