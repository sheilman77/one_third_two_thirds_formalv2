import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,2,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000490955790,[],[[362133357439100000,0,0,1],[339768950077100000,0,1,2],[172499460286100000,0,3,4],[112784882878500000,0,4,5],[7586288840000000,1,4],[1275385162380000000,1,5],[818259650000000,1,0],[818259650000000,1,1],[818259650000000,1,2],[818259650000000,1,3]]⟩
def wire : List Int := ([6,1,-4239013615436,14,0,0,0,128624448982,0,0,1,1,1,128542623017,0,1,0,81825965,2,1,1,128542623017,0,1,0,3621415400356,3,2,1,128460797052,0,2,2,163651930,1,163651930,5,2,1,128460797052,0,1,1,3397853152701,7,3,1,128378971087] ++ ([0,2,5,245477895,3,245477895,13,3,1,128378971087,0,1,5,245477895,15,4,1,128297145122,0,2,13,327303860,7,327303860,18,2,1,127783994133,0,1,2,1726511860629,19,3,1,127702168168,0,2,18,245477895,3,1727270489513,23,4,1,127620342203,0,2] ++ [19,327303860,7,1728029118397,31,5,1,127538516238,0,2,23,409129825,15,3793144420,47,5,1,758628884,0,1,15,1765541409975,63,6,1,0,0,2,47,4551773304,31,765231097428]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,18,19,23,31,47,63],14,63,-4239013615436,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,128624448982,0,769842501498,[],[0,1,2,3,5,7,13,15,18,19,23,31,47,63]⟩] [⟨1,128542623017,0,769760675533,[(0, 81825965)],[1,3,5,7,13,15,19,23,31,47,63]⟩]) (HAppend.hAppend [⟨2,128542623017,0,769760675533,[(0, 3621415400356)],[2,3,7,15,18,19,23,31,47,63]⟩] (HAppend.hAppend [⟨3,128460797052,0,769597023603,[(2, 163651930),(1, 163651930)],[3,7,15,19,23,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,128460797052,0,769597023603,[(1, 3397853152701)],[5,7,13,15,23,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,128378971087,0,769351545708,[(5, 245477895),(3, 245477895)],[7,15,23,31,47,63]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,128378971087,0,769351545708,[(5, 245477895)],[13,15,31,47,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,128297145122,0,769024241848,[(13, 327303860),(7, 327303860)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨8,127783994133,0,766213009008,[(2, 1726511860629)],[18,19,23,31,63]⟩])) (HAppend.hAppend [⟨9,127702168168,0,765967531113,[(18, 245477895),(3, 1727270489513)],[19,23,31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,127620342203,0,765640227253,[(19, 327303860),(7, 1728029118397)],[23,31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,127538516238,0,765231097428,[(23, 409129825),(15, 3793144420)],[31,63]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,758628884,0,4551773304,[(15, 1765541409975)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,0,0,0,[(47, 4551773304),(31, 765231097428)],[63]⟩])))))).toArray,[1,2,3,5,7,13,15,18,19,23,31,47]⟩
def initial : Sparse.Cells := [(13, 14, 874195134378),(12, 4, 526096792689),(11, 10, -7322419725807),(10, 6, -803978235226),(9, 3, -292502598221),(8, 1, 1108913645549),(7, 4, -6536068847211),(6, 1, -840833158875),(5, 3, -5696544903776),(4, 1, -841078636770),(3, 2, -4856202700691),(2, 1, -617598215080),(1, 1, -4238931789471),(0, 1, -4239013615436)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,80,[33,34,47,53,69,73]⟩]
def batchB001 : List Choice := [⟨2,16,[15]⟩,⟨3,20,[1,11,16]⟩,⟨5,15,[]⟩,⟨7,5,[4]⟩,⟨13,8,[]⟩,⟨15,4,[1]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07421

namespace NOTTKernel.R07421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07421

namespace NOTTKernel.R07421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07421

namespace NOTTKernel.R07421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07421

namespace NOTTKernel.R07421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07421

namespace NOTTKernel.R07421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07421

namespace NOTTKernel.R07421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07421

namespace NOTTKernel.R07421
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,2,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07421
