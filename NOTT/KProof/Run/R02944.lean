import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,23,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002985932071,[],[[347007694303500000,0,2,3],[476488340812100000,0,3,4],[143628433330100000,0,6,7],[1084453786420000000,1,6],[2210564199180000000,1,7],[3732415090000000,1,0],[3732415090000000,1,1],[3732415090000000,1,2],[3732415090000000,1,3],[3732415090000000,1,4],[3732415090000000,1,5]]⟩
def wire : List Int := (([8,2,-6213869539489,26,0,0,0,331741247614,0,0,1,1,0,331368006105,0,1,0,373241509,2,1,1,331368006105,0,1,0,373241509,3,2,1,330994764596,0,2,2,746483018,1,746483018,5,2,1,330994764596,0,1,1,746483018,7,3,1,330621523087] ++ ([0,2,5,1119724527,3,1119724527,9,2,1,330994764596,0,1,1,3470823426053,11,3,1,330621523087,0,2,9,1119724527,3,3471196667562,13,3,1,330621523087,0,2,9,1119724527,5,1119724527,15,4,1,330248281578,0,3,13,1492966036,11,1492966036,7,1492966036,19,3] ++ [1,330621523087,0,1,3,4766003132648,23,4,1,330248281578,0,2,19,1492966036,7,4766376374157,27,4,1,330248281578,0,2,19,3471569909071,11,1492966036,31,5,1,329875040069,0,3,27,1866207545,23,1866207545,15,1866207545,39,4,1,330248281578,0,1,7,1492966036,47,5])) ++ ([1,329875040069,0,2,39,1866207545,15,1866207545,55,5,1,329875040069,0,2,39,4766749615666,23,1866207545,63,6,1,329501798560,0,3,55,2239449054,47,2239449054,31,2239449054,87,5,1,221802902936,0,1,23,542226893210,95,6,1,221429661427,0,2,87,2239449054,31,650672271852] ++ ([119,6,1,221429661427,0,2,87,2239449054,55,650672271852,127,7,1,221056419918,0,3,119,2612690563,95,2612690563,63,759117650494,159,6,1,108818620151,0,1,31,2762622852809,191,7,1,108445378642,0,2,159,2612690563,63,2983679272727,223,7,1,373241509,0,2,159,759117650494] ++ [95,1547394939426,255,8,1,0,0,3,223,2985932072,191,867563029136,127,1768451359344])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,159,191,223,255],26,255,-6213869539489,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,331741247614,0,2206651765985,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩] (HAppend.hAppend [⟨1,331368006105,0,2206278524476,[(0, 373241509)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩] [⟨2,331368006105,0,2206278524476,[(0, 373241509)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩])) (HAppend.hAppend [⟨3,330994764596,0,2205532041458,[(2, 746483018),(1, 746483018)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,330994764596,0,2205532041458,[(1, 746483018)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,330621523087,0,2204412316931,[(5, 1119724527),(3, 1119724527)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,330994764596,0,2205532041458,[(1, 3470823426053)],[9,11,13,15,27,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,330621523087,0,2204412316931,[(9, 1119724527),(3, 3471196667562)],[11,15,27,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,330621523087,0,2204412316931,[(9, 1119724527),(5, 1119724527)],[13,15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,330248281578,0,2202919350895,[(13, 1492966036),(11, 1492966036),(7, 1492966036)],[15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,330621523087,0,2096340179798,[(3, 4766003132648)],[19,23,27,31,55,63,87,95,119,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,330248281578,0,2094847213762,[(19, 1492966036),(7, 4766376374157)],[23,31,55,63,87,95,119,127,159,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,330248281578,0,2202919350895,[(19, 3471569909071),(11, 1492966036)],[27,31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,329875040069,0,2201053143350,[(27, 1866207545),(23, 1866207545),(15, 1866207545)],[31,63,95,127,159,191,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,330248281578,0,2531674666437,[(7, 1492966036)],[39,47,55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,329875040069,0,2529808458892,[(39, 1866207545),(15, 1866207545)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,329875040069,0,2421736321759,[(39, 4766749615666),(23, 1866207545)],[55,63,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,329501798560,0,2527569009838,[(55, 2239449054),(47, 2239449054),(31, 2239449054)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,221802902936,0,1552620320552,[(23, 542226893210)],[87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,221429661427,0,1550380871498,[(87, 2239449054),(31, 650672271852)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,221429661427,0,1771064049907,[(87, 2239449054),(55, 650672271852)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,221056419918,0,1768451359344,[(119, 2612690563),(95, 2612690563),(63, 759117650494)],[127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,108818620151,0,762103582566,[(31, 2762622852809)],[159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,108445378642,0,867563029136,[(159, 2612690563),(63, 2983679272727)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,373241509,0,2985932072,[(159, 759117650494),(95, 1547394939426)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 2985932072),(191, 867563029136),(127, 1768451359344)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,159,191,223]⟩
def initial : Sparse.Cells := [(25, 169, 53105377305851),(24, 41, 11861576371098),(23, 55, -32540214945),(22, 18, 2563211191352),(21, 73, -135658997899846),(20, 13, -10845658765118),(19, 23, -39955836135944),(18, 5, -4515134115340),(17, 37, -113038912927330),(16, 8, -11547100069864),(15, 11, -54410672313254),(14, 3, -18630411373197),(13, 18, -47164000159210),(12, 5, -4170534090578),(11, 5, -7226268581390),(10, 2, -2893493364628),(9, 8, -35800789223052),(8, 2, -8953183237835),(7, 3, -8224659442200),(6, 1, -2742672871927),(5, 3, -18634890271305),(4, 1, -6212749814962),(3, 2, -12425499629924),(2, 1, -6213496297980),(1, 1, -6213496297980),(0, 1, -6213869539489)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,76,[]⟩]
def batchB001 : List Choice := [⟨3,49,[]⟩]
def hB002P00000_1 : List Nat := [48,49,50,63,66,74,80,83,84,89,95]
def hB002P00000_2 : List Nat := [106,109,110,120,128]
def batchB002 : List Choice := [⟨5,143,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,36,[14]⟩,⟨9,29,[]⟩,⟨11,14,[]⟩]
def batchB006 : List Choice := [⟨13,59,[1,2,12,15,20,26,29,31,42,45,55,58]⟩,⟨15,21,[1,9,18,20]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,3,[]⟩]
def batchB012 : List Choice := [⟨39,8,[]⟩,⟨47,6,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB012)))⟩
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 10304296135572814105246817147753861188099622521075129642713733759759596471731731317793814823785126086917378356485644224195911620691766576335071979498145132253852043205961040354785529367596055381732042931859188054580922382264061484759559946059876193075921511711424612299450582616796094304384834230848293144301201960731532776709414162740884896861006079489979095811263798372203216027808146550775261957399444588991503035296867071146139533521527808575213774021174234724049898087817581979584697766912907415637022132106957735052658110447922833609831206953282961774609643470236959718278580297480557813590446282469191705)] 12 252666291603829836400043614576301848581)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 10, 260367600554484661288047880483644205696264846905367981020551719704192559045749833138173554328597757317608598261415462064930856759737623412248077469504230811716585648238589952707345403637102841682235914296721213852537513646419638244027693817320935924678475287987773202669237111278798030023475091861085931662218446003632037857834217082210727950131564569)] 1 127),(Sparse.frame 126 [(4503599627370496, 11, 3718378302387050234398416131422590893885099222884125138401040761354899402852988267241286565657009200151057135268140240755419138107766984181290813309159733986390234524943286964420393978972857303225288292648383331880380062960711343645424941038676230291134701591759458406594852756261242185423891740884001310154605967351188531736799154827994797301578660421152351719732858647074181145)] 5 2235023935764511),(Sparse.frame 127 [(2251799813685248, 18, 10304296135572814105246817147753861188099622521075129642713733759759596471731731317793814823785126086917378356485644224195911620691766576335071979498145132253852043205961040354785529367596055381732042931859188054580922382264061484759559946059876193075921511711424612299450582616796094304384834230848293144301201960731532776709414162740884896861006079489979095811263798372203216027808146550775261957399444588991503035296867071146139533521527808575213774021174234724049898087817581979584697766912907415637022132106957735052658110447922833609831206953282961774609643470236959718278580297480557813590446282469191705)] 9 29414227651878008199860762639)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 143 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 47 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB012)))
end NOTTKernel.R02944

namespace NOTTKernel.R02944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,23,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02944
