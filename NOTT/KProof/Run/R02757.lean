import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,13,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002316027096,[],[[716386537487000000,0,2,3],[132926875615600000,0,4,5],[108551722396900000,0,5,6],[4216381483920000000,1,7],[2895033870000000,1,0],[2895033870000000,1,1],[2895033870000000,1,2],[2895033870000000,1,3],[2895033870000000,1,4],[2895033870000000,1,5],[2895033870000000,1,6]]⟩
def wire : List Int := (([8,2,-7153791203194,24,0,0,0,423664672101,0,0,1,1,0,423375168714,0,1,0,289503387,2,1,1,423375168714,0,1,0,289503387,3,2,1,423085665327,0,2,2,579006774,1,579006774,5,2,1,423085665327,0,1,1,579006774,7,3,1,422796161940] ++ [0,2,5,868510161,3,868510161,9,2,1,423085665327,0,1,1,7164444381644,11,3,1,422796161940,0,2,9,868510161,3,7164733885031,13,3,1,422796161940,0,2,9,868510161,5,868510161,15,4,1,422506658553,0,3,13,1158013548,11,1158013548,7,1158013548,19,3]) ++ ([1,422796161940,0,1,3,868510161,23,4,1,422506658553,0,2,19,1158013548,7,1158013548,27,4,1,422506658553,0,2,19,7165023388418,11,1158013548,31,5,1,422217155166,0,3,27,1447516935,23,1447516935,15,1447516935,39,4,1,422506658553,0,1,7,1330426769704,47,5] ++ ([1,422217155166,0,2,39,1447516935,15,1330716273091,55,5,1,422217155166,0,2,39,1447516935,23,1447516935,63,6,1,421927651779,0,3,55,1737020322,47,1737020322,31,1737020322,77,4,1,422506658553,0,1,13,1086675237517,79,5,1,422217155166,0,2,77,1447516935,15,1086964740904] ++ [95,6,1,421927651779,0,2,79,1737020322,31,1087254244291,111,6,1,421927651779,0,2,79,1331005776478,47,1737020322,127,7,1,421638148392,0,3,111,2026523709,95,2026523709,63,2026523709,255,8,1,0,0,1,127,3373105187136])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,255],24,255,-7153791203194,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,423664672101,0,3381211281972,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,255]⟩] [⟨1,423375168714,0,3380921778585,[(0, 289503387)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,423375168714,0,3380921778585,[(0, 289503387)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,423085665327,0,3380342771811,[(2, 579006774),(1, 579006774)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,423085665327,0,3380342771811,[(1, 579006774)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,422796161940,0,3379474261650,[(5, 868510161),(3, 868510161)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,423085665327,0,3380342771811,[(1, 7164444381644)],[9,11,13,15,27,31,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,422796161940,0,3379474261650,[(9, 868510161),(3, 7164733885031)],[11,15,27,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,422796161940,0,3379474261650,[(9, 868510161),(5, 868510161)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,422506658553,0,3378316248102,[(13, 1158013548),(11, 1158013548),(7, 1158013548)],[15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,422796161940,0,3379474261650,[(3, 868510161)],[19,23,27,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,422506658553,0,3378316248102,[(19, 1158013548),(7, 1158013548)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,422506658553,0,3378316248102,[(19, 7165023388418),(11, 1158013548)],[27,31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,422217155166,0,3376868731167,[(27, 1447516935),(23, 1447516935),(15, 1447516935)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,422506658553,0,3378316248102,[(7, 1330426769704)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,422217155166,0,3376868731167,[(39, 1447516935),(15, 1330716273091)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,422217155166,0,3376868731167,[(39, 1447516935),(23, 1447516935)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,421927651779,0,3375131710845,[(55, 1737020322),(47, 1737020322),(31, 1737020322)],[63,127,255]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,422506658553,0,3378316248102,[(13, 1086675237517)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,422217155166,0,3376868731167,[(77, 1447516935),(15, 1086964740904)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,421927651779,0,3375131710845,[(79, 1737020322),(31, 1087254244291)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,421927651779,0,3375131710845,[(79, 1331005776478),(47, 1737020322)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,421638148392,0,3373105187136,[(111, 2026523709),(95, 2026523709),(63, 2026523709)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(127, 3373105187136)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127]⟩
def initial : Sparse.Cells := [(23, 86, 21231341246510),(22, 86, -268855704847186),(21, 21, -46857339780611),(20, 28, -69447328178564),(19, 10, -24819987409850),(18, 2, -4966892515840),(17, 37, -152725317926985),(16, 8, -53207782950644),(15, 11, -35366517359083),(14, 3, -17464882239504),(13, 18, -64215287369172),(12, 5, 64846027730),(11, 5, -35754480846620),(10, 2, -14304108365744),(9, 8, -28551707855112),(8, 2, -7140242990874),(7, 3, 35433575994),(6, 1, 10942681837),(5, 3, -21456162548616),(4, 1, -7152922693033),(3, 2, -14305845386066),(2, 1, -7153501699807),(1, 1, -7153501699807),(0, 1, -7153791203194)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,82,[]⟩]
def batchB001 : List Choice := [⟨3,52,[]⟩]
def batchB002 : List Choice := [⟨5,58,[]⟩,⟨7,26,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨19,15,[]⟩,⟨23,10,[]⟩,⟨27,0,[]⟩,⟨31,2,[]⟩,⟨39,8,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R02757

namespace NOTTKernel.R02757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02757

namespace NOTTKernel.R02757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02757

namespace NOTTKernel.R02757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02757

namespace NOTTKernel.R02757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02757

namespace NOTTKernel.R02757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02757

namespace NOTTKernel.R02757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02757

namespace NOTTKernel.R02757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02757

namespace NOTTKernel.R02757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB008))
end NOTTKernel.R02757

namespace NOTTKernel.R02757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,13,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02757
