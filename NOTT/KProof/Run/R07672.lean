import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨72000000000,720073948723056,[1,1,1,2,1,3,3,3,6,3,6,6,18,6,24],[[33255336845023200000,0,3,4],[3563071804821600000,0,5,6],[7904629886331600000000,11,1],[1781535902410800000000,25,6,20,157],[105641033040000000,1,0],[105641033040000000,1,1],[105641033040000000,1,2],[105641033040000000,1,3],[105641033040000000,1,4],[105641033040000000,1,5],[105641033040000000,1,6],[1,33,1,1,7904629886331600000000],[1,34,1,1,308280565566932400000000],[1,33,3,1,7904629886331600000000],[1,34,3,0,3952314943165800000000],[1,33,5,1,7904629886331600000000],[1,34,5,0,7904629886331600000000],[1,33,7,1,15809259772663200000000],[1,34,7,0,5269753257554400000000],[1,33,15,1,15809259772663200000000],[1,34,15,0,5269753257554400000000],[1,33,23,1,15809259772663200000000],[1,34,23,0,5269753257554400000000],[1,33,31,1,31618519545326400000000],[1,34,31,0,5269753257554400000000],[1,33,39,1,15809259772663200000000],[1,34,39,0,5269753257554400000000],[1,33,47,1,31618519545326400000000],[1,34,47,0,5269753257554400000000],[1,33,55,1,31618519545326400000000],[1,34,55,0,5269753257554400000000],[1,33,63,1,94855558635979200000000],[1,34,63,0,5269753257554400000000],[1,33,95,1,31618519545326400000000],[1,34,95,0,5269753257554400000000],[1,33,127,1,126474078181305600000000],[1,34,127,0,5269753257554400000000]]⟩
def wire : List Int := ([7,1,-5596674058599,15,0,0,0,495898149602,0,0,1,1,1,495751425945,-4281674521763,1,0,146723657,2,1,1,495751425945,0,1,0,146723657,3,2,1,495604702288,54893263099,2,2,293447314,1,293447314,5,2,1,495604702288,109786526199,1,1,293447314,7,3,1,495457978631] ++ ([73191017466,2,5,440170971,3,440170971,15,4,1,495311254974,73191017466,1,7,586894628,23,4,1,495311254974,73191017466,1,7,4619383678659,31,5,1,495164531317,73191017466,2,23,733618285,15,733618285,39,4,1,495311254974,73191017466,1,7,586894628,47,5,1,495164531317,73191017466,2,39,733618285] ++ [15,733618285,55,5,1,495164531317,73191017466,2,39,4619530402316,23,733618285,63,6,1,495017807660,73191017466,3,55,880341942,47,880341942,31,880341942,95,6,1,146723657,73191017466,1,31,3464977929963,127,7,1,0,73191017466,2,95,1027065599,63,3465124653620]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127],15,127,-5596674058599,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,495898149602,0,3468205850417,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨1,495751425945,-4281674521763,3468059126760,[(0, 146723657)],[1,3,5,7,15,23,31,39,47,55,63,95,127]⟩] [⟨2,495751425945,0,3468059126760,[(0, 146723657)],[2,3,7,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend [⟨3,495604702288,54893263099,3467765679446,[(2, 293447314),(1, 293447314)],[3,7,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,495604702288,109786526199,3467765679446,[(1, 293447314)],[5,7,15,23,31,39,47,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,495457978631,73191017466,3467325508475,[(5, 440170971),(3, 440170971)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,495311254974,73191017466,3466738613847,[(7, 586894628)],[15,31,47,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,495311254974,73191017466,3466738613847,[(7, 4619383678659)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,495164531317,73191017466,3466004995562,[(23, 733618285),(15, 733618285)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,495311254974,73191017466,3466738613847,[(7, 586894628)],[39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,495164531317,73191017466,3466004995562,[(39, 733618285),(15, 733618285)],[47,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,495164531317,73191017466,3466004995562,[(39, 4619530402316),(23, 733618285)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,495017807660,73191017466,3465124653620,[(55, 880341942),(47, 880341942),(31, 880341942)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,146723657,73191017466,1027065599,[(31, 3464977929963)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,0,73191017466,0,[(95, 1027065599),(63, 3465124653620)],[127]⟩])))))).toArray,[1,2,3,5,7,15,23,31,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(14, 24, 6098908831188),(13, 6, 1518564814203),(12, 18, -57798062141769),(11, 6, -5414912413482),(10, 6, -33127693117668),(9, 3, -16566047413689),(8, 6, -19271302765575),(7, 3, -2709657061596),(6, 3, -16566047413689),(5, 3, -16567808097573),(4, 1, -5486447361429),(3, 2, -11082681249058),(2, 1, -5596527334942),(1, 1, -9878201856705),(0, 1, -5596674058599)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,91,[84]⟩]
def batchB001 : List Choice := [⟨2,21,[]⟩,⟨3,14,[]⟩,⟨5,14,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07672

namespace NOTTKernel.R07672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07672

namespace NOTTKernel.R07672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07672

namespace NOTTKernel.R07672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07672

namespace NOTTKernel.R07672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07672

namespace NOTTKernel.R07672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07672

namespace NOTTKernel.R07672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07672

namespace NOTTKernel.R07672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07672
