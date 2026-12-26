import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[89261463010400000,0,7,8],[45536926849480000,8,7,8],[45536926849480000000,25,8,100,943],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,1,-31713426508172,23,0,0,0,4644601775857,0,0,1,1,1,4634500765756,0,1,0,10101010101,2,1,1,4634500765756,0,1,0,10101010101,3,2,1,4624399755655,0,2,2,20202020202,1,20202020202,5,2,1,4624399755655,0,1,1,20202020202,7,3,1,4614298745554] ++ [0,2,5,30303030303,3,30303030303,15,4,1,4604197735453,0,1,7,40404040404,23,4,1,4604197735453,0,1,7,40404040404,31,5,1,4594096725352,0,2,23,50505050505,15,50505050505,47,5,1,4594096725352,0,1,15,50505050505,63,6,1,4583995715251,0,2,47,60606060606]) ++ ([31,60606060606,127,7,1,4573894705150,0,1,63,70707070707,255,8,1,10101010101,0,1,127,36510349560392,258,2,1,4624399755655,0,1,2,912816650306,259,3,1,4614298745554,0,2,258,30303030303,3,922917660407,263,4,1,4604197735453,0,2,259,40404040404,7,933018670508,271,5] ++ ([1,4594096725352,0,2,263,50505050505,15,943119680609,279,5,1,4594096725352,0,2,263,50505050505,23,943119680609,287,6,1,4583995715251,0,3,279,60606060606,271,60606060606,31,953220690710,303,6,1,4583995715251,0,2,271,60606060606,47,953220690710,319,7,1,4573894705150,0,3,303,70707070707] ++ [287,70707070707,63,963321700811,383,8,1,4563793695049,0,2,319,80808080808,127,973422710912,511,9,1,0,0,2,383,41074143255441,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,258,259,263,271,279,287,303,319,383,511],23,511,-31713426508172,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4644601775857,0,36884086934129,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,258,259,263,271,279,287,303,319,383,511]⟩] [⟨1,4634500765756,0,36873985924028,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,127,255,259,263,271,279,287,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,4634500765756,0,36873985924028,[(0, 10101010101)],[2,3,7,15,23,31,47,63,127,255,258,259,263,271,279,287,303,319,383,511]⟩] (HAppend.hAppend [⟨3,4624399755655,0,36853783903826,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,127,255,259,263,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4624399755655,0,36853783903826,[(1, 20202020202)],[5,7,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4614298745554,0,36823480873523,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4604197735453,0,36783076833119,[(7, 40404040404)],[15,31,47,63,127,255,271,287,303,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4604197735453,0,36783076833119,[(7, 40404040404)],[23,31,63,127,255,279,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4594096725352,0,36732571782614,[(23, 50505050505),(15, 50505050505)],[31,63,127,255,287,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4594096725352,0,36732571782614,[(15, 50505050505)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,4583995715251,0,36671965722008,[(47, 60606060606),(31, 60606060606)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,4573894705150,0,36601258651301,[(63, 70707070707)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,10101010101,0,90909090909,[(127, 36510349560392)],[255,511]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨13,4624399755655,0,41407476588774,[(2, 912816650306)],[258,259,263,271,279,287,303,319,383,511]⟩] [⟨14,4614298745554,0,41377173558471,[(258, 30303030303),(3, 922917660407)],[259,263,271,279,287,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4604197735453,0,41336769518067,[(259, 40404040404),(7, 933018670508)],[263,271,279,287,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4594096725352,0,41286264467562,[(263, 50505050505),(15, 943119680609)],[271,287,303,319,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4594096725352,0,41286264467562,[(263, 50505050505),(23, 943119680609)],[279,287,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,4583995715251,0,41225658406956,[(279, 60606060606),(271, 60606060606),(31, 953220690710)],[287,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4583995715251,0,41225658406956,[(271, 60606060606),(47, 953220690710)],[303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4573894705150,0,41154951336249,[(303, 70707070707),(287, 70707070707),(63, 963321700811)],[319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,4563793695049,0,41074143255441,[(319, 80808080808),(127, 973422710912)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 41074143255441),(255, 90909090909)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,255,258,259,263,271,279,287,303,319,383]⟩
def initial : Sparse.Cells := [(22, 63, 619852201848099),(21, 54, -1644687477779328),(20, 45, -1374209261785800),(19, 12, -367304287991364),(18, 24, -734608575982728),(17, 9, -276023670538977),(16, 9, -276023670538977),(15, 6, -184318810662348),(14, 3, -92280617452386),(13, 1, -30790508847765),(12, 9, 45717762015432),(11, 9, -282875384028096),(10, 9, -283511747664459),(9, 3, -94685734069971),(8, 6, -189371468139942),(7, 3, -94837249221486),(6, 3, -94837249221486),(5, 3, -94958461342698),(4, 1, -31683123477869),(3, 2, -63366246955738),(2, 1, -31703325498071),(1, 1, -31703325498071),(0, 1, -31713426508172)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07853

namespace NOTTKernel.R07853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07853

namespace NOTTKernel.R07853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07853

namespace NOTTKernel.R07853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07853

namespace NOTTKernel.R07853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07853

namespace NOTTKernel.R07853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07853

namespace NOTTKernel.R07853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07853
