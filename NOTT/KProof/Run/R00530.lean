import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003692719764,[],[[181461935677400000,0,2,3],[405474028057600000,0,3,4],[359037616025500000,0,4,5],[2701321011970000,7,2,3],[13506605059850000000,25,6,20,157],[5275313950000000,1,0],[5275313950000000,1,1],[5275313950000000,1,2],[5275313950000000,1,3],[5275313950000000,1,4],[5275313950000000,1,5],[5275313950000000,1,6]]⟩
def wire : List Int := (([7,4,-5207049308488,20,0,0,0,273824820961,0,0,1,1,1,340438623319,0,1,0,-66613802358,2,1,1,273297289566,0,1,0,527531395,3,2,1,339911091924,0,2,2,-133227604716,1,1055062790,5,2,1,2637656975,0,1,1,675601932688,7,3,1,2110125580] ++ [0,2,5,1582594185,3,1013402899032,9,2,1,610043193121,0,1,1,1275410217170,11,3,1,609515661726,0,2,9,1582594185,3,1005805647368,13,3,1,272242226777,0,2,9,1013402899032,5,-808813709406,15,4,1,271714695382,0,3,13,2110125580,11,1351203865376,7,-1078418279208,18,2]) ++ ([1,272769758171,0,1,2,4055795343366,19,3,1,339383560529,0,2,18,-199841407074,3,4056322874761,23,4,1,1582594185,0,2,19,1351203865376,7,4056850406156,27,4,1,608988130331,0,2,19,736201077566,11,2110125580,31,5,1,271187163987,0,3,27,1689004831720,23,-1348022849010,15,2637656975] ++ [39,4,1,1582594185,0,1,7,3592486285835,47,5,1,271187163987,0,2,39,-1348022849010,15,3593013817230,55,5,1,1055062790,0,2,39,4057377937551,23,2637656975,63,6,1,270659632592,0,3,55,-1617627418812,47,3165188370,31,3165188370,127,7,1,0,0,1,63,1894617428144]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,127],20,127,-5207049308488,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,273824820961,0,1432572718796,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,127]⟩] [⟨1,340438623319,0,1499186521154,[(0, -66613802358)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,127]⟩]) (HAppend.hAppend [⟨2,273297289566,0,1702177288597,[(0, 527531395)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,127]⟩] [⟨3,339911091924,0,1835404893313,[(2, -133227604716),(1, 1055062790)],[3,7,11,15,19,23,27,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2637656975,0,823584588466,[(1, 675601932688)],[5,7,13,15,23,31,39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2110125580,0,822001994281,[(5, 1582594185),(3, 1013402899032)],[7,15,23,31,39,47,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,610043193121,0,2915933298101,[(1, 1275410217170)],[9,11,13,15,27,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,609515661726,0,3251624138865,[(9, 1582594185),(3, 1005805647368)],[11,15,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,272242226777,0,1902530399069,[(9, 1013402899032),(5, -808813709406)],[13,15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,271714695382,0,1900420273489,[(13, 2110125580),(11, 1351203865376),(7, -1078418279208)],[15,31,47,63,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,272769758171,0,1430990124609,[(2, 4055795343366)],[18,19,23,27,31,55,63,127]⟩] [⟨11,339383560529,0,1630831531683,[(18, -199841407074),(3, 4056322874761)],[19,23,27,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1582594185,0,279627666307,[(19, 1351203865376),(7, 4056850406156)],[23,31,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,608988130331,0,3586787448234,[(19, 736201077566),(11, 2110125580)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,271187163987,0,1897782616514,[(27, 1689004831720),(23, -1348022849010),(15, 2637656975)],[31,63,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1582594185,0,549759767504,[(7, 3592486285835)],[39,47,55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,271187163987,0,1897782616514,[(39, -1348022849010),(15, 3593013817230)],[47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1055062790,0,276990009332,[(39, 4057377937551),(23, 2637656975)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,270659632592,0,1894617428144,[(55, -1617627418812),(47, 3165188370),(31, 3165188370)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(63, 1894617428144)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63]⟩
def initial : Sparse.Cells := [(19, 40, 12923778139911),(18, 40, -62860918985849),(17, 9, 8975241473912),(16, 11, -11053123890397),(15, 3, -2404571358269),(14, 20, -46322510639526),(13, 6, -14232762346326),(12, 6, -808146922322),(11, 3, -3850279521144),(10, 1, -1150726433727),(9, 8, -33348594522938),(8, 2, -8391724882208),(7, 3, -12597416434620),(6, 1, -3998252893676),(5, 3, -13182030215774),(4, 1, -4598061178158),(3, 2, -10612357429865),(2, 1, -5206521777093),(1, 1, -5273663110846),(0, 1, -5207049308488)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,94,[]⟩]
def batchB001 : List Choice := [⟨2,35,[]⟩,⟨3,22,[]⟩]
def batchB003 : List Choice := [⟨5,51,[]⟩,⟨7,14,[]⟩,⟨9,11,[]⟩,⟨11,6,[]⟩,⟨13,8,[]⟩]
def batchB008 : List Choice := [⟨15,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,2,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R00530

namespace NOTTKernel.R00530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00530

namespace NOTTKernel.R00530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00530

namespace NOTTKernel.R00530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00530

namespace NOTTKernel.R00530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00530

namespace NOTTKernel.R00530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00530

namespace NOTTKernel.R00530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00530

namespace NOTTKernel.R00530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00530

namespace NOTTKernel.R00530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R00530

namespace NOTTKernel.R00530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00530
