import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012989578861,[],[[576150123530800000,0,2,3],[160172556986700000,0,4,5],[8983459209880000,7,2,3],[8400813528490000,7,5,6],[44917296049400000000,25,6,20,157],[18556541230000000,1,0],[18556541230000000,1,1],[18556541230000000,1,2],[18556541230000000,1,3],[18556541230000000,1,4],[18556541230000000,1,5],[18556541230000000,1,6]]⟩
def wire : List Int := (([7,4,-8999591371072,22,0,0,0,911335499847,0,0,1,1,1,1132763724386,0,1,0,-221428224539,2,1,1,909479845724,0,1,0,1855654123,3,2,1,1130908070263,0,2,2,-442856449078,1,3711308246,5,2,1,9278270614,0,1,1,2246970907544,7,3,1,7422616491] ++ [0,2,5,5566962369,3,3370456361316,9,2,1,2029253991251,0,1,1,3968520701578,11,3,1,2236200557379,0,2,9,-620839698384,3,2445623773960,13,3,1,905768537479,0,2,9,3370456361316,5,-2689470800595,15,4,1,1112715103607,0,3,13,-827786264512,11,4493941815088,7,-4421169948464,19,3]) ++ ([1,1129052416140,0,1,3,5566962369,23,4,1,5566962368,0,2,19,4493941815088,7,7422616492,27,4,1,2234344903256,0,2,19,1340331286844,11,7422616492,31,5,1,1110859449484,0,3,27,5617427268860,23,-5526462435580,15,9278270615,47,5,1,61975876385,0,1,15,6855421705977,63,6] ++ ([1,60120222262,0,2,47,11133924738,31,6304435363332,75,4,1,2176080335117,0,1,11,240480889048,79,5,1,1052594881345,0,2,75,5617427268860,15,300601111310,91,5,1,2174224680994,0,2,75,9278270615,27,300601111310,95,6,1,1050739227222,0,3,91,6740912722632,79,11133924738,31,360721333572] ++ [111,6,1,1855654123,0,2,79,7906160933199,47,360721333572,127,7,1,0,0,3,111,12989578861,95,7355174590554,63,420841555834])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,75,79,91,95,111,127],22,127,-8999591371072,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,911335499847,0,3237346745452,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] [⟨1,1132763724386,0,3458774969991,[(0, -221428224539)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend [⟨2,909479845724,0,4133837012316,[(0, 1855654123)],[2,3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend [⟨3,1130908070263,0,4576693461394,[(2, -442856449078),(1, 3711308246)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,9278270614,0,1211804062447,[(1, 2246970907544)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,7422616491,0,1206237100078,[(5, 5566962369),(3, 3370456361316)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2029253991251,0,9277225286585,[(1, 3968520701578)],[9,11,13,15,27,31,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2236200557379,0,11228497004869,[(9, -620839698384),(3, 2445623773960)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,905768537479,0,5906768925269,[(9, 3370456361316),(5, -2689470800595)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1112715103607,0,6734555189781,[(13, -827786264512),(11, 4493941815088),(7, -4421169948464)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,1129052416140,0,5692756298674,[(3, 5566962369)],[19,23,27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,5566962368,0,1198814483586,[(19, 4493941815088),(7, 7422616492)],[23,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2234344903256,0,12342704188026,[(19, 1340331286844),(11, 7422616492)],[27,31,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,1110859449484,0,6725276919166,[(27, 5617427268860),(23, -5526462435580),(15, 9278270615)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,61975876385,0,373710912433,[(15, 6855421705977)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,60120222262,0,420841555834,[(47, 11133924738),(31, 6304435363332)],[63,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,2176080335117,0,12983735784152,[(11, 240480889048)],[75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,1052594881345,0,7366308515292,[(75, 5617427268860),(15, 300601111310)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨18,2174224680994,0,14096087313186,[(75, 9278270615),(27, 300601111310)],[91,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1050739227222,0,7355174590554,[(91, 6740912722632),(79, 11133924738),(31, 360721333572)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1855654123,0,12989578861,[(79, 7906160933199),(47, 360721333572)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 12989578861),(95, 7355174590554),(63, 420841555834)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,75,79,91,95,111]⟩
def initial : Sparse.Cells := [(21, 82, 168484242107883),(20, 19, 42018896638140),(19, 37, -158683656829219),(18, 8, -52971536065729),(17, 11, -51169738038563),(16, 3, -18918548830745),(15, 26, 1818859998421),(14, 8, 3335093742938),(13, 18, -115085141682397),(12, 5, -35583827603379),(11, 5, -28522084505460),(10, 2, -18646766528654),(9, 8, -51508279904878),(8, 2, -11545562021379),(7, 3, -19639991497889),(6, 1, -5252498894033),(5, 3, -18885469456458),(4, 1, -6974048688067),(3, 2, -18657900453392),(2, 1, -8997735716949),(1, 1, -9221019595611),(0, 1, -8999591371072)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,51,[]⟩,⟨2,31,[]⟩]
def batchB002 : List Choice := [⟨3,14,[]⟩]
def hB003P00000_1 : List Nat := [1,2,3,21,22,23,34,37,38,39,43,44,45,46,48,59,60,61,65,68,69,70,71,75,76,77,79,80,88,89,92,95,96]
def hB003P00000_2 : List Nat := [100,101,105,108,109]
def batchB003 : List Choice := [⟨5,113,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨7,10,[7]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00716

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00716

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00716

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00716

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00716

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00716

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 12, 1159821732100001300591368221303442904458438400983866799290937281867551980587580117268995293847204015107342424497056223863092635197909470081147139055173864412361974977690989352990954480372797127368153424364453906185553147127534958323002371347063578843695225213011019113616235440517793813704586686845364833060654733825730176189507515298573770101094227338325235967786107507829557102367791486327160414229)] 8 9523759934648518916978693)]
theorem rootB003 : Sparse.beginGate view 5 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(4503599627370496, 2, 106190051484318598171593792639986201821082295204406838377440243666965)] 1 63),(Sparse.frame 126 [(4503599627370496, 10, 175171031480396832978887295304598879060978417588204330273818020302654126479738278833292859849126903913077900006565246510333081394899119633044006327921413612922506512664611350385282449628700226415547134388057135348772703659711772766926484344600055538426567791689772734486451060019491862192706271349230968501818564978869237286044683573811148898325)] 3 264337439),(Sparse.frame 127 [(1125899906842624, 12, 1159821732100001300591368221303442904458438400983866799290937281867551980587580117268995293847204015107342424497056223863092635197909470081147139055173864412361974977690989352990954480372797127368153424364453906185553147127534958323002371347063578843695225213011019113616235440517793813704586686845364833060654733825730176189507515298573770101094227338325235967786107507829557102367791486327160414229)] 6 2270641311323289613)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 113 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 17 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00716

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R00716

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00716

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB004))
end NOTTKernel.R00716

namespace NOTTKernel.R00716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00716
