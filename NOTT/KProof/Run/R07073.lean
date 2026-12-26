import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035523284580,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[39470316200000000,1,0],[39470316200000000,1,1],[39470316200000000,1,2],[39470316200000000,1,3],[39470316200000000,1,4],[39470316200000000,1,5],[39470316200000000,1,6],[39470316200000000,1,7],[39470316200000000,1,8]]⟩
def wire : List Int := (([9,1,-41152678099965,20,0,0,0,5035523284580,0,0,1,1,1,5031576252960,0,1,0,3947031620,2,1,1,5031576252960,0,1,0,3947031620,3,2,1,5027629221340,0,2,2,7894063240,1,7894063240,5,2,1,5027629221340,0,1,1,7894063240,7,3,1,5023682189720] ++ [0,2,5,11841094860,3,11841094860,11,3,1,5023682189720,0,1,3,11841094860,15,4,1,5019735158100,0,2,11,15788126480,7,15788126480,21,3,1,5023682189720,0,1,5,11841094860,23,4,1,5019735158100,0,2,21,15788126480,7,15788126480,31,5,1,5015788126480,0,2]) ++ ([23,19735158100,15,19735158100,43,4,1,5019735158100,0,1,11,15788126480,47,5,1,5015788126480,0,2,43,19735158100,15,19735158100,63,6,1,5011841094860,0,2,47,23682189720,31,23682189720,95,6,1,11841094860,0,1,31,30023682189720,127,7,1,7894063240,0,2,95,27629221340] ++ [63,35027629221340,191,7,1,10007894063240,0,1,63,-34972370778660,255,8,1,5003947031620,0,2,191,40031576252960,127,-39968423747040,447,8,1,5003947031620,0,1,191,40031576252960,511,9,1,0,0,2,447,45035523284580,255,45035523284580]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,447,511],20,511,-41152678099965,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5035523284580,0,35177616422900,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,447,511]⟩] [⟨1,5031576252960,0,35173669391280,[(0, 3947031620)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,5031576252960,0,35173669391280,[(0, 3947031620)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,447,511]⟩] [⟨3,5027629221340,0,35165775328040,[(2, 7894063240),(1, 7894063240)],[3,7,11,15,23,31,43,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5027629221340,0,35165775328040,[(1, 7894063240)],[5,7,15,21,23,31,47,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5023682189720,0,35153934233180,[(5, 11841094860),(3, 11841094860)],[7,15,23,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5023682189720,0,35153934233180,[(3, 11841094860)],[11,15,31,43,47,63,95,127,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5019735158100,0,35138146106700,[(11, 15788126480),(7, 15788126480)],[15,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5023682189720,0,35153934233180,[(5, 11841094860)],[21,23,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,5019735158100,0,35138146106700,[(21, 15788126480),(7, 15788126480)],[23,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5015788126480,0,35118410948600,[(23, 19735158100),(15, 19735158100)],[31,63,95,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,5019735158100,0,40138146106700,[(11, 15788126480)],[43,47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5015788126480,0,40118410948600,[(43, 19735158100),(15, 19735158100)],[47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5011841094860,0,40094728758880,[(47, 23682189720),(31, 23682189720)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,11841094860,0,5094728758880,[(31, 30023682189720)],[95,127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7894063240,0,5067099537540,[(95, 27629221340),(63, 35027629221340)],[127,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,10007894063240,0,85067099537540,[(63, -34972370778660)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5003947031620,0,45035523284580,[(191, 40031576252960),(127, -39968423747040)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨18,5003947031620,0,45035523284580,[(191, 40031576252960)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 45035523284580),(255, 45035523284580)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(19, 57, 219421484407295),(18, 16, -576169359386320),(17, 41, -1771433983427445),(16, 16, -1216674579433680),(15, 25, -196054030365125),(14, 9, -99628113923505),(13, 16, -657116646975120),(12, 7, -287654308379655),(11, 2, -82226415567530),(10, 9, -369841253630985),(9, 4, -164452831135060),(8, 1, -41128995910245),(7, 5, -205566038918825),(6, 2, -82257991820490),(5, 3, -123386987730735),(4, 1, -41140837005105),(3, 2, -82281674010210),(2, 1, -41148731068345),(1, 1, -41148731068345),(0, 1, -41152678099965)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩]
def batchB013 : List Choice := [⟨95,4,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R07073

namespace NOTTKernel.R07073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07073

namespace NOTTKernel.R07073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07073

namespace NOTTKernel.R07073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07073

namespace NOTTKernel.R07073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07073

namespace NOTTKernel.R07073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07073

namespace NOTTKernel.R07073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R07073

namespace NOTTKernel.R07073
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07073
