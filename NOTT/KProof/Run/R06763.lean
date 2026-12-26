import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,15,47],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002075610075,[],[[20498207555800000,0,0,1],[173913043478300000,0,2,3],[484741244599700000,0,3,4],[304715506940000000,0,4,5],[1616164899870000000,1,6],[2965157250000000,1,0],[2965157250000000,1,1],[2965157250000000,1,2],[2965157250000000,1,3],[2965157250000000,1,4],[2965157250000000,1,5]]⟩
def wire : List Int := (([7,3,-4642927789424,18,0,0,0,163395584337,0,0,1,1,1,163099068612,0,1,0,296515725,2,1,1,163099068612,0,1,0,205278591283,3,2,1,162802552887,0,2,2,593031450,1,593031450,5,2,1,162802552887,0,1,1,593031450,7,3,1,162506037162] ++ [0,2,5,889547175,3,889547175,11,3,1,162506037162,0,1,3,1740019981958,15,4,1,162209521437,0,2,11,1186062900,7,1186062900,17,2,1,162802552887,0,1,1,4848005477447,19,3,1,162506037162,0,2,17,889547175,3,4848301993172,21,3,1,162506037162,0,2]) ++ ([17,889547175,5,4848301993172,23,4,1,162209521437,0,3,21,1186062900,19,1186062900,7,4848598508897,27,4,1,162209521437,0,2,19,1740316497683,11,1186062900,31,5,1,161913005712,0,3,27,1482578625,23,1482578625,15,1482578625,47,5,1,161913005712,0,1,15,3048637648025,63,6] ++ [1,161616489987,0,2,47,1779094350,31,1779094350,111,6,1,296515725,0,1,47,969698939922,127,7,1,0,0,2,111,2075610075,63,1131315429909]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,47,63,111,127],18,127,-4642927789424,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,163395584337,0,1137542260134,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,47,63,111,127]⟩] [⟨1,163099068612,0,1137245744409,[(0, 296515725)],[1,3,5,7,11,15,17,19,21,23,27,31,47,63,111,127]⟩]) (HAppend.hAppend [⟨2,163099068612,0,1137245744409,[(0, 205278591283)],[2,3,7,11,15,19,23,27,31,47,63,111,127]⟩] [⟨3,162802552887,0,1136652712959,[(2, 593031450),(1, 593031450)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,162802552887,0,1136652712959,[(1, 593031450)],[5,7,15,21,23,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,162506037162,0,1135763165784,[(5, 889547175),(3, 889547175)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,162506037162,0,1135763165784,[(3, 1740019981958)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,162209521437,0,1134577102884,[(11, 1186062900),(7, 1186062900)],[15,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,162802552887,0,1136652712959,[(1, 4848005477447)],[17,19,21,23,27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,162506037162,0,1135763165784,[(17, 889547175),(3, 4848301993172)],[19,23,27,31,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,162506037162,0,1135763165784,[(17, 889547175),(5, 4848301993172)],[21,23,31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,162209521437,0,1134577102884,[(21, 1186062900),(19, 1186062900),(7, 4848598508897)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,162209521437,0,1134577102884,[(19, 1740316497683),(11, 1186062900)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,161913005712,0,1133094524259,[(27, 1482578625),(23, 1482578625),(15, 1482578625)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,161913005712,0,971774549997,[(15, 3048637648025)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,161616489987,0,1131315429909,[(47, 1779094350),(31, 1779094350)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,296515725,0,2075610075,[(47, 969698939922)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 2075610075),(63, 1131315429909)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,47,63,111]⟩
def initial : Sparse.Cells := [(17, 28, 6015948446730),(16, 5, 780094799547),(15, 23, -20794779291099),(14, 5, -4068399900063),(13, 18, -16767298561086),(12, 5, 448040502152),(11, 8, 2069562661700),(10, 2, 412527501846),(9, 3, 823773328327),(8, 1, 205374203748),(7, 5, -19311588140188),(6, 2, -5599054445024),(5, 3, -13718464009664),(4, 1, -4642038242249),(3, 2, -9079094408940),(2, 1, -4437649198141),(1, 1, -4642631273699),(0, 1, -4642927789424)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,80,[77]⟩]
def batchB001 : List Choice := [⟨2,50,[46]⟩,⟨3,28,[24]⟩]
def batchB003 : List Choice := [⟨5,21,[17]⟩,⟨7,12,[8]⟩,⟨11,10,[]⟩,⟨15,6,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R06763

namespace NOTTKernel.R06763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06763

namespace NOTTKernel.R06763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06763

namespace NOTTKernel.R06763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06763

namespace NOTTKernel.R06763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06763

namespace NOTTKernel.R06763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06763

namespace NOTTKernel.R06763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06763

namespace NOTTKernel.R06763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R06763

namespace NOTTKernel.R06763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,15,47],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06763
