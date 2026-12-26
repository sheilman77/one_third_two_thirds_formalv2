import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002994074818,[],[[319247603932500000,0,2,3],[306409907715300000,0,3,4],[358853397965100000,0,4,5],[1553186288450000000,1,6],[4277249740000000,1,0],[4277249740000000,1,1],[4277249740000000,1,2],[4277249740000000,1,3],[4277249740000000,1,4],[4277249740000000,1,5]]⟩
def wire : List Int := (([7,2,-4596249112768,21,0,0,0,157884978689,0,0,1,1,0,157457253715,0,1,0,427724974,2,1,1,157457253715,0,1,0,427724974,3,2,1,157029528741,0,2,2,855449948,1,855449948,5,2,1,157029528741,0,1,1,855449948,7,3,1,156601803767] ++ [0,2,5,1283174922,3,1283174922,9,2,1,157029528741,0,1,1,3193331489273,11,3,1,156601803767,0,2,9,1283174922,3,3193759214247,13,3,1,156601803767,0,2,9,1283174922,5,1283174922,15,4,1,156174078793,0,3,13,1710899896,11,1710899896,7,1710899896,19,3]) ++ ([1,156601803767,0,1,3,3065382252075,23,4,1,156174078793,0,2,19,1710899896,7,3065809977049,27,4,1,156174078793,0,2,19,3194186939221,11,1710899896,31,5,1,155746353819,0,3,27,2138624870,23,2138624870,15,2138624870,37,3,1,156601803767,0,1,5,3589817154573,39,4] ++ ([1,156174078793,0,2,37,1710899896,7,3590244879547,45,4,1,156174078793,0,2,37,1710899896,13,3590244879547,47,5,1,155746353819,0,3,45,2138624870,39,2138624870,15,3590672604521,55,5,1,155746353819,0,2,39,3066237702023,23,2138624870,63,6,1,155318628845,0,3,55,2566349844] ++ [47,2566349844,31,2566349844,127,7,1,0,0,1,63,1087230401915])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,127],21,127,-4596249112768,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,157884978689,0,1096212626369,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,127]⟩] [⟨1,157457253715,0,1095784901395,[(0, 427724974)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,127]⟩]) (HAppend.hAppend [⟨2,157457253715,0,1095784901395,[(0, 427724974)],[2,3,7,11,15,19,23,27,31,39,47,55,63,127]⟩] [⟨3,157029528741,0,1094929451447,[(2, 855449948),(1, 855449948)],[3,7,11,15,19,23,27,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,157029528741,0,1094929451447,[(1, 855449948)],[5,7,13,15,23,31,37,39,45,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,156601803767,0,1093646276525,[(5, 1283174922),(3, 1283174922)],[7,15,23,31,39,47,55,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,157029528741,0,1094929451447,[(1, 3193331489273)],[9,11,13,15,27,31,45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,156601803767,0,1093646276525,[(9, 1283174922),(3, 3193759214247)],[11,15,27,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,156601803767,0,1093646276525,[(9, 1283174922),(5, 1283174922)],[13,15,31,45,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,156174078793,0,1091935376629,[(13, 1710899896),(11, 1710899896),(7, 1710899896)],[15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,156601803767,0,1093646276525,[(3, 3065382252075)],[19,23,27,31,55,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,156174078793,0,1091935376629,[(19, 1710899896),(7, 3065809977049)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,156174078793,0,1091935376629,[(19, 3194186939221),(11, 1710899896)],[27,31,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,155746353819,0,1089796751759,[(27, 2138624870),(23, 2138624870),(15, 2138624870)],[31,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,156601803767,0,1093646276525,[(5, 3589817154573)],[37,39,45,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,156174078793,0,1091935376629,[(37, 1710899896),(7, 3590244879547)],[39,47,55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,156174078793,0,1091935376629,[(37, 1710899896),(13, 3590244879547)],[45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,155746353819,0,1089796751759,[(45, 2138624870),(39, 2138624870),(15, 3590672604521)],[47,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,155746353819,0,1089796751759,[(39, 3066237702023),(23, 2138624870)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,155318628845,0,1087230401915,[(55, 2566349844),(47, 2566349844),(31, 2566349844)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(63, 1087230401915)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63]⟩
def initial : Sparse.Cells := [(20, 42, 14900862969609),(19, 42, -30762813910821),(18, 9, 622528469559),(17, 15, 942891319020),(16, 3, 182162389194),(15, 4, -4013751533508),(14, 1, -1005148783273),(13, 18, -32436020392848),(12, 5, -869280964209),(11, 5, -7639363929375),(10, 2, -3059167371542),(9, 8, -23965870746924),(8, 2, -5994889486523),(7, 3, -4203620170797),(6, 1, -1402489898521),(5, 3, -13781048288772),(4, 1, -4594965937846),(3, 2, -9189931875692),(2, 1, -4595821387794),(1, 1, -4595821387794),(0, 1, -4596249112768)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,69,[]⟩]
def batchB001 : List Choice := [⟨3,42,[]⟩]
def batchB002 : List Choice := [⟨5,86,[1,31,39,47,62,70,74,78,83]⟩]
def batchB003 : List Choice := [⟨7,19,[18]⟩,⟨9,21,[]⟩,⟨11,10,[]⟩,⟨13,9,[8]⟩,⟨15,5,[4]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R02504

namespace NOTTKernel.R02504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02504

namespace NOTTKernel.R02504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02504

namespace NOTTKernel.R02504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02504

namespace NOTTKernel.R02504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02504

namespace NOTTKernel.R02504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02504

namespace NOTTKernel.R02504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02504

namespace NOTTKernel.R02504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02504

namespace NOTTKernel.R02504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R02504

namespace NOTTKernel.R02504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02504
