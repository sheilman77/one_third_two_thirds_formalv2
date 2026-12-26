import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,29,93],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003739016032,[],[[751249224845900000,0,1,2],[182066957481100000,0,5,6],[6673055537340000000,1,7],[4673770040000000,1,0],[4673770040000000,1,1],[4673770040000000,1,2],[4673770040000000,1,3],[4673770040000000,1,4],[4673770040000000,1,5],[4673770040000000,1,6]]⟩
def wire : List Int := (([8,6,-9377992078570,24,0,0,0,670577192762,0,0,1,1,0,670109815758,0,1,0,467377004,2,1,1,670109815758,0,1,0,467377004,3,2,1,669642438754,0,2,2,934754008,1,934754008,5,2,1,669642438754,0,1,1,7513427002467,7,3,1,669175061750] ++ [0,2,5,1402131012,3,1402131012,9,2,1,669642438754,0,1,1,934754008,11,3,1,669175061750,0,2,9,1402131012,3,1402131012,13,3,1,669175061750,0,2,9,7513894379471,5,1402131012,15,4,1,668707684746,0,3,13,1869508016,11,1869508016,7,1869508016,21,3]) ++ ([1,669175061750,0,1,5,1402131012,23,4,1,668707684746,0,2,21,1869508016,7,1869508016,29,4,1,668707684746,0,2,21,1869508016,13,1869508016,31,5,1,668240307742,0,3,29,2336885020,23,2336885020,15,2336885020,39,4,1,668707684746,0,1,7,1869508016,47,5] ++ ([1,668240307742,0,2,39,2336885020,15,2336885020,55,5,1,668240307742,0,2,39,2336885020,23,2336885020,63,6,1,667772930738,0,3,55,2804262024,47,2804262024,31,2804262024,93,5,1,668240307742,0,1,29,1823006459831,95,6,1,667772930738,0,2,93,2804262024,31,1823473836835] ++ [127,7,1,667305553734,0,2,95,3271639028,63,3271639028,221,6,1,934754008,0,1,93,4003833322404,223,7,1,467377004,0,2,221,3271639028,95,4671138876138,255,8,1,0,0,2,223,3739016032,127,5338444429872])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,221,223,255],24,255,-9377992078570,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,670577192762,0,5351530985984,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,221,223,255]⟩] [⟨1,670109815758,0,5351063608980,[(0, 467377004)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,221,223,255]⟩]) (HAppend.hAppend [⟨2,670109815758,0,5351063608980,[(0, 467377004)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,669642438754,0,5350128854972,[(2, 934754008),(1, 934754008)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,669642438754,0,5350128854972,[(1, 7513427002467)],[5,7,13,15,21,23,29,31,39,47,55,63,93,95,127,221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,669175061750,0,5348726723960,[(5, 1402131012),(3, 1402131012)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,669642438754,0,5350128854972,[(1, 934754008)],[9,11,13,15,29,31,47,63,93,95,127,221,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,669175061750,0,5348726723960,[(9, 1402131012),(3, 1402131012)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,669175061750,0,5348726723960,[(9, 7513894379471),(5, 1402131012)],[13,15,29,31,47,63,93,95,127,221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,668707684746,0,5346857215944,[(13, 1869508016),(11, 1869508016),(7, 1869508016)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,669175061750,0,5348726723960,[(5, 1402131012)],[21,23,29,31,55,63,93,95,127,221,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,668707684746,0,5346857215944,[(21, 1869508016),(7, 1869508016)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,668707684746,0,5346857215944,[(21, 1869508016),(13, 1869508016)],[29,31,63,93,95,127,221,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,668240307742,0,5344520330924,[(29, 2336885020),(23, 2336885020),(15, 2336885020)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,668707684746,0,5346857215944,[(7, 1869508016)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,668240307742,0,5344520330924,[(39, 2336885020),(15, 2336885020)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,668240307742,0,5344520330924,[(39, 2336885020),(23, 2336885020)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,667772930738,0,5341716068900,[(55, 2804262024),(47, 2804262024),(31, 2804262024)],[63,127,255]⟩] (List.replicate 29 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,668240307742,0,4010843977464,[(29, 1823006459831)],[93,95,127,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,667772930738,0,4674877892170,[(93, 2804262024),(31, 1823473836835)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,667305553734,0,5338444429872,[(95, 3271639028),(63, 3271639028)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 93 (default : Site)) (HAppend.hAppend [⟨21,934754008,0,7010655060,[(93, 4003833322404)],[221,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨22,467377004,0,3739016032,[(221, 3271639028),(95, 4671138876138)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 3739016032),(127, 5338444429872)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,221,223]⟩
def initial : Sparse.Cells := [(23, 72, 65596488448277),(22, 21, 42770634026959),(21, 3, 11898041166492),(20, 51, -249513330838826),(19, 18, -53217721827101),(18, 3, -113458800720),(17, 33, -196462462602153),(16, 7, -43059393219193),(15, 11, -73030826664774),(14, 3, -20607462677131),(13, 15, -80464783364978),(12, 3, -5582478180213),(11, 4, -22468288737202),(10, 1, -1862695568087),(9, 8, -52449069722863),(8, 2, -3725391136174),(7, 3, -28125563449638),(6, 1, -9376589947558),(5, 3, -20613071201179),(4, 1, -1864097699099),(3, 2, -18753179895116),(2, 1, -9377524701566),(1, 1, -9377524701566),(0, 1, -9377992078570)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,45,[]⟩,⟨3,32,[]⟩,⟨5,3,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,9,[]⟩,⟨11,8,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨221,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R03532

namespace NOTTKernel.R03532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03532

namespace NOTTKernel.R03532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03532

namespace NOTTKernel.R03532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03532

namespace NOTTKernel.R03532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03532

namespace NOTTKernel.R03532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03532

namespace NOTTKernel.R03532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R03532

namespace NOTTKernel.R03532
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,29,93],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03532
