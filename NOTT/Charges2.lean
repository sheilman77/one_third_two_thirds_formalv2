module

public import NOTT.Charge2.Part000
public import NOTT.Charge2.Part001
public import NOTT.Charge2.Part002
public import NOTT.Charge2.Part003
public import NOTT.Charge2.Part004
public import NOTT.Charge2.Part005
public import NOTT.Charge2.Part006
public import NOTT.Charge2.Part007
public import NOTT.Charge2.Part008
public import NOTT.Charge2.Part009
public import NOTT.Charge2.Part010
public import NOTT.Charge2.Part011
public import NOTT.Charge2.Part012
public import NOTT.Charge2.Part013
public import NOTT.Charge2.Part014
public import NOTT.Charge2.Part015
public import NOTT.Charge2.Part016
public import NOTT.Charge2.Part017
public import NOTT.Charge2.Part018
public import NOTT.Charge2.Part019
public import NOTT.Charge2.Part020
public import NOTT.Charge2.Part021
public import NOTT.Charge2.Part022
public import NOTT.Charge2.Part023
public import NOTT.Charge2.Part024
public import NOTT.Charge2.Part025
public import NOTT.Charge2.Part026
public import NOTT.Charge2.Part027
public import NOTT.Charge2.Part028
public import NOTT.Charge2.Part029

@[expose] public section

set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 40000000
set_option Elab.async false

namespace Rect2
theorem level1 : RangeOK phase table0 table1 1 0 table0.total :=
  (join (join (batch ok_j1r0) (join (batch ok_j1r9) (batch ok_j1r14))) (join (join (batch ok_j1r19) (batch ok_j1r24)) (join (batch ok_j1r29) (batch ok_j1r37))))
theorem level2 : RangeOK phase table1 table2 2 0 table1.total :=
  (join (join (join (join (join (join (join (batch ok_j2r0) (batch ok_j2r7)) (join (batch ok_j2r13) (batch ok_j2r19))) (join (join (batch ok_j2r24) (batch ok_j2r29)) (join (batch ok_j2r34) (join (batch ok_j2r38) (batch ok_j2r42))))) (join (join (join (batch ok_j2r46) (batch ok_j2r50)) (join (batch ok_j2r54) (batch ok_j2r58))) (join (join (batch ok_j2r62) (batch ok_j2r66)) (join (batch ok_j2r70) (join (batch ok_j2r73) (batch ok_j2r77)))))) (join (join (join (join (batch ok_j2r81) (batch ok_j2r85)) (join (batch ok_j2r87) (batch ok_j2r91))) (join (join (batch ok_j2r94) (batch ok_j2r97)) (join (batch ok_j2r100) (join (batch ok_j2r104) (batch ok_j2r107))))) (join (join (join (batch ok_j2r110) (batch ok_j2r114)) (join (batch ok_j2r117) (join (batch ok_j2r121) (batch ok_j2r124)))) (join (join (batch ok_j2r127) (batch ok_j2r130)) (join (batch ok_j2r134) (join (batch ok_j2r137) (batch ok_j2r140))))))) (join (join (join (join (join (batch ok_j2r143) (batch ok_j2r145)) (join (batch ok_j2r148) (batch ok_j2r151))) (join (join (batch ok_j2r153) (batch ok_j2r156)) (join (batch ok_j2r159) (join (batch ok_j2r162) (batch ok_j2r165))))) (join (join (join (batch ok_j2r168) (batch ok_j2r170)) (join (batch ok_j2r172) (join (batch ok_j2r175) (batch ok_j2r177)))) (join (join (batch ok_j2r179) (batch ok_j2r181)) (join (batch ok_j2r184) (join (batch ok_j2r187) (batch ok_j2r189)))))) (join (join (join (join (batch ok_j2r191) (batch ok_j2r193)) (join (batch ok_j2r196) (batch ok_j2r198))) (join (join (batch ok_j2r200) (batch ok_j2r202)) (join (batch ok_j2r204) (join (batch ok_j2r206) (batch ok_j2r209))))) (join (join (join (batch ok_j2r211) (batch ok_j2r213)) (join (batch ok_j2r215) (join (batch ok_j2r217) (batch ok_j2r219)))) (join (join (batch ok_j2r221) (batch ok_j2r223)) (join (batch ok_j2r225) (join (batch ok_j2r227) (batch ok_j2r230)))))))) (join (join (join (join (join (join (batch ok_j2r232) (batch ok_j2r234)) (join (batch ok_j2r236) (batch ok_j2r238))) (join (join (batch ok_j2r240) (batch ok_j2r242)) (join (batch ok_j2r244) (join (batch ok_j2r246) (batch ok_j2r248))))) (join (join (join (batch ok_j2r250) (batch ok_j2r252)) (join (batch ok_j2r254) (batch ok_j2r256))) (join (join (batch ok_j2r258) (batch ok_j2r260)) (join (batch ok_j2r262) (join (batch ok_j2r264) (batch ok_j2r266)))))) (join (join (join (join (batch ok_j2r268) (batch ok_j2r270)) (join (batch ok_j2r272) (batch ok_j2r274))) (join (join (batch ok_j2r276) (batch ok_j2r278)) (join (batch ok_j2r280) (join (batch ok_j2r282) (batch ok_j2r284))))) (join (join (join (batch ok_j2r286) (batch ok_j2r288)) (join (batch ok_j2r290) (join (batch ok_j2r292) (batch ok_j2r294)))) (join (join (batch ok_j2r296) (batch ok_j2r298)) (join (batch ok_j2r300) (join (batch ok_j2r302) (batch ok_j2r304))))))) (join (join (join (join (join (batch ok_j2r306) (batch ok_j2r308)) (join (batch ok_j2r310) (batch ok_j2r312))) (join (join (batch ok_j2r314) (batch ok_j2r316)) (join (batch ok_j2r318) (join (batch ok_j2r320) (batch ok_j2r322))))) (join (join (join (batch ok_j2r324) (batch ok_j2r326)) (join (batch ok_j2r328) (join (batch ok_j2r330) (batch ok_j2r332)))) (join (join (batch ok_j2r334) (batch ok_j2r336)) (join (batch ok_j2r338) (join (batch ok_j2r340) (batch ok_j2r342)))))) (join (join (join (join (batch ok_j2r344) (batch ok_j2r346)) (join (batch ok_j2r348) (batch ok_j2r350))) (join (join (batch ok_j2r352) (batch ok_j2r354)) (join (batch ok_j2r356) (join (batch ok_j2r358) (batch ok_j2r360))))) (join (join (join (batch ok_j2r362) (batch ok_j2r364)) (join (batch ok_j2r366) (join (batch ok_j2r368) (batch ok_j2r371)))) (join (join (batch ok_j2r374) (batch ok_j2r377)) (join (batch ok_j2r380) (join (batch ok_j2r383) (batch ok_j2r387)))))))))
theorem level3 : RangeOK phase table2 table3 3 0 table2.total :=
  (join (join (join (join (join (join (join (join (batch ok_j3r0) (batch ok_j3r8)) (join (batch ok_j3r14) (join (batch ok_j3r19) (batch ok_j3r24)))) (join (join (batch ok_j3r30) (batch ok_j3r36)) (join (batch ok_j3r41) (join (batch ok_j3r45) (batch ok_j3r50))))) (join (join (join (batch ok_j3r55) (batch ok_j3r60)) (join (batch ok_j3r65) (join (batch ok_j3r69) (batch ok_j3r75)))) (join (join (batch ok_j3r79) (join (batch ok_j3r84) (batch ok_j3r88))) (join (batch ok_j3r92) (join (batch ok_j3r98) (batch ok_j3r103)))))) (join (join (join (join (batch ok_j3r108) (batch ok_j3r111)) (join (batch ok_j3r115) (join (batch ok_j3r120) (batch ok_j3r125)))) (join (join (batch ok_j3r128) (join (batch ok_j3r132) (batch ok_j3r137))) (join (batch ok_j3r141) (join (batch ok_j3r144) (batch ok_j3r147))))) (join (join (join (batch ok_j3r151) (batch ok_j3r156)) (join (batch ok_j3r160) (join (batch ok_j3r163) (batch ok_j3r168)))) (join (join (batch ok_j3r172) (join (batch ok_j3r175) (batch ok_j3r178))) (join (batch ok_j3r181) (join (batch ok_j3r185) (batch ok_j3r190))))))) (join (join (join (join (join (batch ok_j3r193) (batch ok_j3r196)) (join (batch ok_j3r199) (join (batch ok_j3r202) (batch ok_j3r206)))) (join (join (batch ok_j3r209) (join (batch ok_j3r212) (batch ok_j3r215))) (join (batch ok_j3r218) (join (batch ok_j3r221) (batch ok_j3r225))))) (join (join (join (batch ok_j3r229) (batch ok_j3r232)) (join (batch ok_j3r235) (join (batch ok_j3r238) (batch ok_j3r240)))) (join (join (batch ok_j3r242) (join (batch ok_j3r244) (batch ok_j3r248))) (join (batch ok_j3r251) (join (batch ok_j3r254) (batch ok_j3r257)))))) (join (join (join (join (batch ok_j3r260) (batch ok_j3r263)) (join (batch ok_j3r267) (join (batch ok_j3r270) (batch ok_j3r273)))) (join (join (batch ok_j3r276) (join (batch ok_j3r279) (batch ok_j3r282))) (join (batch ok_j3r284) (join (batch ok_j3r287) (batch ok_j3r290))))) (join (join (join (batch ok_j3r293) (batch ok_j3r296)) (join (batch ok_j3r298) (join (batch ok_j3r300) (batch ok_j3r303)))) (join (join (batch ok_j3r306) (join (batch ok_j3r309) (batch ok_j3r312))) (join (batch ok_j3r314) (join (batch ok_j3r316) (batch ok_j3r318)))))))) (join (join (join (join (join (join (batch ok_j3r321) (batch ok_j3r324)) (join (batch ok_j3r327) (join (batch ok_j3r330) (batch ok_j3r333)))) (join (join (batch ok_j3r336) (batch ok_j3r338)) (join (batch ok_j3r340) (join (batch ok_j3r342) (batch ok_j3r345))))) (join (join (join (batch ok_j3r348) (batch ok_j3r351)) (join (batch ok_j3r354) (join (batch ok_j3r357) (batch ok_j3r359)))) (join (join (batch ok_j3r362) (join (batch ok_j3r365) (batch ok_j3r368))) (join (batch ok_j3r370) (join (batch ok_j3r373) (batch ok_j3r376)))))) (join (join (join (join (batch ok_j3r378) (batch ok_j3r380)) (join (batch ok_j3r382) (join (batch ok_j3r385) (batch ok_j3r388)))) (join (join (batch ok_j3r391) (join (batch ok_j3r393) (batch ok_j3r396))) (join (batch ok_j3r399) (join (batch ok_j3r401) (batch ok_j3r403))))) (join (join (join (batch ok_j3r406) (batch ok_j3r409)) (join (batch ok_j3r412) (join (batch ok_j3r415) (batch ok_j3r418)))) (join (join (batch ok_j3r420) (join (batch ok_j3r422) (batch ok_j3r424))) (join (batch ok_j3r427) (join (batch ok_j3r429) (batch ok_j3r432))))))) (join (join (join (join (join (batch ok_j3r434) (batch ok_j3r437)) (join (batch ok_j3r440) (join (batch ok_j3r443) (batch ok_j3r446)))) (join (join (batch ok_j3r448) (join (batch ok_j3r451) (batch ok_j3r454))) (join (batch ok_j3r457) (join (batch ok_j3r459) (batch ok_j3r461))))) (join (join (join (batch ok_j3r463) (batch ok_j3r465)) (join (batch ok_j3r468) (join (batch ok_j3r470) (batch ok_j3r472)))) (join (join (batch ok_j3r474) (join (batch ok_j3r476) (batch ok_j3r478))) (join (batch ok_j3r481) (join (batch ok_j3r483) (batch ok_j3r485)))))) (join (join (join (join (batch ok_j3r487) (batch ok_j3r489)) (join (batch ok_j3r491) (join (batch ok_j3r494) (batch ok_j3r496)))) (join (join (batch ok_j3r498) (join (batch ok_j3r500) (batch ok_j3r503))) (join (batch ok_j3r507) (join (batch ok_j3r510) (batch ok_j3r513))))) (join (join (join (batch ok_j3r515) (batch ok_j3r517)) (join (batch ok_j3r519) (join (batch ok_j3r521) (batch ok_j3r523)))) (join (join (batch ok_j3r525) (join (batch ok_j3r528) (batch ok_j3r532))) (join (batch ok_j3r535) (join (batch ok_j3r538) (batch ok_j3r540))))))))) (join (join (join (join (join (join (join (batch ok_j3r542) (batch ok_j3r545)) (join (batch ok_j3r547) (join (batch ok_j3r549) (batch ok_j3r552)))) (join (join (batch ok_j3r555) (batch ok_j3r557)) (join (batch ok_j3r559) (join (batch ok_j3r562) (batch ok_j3r564))))) (join (join (join (batch ok_j3r566) (batch ok_j3r568)) (join (batch ok_j3r570) (join (batch ok_j3r573) (batch ok_j3r575)))) (join (join (batch ok_j3r577) (join (batch ok_j3r580) (batch ok_j3r582))) (join (batch ok_j3r584) (join (batch ok_j3r586) (batch ok_j3r588)))))) (join (join (join (join (batch ok_j3r590) (batch ok_j3r592)) (join (batch ok_j3r594) (join (batch ok_j3r597) (batch ok_j3r600)))) (join (join (batch ok_j3r604) (join (batch ok_j3r607) (batch ok_j3r609))) (join (batch ok_j3r611) (join (batch ok_j3r613) (batch ok_j3r615))))) (join (join (join (batch ok_j3r617) (batch ok_j3r619)) (join (batch ok_j3r622) (join (batch ok_j3r626) (batch ok_j3r628)))) (join (join (batch ok_j3r630) (join (batch ok_j3r632) (batch ok_j3r634))) (join (batch ok_j3r636) (join (batch ok_j3r639) (batch ok_j3r641))))))) (join (join (join (join (join (batch ok_j3r643) (batch ok_j3r646)) (join (batch ok_j3r649) (join (batch ok_j3r654) (batch ok_j3r657)))) (join (join (batch ok_j3r659) (join (batch ok_j3r661) (batch ok_j3r663))) (join (batch ok_j3r665) (join (batch ok_j3r667) (batch ok_j3r670))))) (join (join (join (batch ok_j3r673) (batch ok_j3r678)) (join (batch ok_j3r680) (join (batch ok_j3r682) (batch ok_j3r684)))) (join (join (batch ok_j3r686) (join (batch ok_j3r688) (batch ok_j3r690))) (join (batch ok_j3r692) (join (batch ok_j3r695) (batch ok_j3r698)))))) (join (join (join (join (batch ok_j3r701) (batch ok_j3r705)) (join (batch ok_j3r707) (join (batch ok_j3r710) (batch ok_j3r712)))) (join (join (batch ok_j3r714) (join (batch ok_j3r716) (batch ok_j3r719))) (join (batch ok_j3r722) (join (batch ok_j3r725) (batch ok_j3r728))))) (join (join (join (batch ok_j3r733) (batch ok_j3r735)) (join (batch ok_j3r737) (join (batch ok_j3r739) (batch ok_j3r741)))) (join (join (batch ok_j3r743) (join (batch ok_j3r745) (batch ok_j3r748))) (join (batch ok_j3r751) (join (batch ok_j3r754) (batch ok_j3r757)))))))) (join (join (join (join (join (join (batch ok_j3r762) (batch ok_j3r765)) (join (batch ok_j3r767) (join (batch ok_j3r769) (batch ok_j3r772)))) (join (join (batch ok_j3r775) (batch ok_j3r778)) (join (batch ok_j3r783) (join (batch ok_j3r787) (batch ok_j3r789))))) (join (join (join (batch ok_j3r791) (batch ok_j3r793)) (join (batch ok_j3r796) (join (batch ok_j3r799) (batch ok_j3r802)))) (join (join (batch ok_j3r805) (join (batch ok_j3r811) (batch ok_j3r813))) (join (batch ok_j3r815) (join (batch ok_j3r817) (batch ok_j3r819)))))) (join (join (join (join (batch ok_j3r822) (batch ok_j3r825)) (join (batch ok_j3r828) (join (batch ok_j3r831) (batch ok_j3r835)))) (join (join (batch ok_j3r843) (join (batch ok_j3r845) (batch ok_j3r847))) (join (batch ok_j3r849) (join (batch ok_j3r851) (batch ok_j3r853))))) (join (join (join (batch ok_j3r855) (batch ok_j3r857)) (join (batch ok_j3r860) (join (batch ok_j3r863) (batch ok_j3r866)))) (join (join (batch ok_j3r869) (join (batch ok_j3r873) (batch ok_j3r879))) (join (batch ok_j3r881) (join (batch ok_j3r884) (batch ok_j3r888))))))) (join (join (join (join (join (batch ok_j3r894) (batch ok_j3r899)) (join (batch ok_j3r902) (join (batch ok_j3r905) (batch ok_j3r908)))) (join (join (batch ok_j3r911) (join (batch ok_j3r915) (batch ok_j3r922))) (join (batch ok_j3r924) (join (batch ok_j3r926) (batch ok_j3r928))))) (join (join (join (batch ok_j3r931) (batch ok_j3r934)) (join (batch ok_j3r937) (join (batch ok_j3r941) (batch ok_j3r947)))) (join (join (batch ok_j3r954) (join (batch ok_j3r957) (batch ok_j3r962))) (join (batch ok_j3r967) (join (batch ok_j3r970) (batch ok_j3r974)))))) (join (join (join (join (batch ok_j3r980) (batch ok_j3r986)) (join (batch ok_j3r989) (join (batch ok_j3r995) (batch ok_j3r1004)))) (join (join (batch ok_j3r1008) (join (batch ok_j3r1011) (batch ok_j3r1019))) (join (batch ok_j3r1022) (join (batch ok_j3r1030) (batch ok_j3r1032))))) (join (join (join (batch ok_j3r1034) (batch ok_j3r1037)) (join (batch ok_j3r1044) (join (batch ok_j3r1047) (batch ok_j3r1050)))) (join (join (batch ok_j3r1058) (join (batch ok_j3r1063) (batch ok_j3r1068))) (join (batch ok_j3r1077) (join (batch ok_j3r1088) (batch ok_j3r1093))))))))))
theorem level4 : RangeOK phase table3 table4 4 0 table3.total :=
  (join (join (join (join (join (join (batch ok_j4r0) (batch ok_j4r7)) (join (batch ok_j4r13) (join (batch ok_j4r18) (batch ok_j4r23)))) (join (join (batch ok_j4r28) (batch ok_j4r33)) (join (batch ok_j4r39) (join (batch ok_j4r47) (batch ok_j4r53))))) (join (join (join (batch ok_j4r60) (batch ok_j4r65)) (join (batch ok_j4r73) (join (batch ok_j4r79) (batch ok_j4r86)))) (join (join (batch ok_j4r92) (join (batch ok_j4r98) (batch ok_j4r105))) (join (batch ok_j4r116) (join (batch ok_j4r124) (batch ok_j4r129)))))) (join (join (join (join (batch ok_j4r134) (batch ok_j4r143)) (join (batch ok_j4r149) (join (batch ok_j4r155) (batch ok_j4r163)))) (join (join (batch ok_j4r169) (join (batch ok_j4r180) (batch ok_j4r190))) (join (batch ok_j4r198) (join (batch ok_j4r204) (batch ok_j4r214))))) (join (join (join (batch ok_j4r222) (batch ok_j4r228)) (join (batch ok_j4r234) (join (batch ok_j4r246) (batch ok_j4r258)))) (join (join (batch ok_j4r267) (join (batch ok_j4r273) (batch ok_j4r283))) (join (batch ok_j4r289) (join (batch ok_j4r298) (batch ok_j4r305))))))) (join (join (join (join (join (batch ok_j4r313) (batch ok_j4r330)) (join (batch ok_j4r338) (join (batch ok_j4r353) (batch ok_j4r359)))) (join (join (batch ok_j4r367) (join (batch ok_j4r388) (batch ok_j4r396))) (join (batch ok_j4r425) (join (batch ok_j4r431) (batch ok_j4r444))))) (join (join (join (batch ok_j4r450) (batch ok_j4r468)) (join (batch ok_j4r489) (join (batch ok_j4r496) (batch ok_j4r506)))) (join (join (batch ok_j4r533) (join (batch ok_j4r539) (batch ok_j4r551))) (join (batch ok_j4r575) (join (batch ok_j4r582) (batch ok_j4r609)))))) (join (join (join (join (batch ok_j4r615) (batch ok_j4r636)) (join (batch ok_j4r644) (join (batch ok_j4r653) (batch ok_j4r673)))) (join (join (batch ok_j4r692) (join (batch ok_j4r715) (batch ok_j4r736))) (join (batch ok_j4r760) (join (batch ok_j4r782) (batch ok_j4r813))))) (join (join (join (batch ok_j4r858) (batch ok_j4r898)) (join (batch ok_j4r943) (join (batch ok_j4r964) (batch ok_j4r970)))) (join (join (batch ok_j4r976) (join (batch ok_j4r981) (batch ok_j4r987))) (join (batch ok_j4r994) (join (batch ok_j4r1000) (batch ok_j4r1007))))))))
theorem level5 : RangeOK phase table4 table5 5 0 table4.total :=
  (join (join (join (join (batch ok_j5r0) (batch ok_j5r12)) (join (batch ok_j5r26) (batch ok_j5r54))) (join (join (batch ok_j5r82) (batch ok_j5r113)) (join (batch ok_j5r145) (batch ok_j5r180)))) (join (join (join (batch ok_j5r225) (batch ok_j5r270)) (join (batch ok_j5r315) (batch ok_j5r335))) (join (join (batch ok_j5r342) (batch ok_j5r350)) (join (batch ok_j5r360) (batch ok_j5r373)))))
theorem level6 : RangeOK phase table5 table6 6 0 table5.total :=
  (join (join (join (batch ok_j6r0) (batch ok_j6r12)) (join (batch ok_j6r57) (batch ok_j6r102))) (join (join (batch ok_j6r147) (batch ok_j6r158)) (join (batch ok_j6r166) (join (batch ok_j6r176) (batch ok_j6r188)))))
theorem level7 : RangeOK phase table6 table7 7 0 table6.total :=
  (join (join (join (batch ok_j7r0) (batch ok_j7r45)) (join (batch ok_j7r90) (batch ok_j7r111))) (join (join (batch ok_j7r122) (batch ok_j7r131)) (join (batch ok_j7r140) (join (batch ok_j7r150) (batch ok_j7r160)))))
theorem level8 : RangeOK phase table7 table8 8 0 table7.total :=
  (join (join (batch ok_j8r0) (batch ok_j8r45)) (join (batch ok_j8r90) (join (batch ok_j8r135) (batch ok_j8r156))))
theorem level9 : RangeOK phase table8 table9 9 0 table8.total :=
  (join (batch ok_j9r0) (join (batch ok_j9r25) (batch ok_j9r41)))
theorem level10 : RangeOK phase table9 table10 10 0 table9.total :=
  (join (batch ok_j10r0) (join (batch ok_j10r44) (batch ok_j10r58)))
theorem level11 : RangeOK phase table10 table11 11 0 table10.total :=
  (join (batch ok_j11r0) (batch ok_j11r45))
theorem level12 : RangeOK phase table11 table12 12 0 table11.total :=
  (batch ok_j12r0)
theorem level13 : RangeOK phase table12 table13 13 0 table12.total :=
  (batch ok_j13r0)
theorem level14 : RangeOK phase table13 table14 14 0 table13.total :=
  (batch ok_j14r0)
theorem level15 : RangeOK phase table14 table15 15 0 table14.total :=
  (batch ok_j15r0)
theorem level16 : RangeOK phase table15 table16 16 0 table15.total :=
  (batch ok_j16r0)
theorem level17 : RangeOK phase table16 table17 17 0 table16.total :=
  (batch ok_j17r0)
theorem level18 : RangeOK phase table17 table18 18 0 table17.total :=
  (batch ok_j18r0)
theorem level19 : RangeOK phase table18 table19 19 0 table18.total :=
  (batch ok_j19r0)
theorem level20 : RangeOK phase table19 table20 20 0 table19.total :=
  (batch ok_j20r0)
theorem level21 : RangeOK phase table20 table21 21 0 table20.total :=
  (batch ok_j21r0)
theorem level22 : RangeOK phase table21 table22 22 0 table21.total :=
  (batch ok_j22r0)
theorem level23 : RangeOK phase table22 table23 23 0 table22.total :=
  (batch ok_j23r0)
theorem level24 : RangeOK phase table23 table24 24 0 table23.total :=
  (batch ok_j24r0)
theorem level25 : RangeOK phase table24 table25 25 0 table24.total :=
  (batch ok_j25r0)
theorem level26 : RangeOK phase table25 table26 26 0 table25.total :=
  (batch ok_j26r0)
theorem level27 : RangeOK phase table26 table27 27 0 table26.total :=
  (batch ok_j27r0)
theorem level28 : RangeOK phase table27 table28 28 0 table27.total :=
  (batch ok_j28r0)
theorem level29 : RangeOK phase table28 table29 29 0 table28.total :=
  (batch ok_j29r0)
theorem level30 : RangeOK phase table29 table30 30 0 table29.total :=
  (batch ok_j30r0)
def tables : List Table := [table0,table1,table2,table3,table4,table5,table6,table7,table8,table9,table10,table11,table12,table13,table14,table15,table16,table17,table18,table19,table20,table21,table22,table23,table24,table25,table26,table27,table28,table29,table30]
theorem complete : AllCharges phase 1 tables :=
  (.next level1 (.next level2 (.next level3 (.next level4 (.next level5 (.next level6 (.next level7 (.next level8 (.next level9 (.next level10 (.next level11 (.next level12 (.next level13 (.next level14 (.next level15 (.next level16 (.next level17 (.next level18 (.next level19 (.next level20 (.next level21 (.next level22 (.next level23 (.next level24 (.next level25 (.next level26 (.next level27 (.next level28 (.next level29 (.next level30 .last))))))))))))))))))))))))))))))
#print axioms complete
#print axioms ok_j30r0
end Rect2
