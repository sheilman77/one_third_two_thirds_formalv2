import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,23,183],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027776672919,[],[[198782960551700000,3,3,4,3],[63836643798900000,4,5,6],[36869019782470000,7,6,7],[36899882752380000000,1,8],[30862969910000000,1,0],[30862969910000000,1,1],[30862969910000000,1,2],[30862969910000000,1,3],[30862969910000000,1,4],[30862969910000000,1,5],[30862969910000000,1,6],[30862969910000000,1,7]]⟩
def wire : List Int := (([9,5,-36018586488849,32,0,0,0,3714678651162,0,0,1,1,0,3896460507485,0,1,0,-181781856323,2,1,0,3711592354171,0,1,0,3086296991,3,2,0,3893374210494,0,2,2,-363563712646,1,6172593982,5,2,1,3893374210494,0,1,1,6172593982,7,3,1,3936760990189] ++ ([0,2,5,-130160339085,3,-130160339085,9,2,1,1720676451664,0,1,1,4351568111642,11,3,1,1717590154673,0,2,9,9258890973,3,6527352167463,13,3,1,1717590154673,0,2,9,9258890973,5,6527352167463,15,4,1,1760976934368,0,3,13,-173547118780,11,-173547118780,7,8703136223284,23,4] ++ [1,6884356862095,0,1,7,-11790383487624,31,5,1,4708572806274,0,2,23,10878920279105,15,-14737979359530,39,4,1,3248835178524,0,1,7,2751703246660,47,5,1,1073051122703,0,2,39,10878920279105,15,3439629058325,55,5,1,6196431050430,0,2,39,-14737979359530,23,3439629058325,63,6,1,4020646994609])) ++ (([0,3,55,13054704334926,47,-17685575231436,31,4127554869990,87,5,1,2869882461468,0,1,23,20072372003135,95,6,1,694098405647,0,2,87,13054704334926,31,24086846403762,119,6,1,2181956649803,0,2,87,4127554869990,55,24086846403762,127,7,1,6172593982,0,3,119,15230488390747,95,4815480681655,63,28101320804389] ++ [151,5,1,10568172543351,0,1,23,-18419078406280,159,6,1,8392388487530,0,2,151,13054704334926,31,-22102894087536,183,6,1,9880246731686,0,2,151,4127554869990,55,-22102894087536,191,7,1,7704462675865,0,3,183,15230488390747,159,4815480681655,63,-25786709768792,215,6,1,6553698142724,0,2,151,24086846403762]) ++ ([87,-22102894087536,223,7,1,4377914086903,0,3,215,15230488390747,159,28101320804389,95,-25786709768792,247,7,1,5865772331059,0,3,215,4815480681655,183,28101320804389,119,-25786709768792,255,8,1,3689988275238,0,4,247,17406272446568,223,5503406493320,191,32115795205016,127,-29470525450048,439,7,1,6190258456448,0,1,183,25829917926666] ++ [447,8,1,4014474400627,0,2,439,17406272446568,191,29519906201904,503,8,1,2175784055821,0,2,439,32115795205016,247,29519906201904,511,9,1,0,0,3,503,19582056502389,447,36130269605643,255,33209894477142])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,439,447,503,511],32,511,-36018586488849,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3714678651162,0,21600241685884,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,439,447,503,511]⟩] (HAppend.hAppend [⟨1,3896460507485,0,21782023542207,[(0, -181781856323)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,439,447,503,511]⟩] [⟨2,3711592354171,0,23584984994409,[(0, 3086296991)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,439,447,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3893374210494,0,23948548707055,[(2, -363563712646),(1, 6172593982)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,439,447,503,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3893374210494,0,23948548707055,[(1, 6172593982)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,439,447,503,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3936760990189,0,26297879881656,[(5, -130160339085),(3, -130160339085)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,439,447,503,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1720676451664,0,17430455430565,[(1, 4351568111642)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1717590154673,0,17421196539592,[(9, 9258890973),(3, 6527352167463)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1717590154673,0,17421196539592,[(9, 9258890973),(5, 6527352167463)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1760976934368,0,17594743658372,[(13, -173547118780),(11, -173547118780),(7, 8703136223284)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6884356862095,0,41681926046810,[(7, -11790383487624)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255,439,447,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4708572806274,0,32641696112511,[(23, 10878920279105),(15, -14737979359530)],[31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3248835178524,0,25034034879152,[(7, 2751703246660)],[39,47,55,63,119,127,183,191,247,255,439,447,503,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1073051122703,0,14155114600047,[(39, 10878920279105),(15, 3439629058325)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6196431050430,0,43056703821603,[(39, -14737979359530),(23, 3439629058325)],[55,63,119,127,183,191,247,255,439,447,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4020646994609,0,31840689831483,[(55, 13054704334926),(47, -17685575231436),(31, 4127554869990)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,2869882461468,0,21609554043675,[(23, 20072372003135)],[87,95,119,127,215,223,247,255,503,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,694098405647,0,8554849708749,[(87, 13054704334926),(31, 24086846403762)],[95,127,223,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,2181956649803,0,18969857417841,[(87, 4127554869990),(55, 24086846403762)],[119,127,247,255,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6172593982,0,3739369027094,[(119, 15230488390747),(95, 4815480681655),(63, 28101320804389)],[127,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,10568172543351,0,78004289789710,[(23, -18419078406280)],[151,159,183,191,215,223,247,255,439,447,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,8392388487530,0,66814621774851,[(151, 13054704334926),(31, -22102894087536)],[159,191,223,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,9880246731686,0,77203283508682,[(151, 4127554869990),(55, -22102894087536)],[183,191,247,255,439,447,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,7704462675865,0,65325689682158,[(183, 15230488390747),(159, 4815480681655),(63, -25786709768792)],[191,255,447,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,6553698142724,0,53917443385948,[(151, 24086846403762),(87, -22102894087536)],[215,223,247,255,503,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4377914086903,0,38713300970462,[(215, 15230488390747),(159, 28101320804389),(95, -25786709768792)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,5865772331059,0,49101962704293,[(215, 4815480681655),(183, 28101320804389),(119, -25786709768792)],[247,255,503,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3689988275238,0,33209894477142,[(247, 17406272446568),(223, 5503406493320),(191, 32115795205016),(127, -29470525450048)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 183 (default : Site)) [⟨28,6190258456448,0,51697851707405,[(183, 25829917926666)],[439,447,503,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,4014474400627,0,36130269605643,[(439, 17406272446568),(191, 29519906201904)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨30,2175784055821,0,19582056502389,[(439, 32115795205016),(247, 29519906201904)],[503,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(503, 19582056502389),(447, 36130269605643),(255, 33209894477142)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,439,447,503]⟩
def initial : Sparse.Cells := [(31, 253, 733507732973370),(30, 33, -403864050905255),(29, 60, -1786166388352445),(28, 9, -366878725155888),(27, 160, -5204068985029067),(26, 24, -1034505231440207),(25, 34, -1271459354414818),(24, 6, -278146436034779),(23, 51, -3081459331512773),(22, 9, -599347986495882),(21, 14, -870330949927701),(20, 3, -199786322105851),(19, 51, -556420184655149),(18, 9, -206735192319849),(17, 14, -246769453295178),(16, 3, -84311970877606),(15, 28, -1094243646622907),(14, 6, -279326964474785),(13, 11, -277529778318040),(12, 3, -100902826684159),(11, 11, -466576905863732),(10, 3, -144529086887011),(9, 8, -236780744937796),(8, 2, -61506384926284),(7, 3, -91358096663325),(6, 1, -31848800233530),(5, 3, -109157936424139),(4, 1, -36194195751190),(3, 2, -72573259655694),(2, 1, -36015500191858),(1, 1, -36200368345172),(0, 1, -36018586488849)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,58,[]⟩]
def batchB001 : List Choice := [⟨7,37,[]⟩]
def batchB002 : List Choice := [⟨9,114,[]⟩]
def batchB003 : List Choice := [⟨11,37,[]⟩,⟨13,37,[]⟩]
def batchB005 : List Choice := [⟨15,27,[]⟩,⟨23,14,[]⟩,⟨31,10,[]⟩,⟨39,9,[]⟩,⟨47,8,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,10,[]⟩]
def batchB013 : List Choice := [⟨95,4,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩,⟨255,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨503,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB013)))⟩
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(72057594037927936, 15, 2102153017509376405680947972071678548063499349530494595867660194960943788214465331023355229348680006359411617037965711993090533569558466589604753396793945685066321182692706759074134136531248984364307053548709111660122721923007134902802332279446388638554866803077642758927124606311525682377060448867078265611366422335703831911870335502137063310098409460816160353305211215256134364599000728156337320316831153575839603746579956968741574651889450262705492680489693925998500299244553178233849251644701121201701681039716903262095510817212333949453734603178015)] 9 39318956891692152970866087945)]
theorem rootB002 : Sparse.beginGate view 9 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(72057594037927936, 15, 2102153017509376405680947972071678548063499349530494595867660194960943788214465331023355229348680006359411617037965711993090533569558466589604753396793945685066321182692706759074134136531248984364307053548709111660122721923007134902802332279446388638554866803077642758927124606311525682377060448867078265611366422335703831911870335502137063310098409460816160353305211215256134364599000728156337320316831153575839603746579956968741574651889450262705492680489693925998500299244553178233849251644701121201701681039716903262095510817212333949453734603178015)] 5 2235023935764511)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 114 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 18 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB013)))
end NOTTKernel.R01735

namespace NOTTKernel.R01735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,23,183],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01735
