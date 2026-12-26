import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002617916105,[],[[393002546345800000,0,2,3],[542883366423700000,0,3,4],[8717110771100000,0,5,6],[1058341761000000,4,5,6],[27169317349200000000,25,6,20,157],[3739880150000000,1,0],[3739880150000000,1,1],[3739880150000000,1,2],[3739880150000000,1,3],[3739880150000000,1,4],[3739880150000000,1,5],[3739880150000000,1,6]]⟩
def wire : List Int := (([7,4,-7427639262597,22,0,0,0,546004263087,0,0,1,1,1,545630275072,0,1,0,373988015,2,1,1,545630275072,0,1,0,373988015,3,2,1,545256287057,0,2,2,747976030,1,747976030,5,2,1,545256287057,0,1,1,747976030,7,3,1,545652771845] ++ [0,2,5,-1189454364,3,-1189454364,9,2,1,545256287057,0,1,1,3930773439488,11,3,1,544882299042,0,2,9,1121964045,3,3931147427503,13,3,1,544882299042,0,2,9,1121964045,5,1121964045,15,4,1,545278783830,0,3,13,-1585939152,11,-1585939152,7,1495952060,19,3]) ++ ([1,544882299042,0,1,3,5429955628282,23,4,1,546049256633,0,2,19,-4667830364,7,5427247725085,27,4,1,544508311027,0,2,19,3931521415518,11,1495952060,31,5,1,545675268618,0,3,27,-5834787955,23,1869940075,15,-1982423940,39,4,1,533924893418,0,1,7,46911513708,47,5] ++ ([1,533550905403,0,2,39,1869940075,15,58639392135,55,5,1,534321378206,0,2,39,5426851240297,23,58639392135,63,6,1,533947390191,0,3,55,2243928090,47,-2378908728,31,70367270562,87,5,1,12101866442,0,1,23,2756908058666,95,6,1,11727878427,0,2,87,2243928090,31,3290855448857] ++ [119,6,1,373988015,0,2,87,70367270562,55,3203684341146,127,7,1,0,0,3,119,2617916105,95,82095148989,63,3737631731337])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127],22,127,-7427639262597,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,546004263087,0,3371626162844,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] [⟨1,545630275072,0,3371252174829,[(0, 373988015)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,545630275072,0,3372022647632,[(0, 373988015)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨3,545256287057,0,3371274671602,[(2, 747976030),(1, 747976030)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,545256287057,0,3370504198799,[(1, 747976030)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,545652771845,0,3372464125966,[(5, -1189454364),(3, -1189454364)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,545256287057,0,3369733725996,[(1, 3930773439488)],[9,11,13,15,27,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,544882299042,0,3368611761951,[(9, 1121964045),(3, 3931147427503)],[11,15,27,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,544882299042,0,3369382234754,[(9, 1121964045),(5, 1121964045)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,545278783830,0,3370968173906,[(13, -1585939152),(11, -1585939152),(7, 1495952060)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,544882299042,0,2825225414969,[(3, 5429955628282)],[19,23,27,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,546049256633,0,2829893245333,[(19, -4667830364),(7, 5427247725085)],[23,31,55,63,87,95,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,544508311027,0,3367115809891,[(19, 3931521415518),(11, 1495952060)],[27,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,545675268618,0,3372950597846,[(27, -5834787955),(23, 1869940075),(15, -1982423940)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,533924893418,0,3737122762684,[(7, 46911513708)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,533550905403,0,3735252822609,[(39, 1869940075),(15, 58639392135)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,534321378206,0,3206302257251,[(39, 5426851240297),(23, 58639392135)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,533947390191,0,3737631731337,[(55, 2243928090),(47, -2378908728),(31, 70367270562)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,12101866442,0,72985186667,[(23, 2756908058666)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,11727878427,0,82095148989,[(87, 2243928090),(31, 3290855448857)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,373988015,0,2617916105,[(87, 70367270562),(55, 3203684341146)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 2617916105),(95, 82095148989),(63, 3737631731337)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(21, 73, 17066969196047),(20, 13, 14189544169728),(19, 23, 2682663029262),(18, 5, 3780704208569),(17, 37, -140019833398524),(16, 8, -15572471120819),(15, 11, -65361097677350),(14, 3, -22142385717624),(13, 18, -60344658899183),(12, 5, -6611702266471),(11, 5, -10003836084761),(10, 2, -3993123340540),(9, 8, -43693436917031),(8, 2, -10920765205556),(7, 3, -10486109613147),(6, 1, -3496491835094),(5, 3, -22283120258748),(4, 1, -7426517298552),(3, 2, -14853034597104),(2, 1, -7427265274582),(1, 1, -7427265274582),(0, 1, -7427639262597)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,51,[]⟩,⟨2,26,[]⟩]
def batchB002 : List Choice := [⟨3,18,[]⟩,⟨5,31,[13,14,22]⟩,⟨7,10,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,12,[1,6]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def batchB013 : List Choice := [⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB013))⟩
end NOTTKernel.R00685

namespace NOTTKernel.R00685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00685

namespace NOTTKernel.R00685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00685

namespace NOTTKernel.R00685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00685

namespace NOTTKernel.R00685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00685

namespace NOTTKernel.R00685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00685

namespace NOTTKernel.R00685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00685

namespace NOTTKernel.R00685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB013))
end NOTTKernel.R00685

namespace NOTTKernel.R00685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00685
