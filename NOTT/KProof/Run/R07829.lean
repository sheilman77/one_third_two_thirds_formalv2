import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003055554552,[],[[833333333333300000,0,4,5],[83333333333350000000,25,7,20,173],[3819443190000000,1,0],[3819443190000000,1,1],[3819443190000000,1,2],[3819443190000000,1,3],[3819443190000000,1,4],[3819443190000000,1,5],[3819443190000000,1,6],[3819443190000000,1,7]]⟩
def wire : List Int := ([8,1,-17215405559681,14,0,0,0,1669722221219,0,0,1,1,1,1669340276900,0,1,0,381944319,2,1,1,1669340276900,0,1,0,381944319,3,2,1,1668958332581,0,2,2,763888638,1,763888638,5,2,1,1668958332581,0,1,1,763888638,7,3,1,1668576388262] ++ ([0,2,5,1145832957,3,1145832957,15,4,1,1668194443943,0,1,7,1527777276,23,4,1,1668194443943,0,1,7,1527777276,31,5,1,1667812499624,0,2,23,1909721595,15,1909721595,47,5,1,1667812499624,0,1,15,8335243054928,63,6,1,1667430555305,0,2,47,2291665914] ++ [31,2291665914,111,6,1,1667430555305,0,1,47,2291665914,127,7,1,1667048610986,0,2,111,2673610233,63,2673610233,255,8,1,0,0,1,127,13336388887888]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,255],14,255,-17215405559681,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1669722221219,0,13347083328820,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,255]⟩] (HAppend.hAppend [⟨1,1669340276900,0,13346701384501,[(0, 381944319)],[1,3,5,7,15,23,31,47,63,111,127,255]⟩] [⟨2,1669340276900,0,13346701384501,[(0, 381944319)],[2,3,7,15,23,31,47,63,111,127,255]⟩])) (HAppend.hAppend [⟨3,1668958332581,0,13345937495863,[(2, 763888638),(1, 763888638)],[3,7,15,23,31,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1668958332581,0,13345937495863,[(1, 763888638)],[5,7,15,23,31,47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1668576388262,0,13344791662906,[(5, 1145832957),(3, 1145832957)],[7,15,23,31,47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,1668194443943,0,13343263885630,[(7, 1527777276)],[15,31,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1668194443943,0,13343263885630,[(7, 1527777276)],[23,31,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,1667812499624,0,13341354164035,[(23, 1909721595),(15, 1909721595)],[31,63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,1667812499624,0,13341354164035,[(15, 8335243054928)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1667430555305,0,13339062498121,[(47, 2291665914),(31, 2291665914)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨11,1667430555305,0,13339062498121,[(47, 2291665914)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,1667048610986,0,13336388887888,[(111, 2673610233),(63, 2673610233)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,0,0,0,[(127, 13336388887888)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,111,127]⟩
def initial : Sparse.Cells := [(13, 12, 3580133229666),(12, 12, -156456533424990),(11, 3, -26622154186947),(10, 9, -129866462560839),(9, 3, -26629029184689),(8, 6, -103258058369376),(7, 3, -51634758349473),(6, 3, -51634758349473),(5, 3, -51639341681301),(4, 1, -17214259726724),(3, 2, -34428519453448),(2, 1, -17215023615362),(1, 1, -17215023615362),(0, 1, -17215405559681)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,2,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07829

namespace NOTTKernel.R07829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07829

namespace NOTTKernel.R07829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07829

namespace NOTTKernel.R07829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07829

namespace NOTTKernel.R07829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07829

namespace NOTTKernel.R07829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07829

namespace NOTTKernel.R07829
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07829
