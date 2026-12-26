import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064005908184,[],[[50000000000000000,7,6,7],[2500000000000000000000,5,7,8],[125000000000000000000,26,8,20,177],[71117675760000000,1,0],[71117675760000000,1,1],[71117675760000000,1,2],[71117675760000000,1,3],[71117675760000000,1,4],[71117675760000000,1,5],[71117675760000000,1,6],[71117675760000000,1,7],[71117675760000000,1,8]]⟩
def wire : List Int := ([9,1,-20866327586115,16,0,0,0,2564005908184,0,0,1,1,1,2556894140608,0,1,0,7111767576,2,1,1,2556894140608,0,1,0,7111767576,3,2,1,2549782373032,0,2,2,14223535152,1,14223535152,5,2,1,2549782373032,0,1,1,14223535152,7,3,1,2542670605456] ++ ([0,2,5,21335302728,3,21335302728,15,4,1,2535558837880,0,1,7,28447070304,23,4,1,2535558837880,0,1,7,28447070304,31,5,1,2528447070304,0,2,23,35558837880,15,35558837880,47,5,1,2528447070304,0,1,15,35558837880,63,6,1,6264085302728,0,2,47,-22413829394544] ++ [31,-22413829394544,127,7,1,14223535152,0,1,63,43749032373032,191,7,1,6256973535152,0,1,63,49782373032,255,8,1,7111767576,0,2,191,49998894140608,127,56894140608,447,8,1,6249861767576,0,1,191,56894140608,511,9,1,0,0,2,447,56248755908184,255,64005908184]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,447,511],16,511,-20866327586115,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2564005908184,0,21562779540920,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,2556894140608,0,21555667773344,[(0, 7111767576)],[1,3,5,7,15,23,31,47,63,127,191,255,447,511]⟩] [⟨2,2556894140608,0,21555667773344,[(0, 7111767576)],[2,3,7,15,23,31,47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2549782373032,0,21541444238192,[(2, 14223535152),(1, 14223535152)],[3,7,15,23,31,47,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2549782373032,0,21541444238192,[(1, 14223535152)],[5,7,15,23,31,47,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2542670605456,0,21520108935464,[(5, 21335302728),(3, 21335302728)],[7,15,23,31,47,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2535558837880,0,21491661865160,[(7, 28447070304)],[15,31,47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2535558837880,0,21491661865160,[(7, 28447070304)],[23,31,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2528447070304,0,21456103027280,[(23, 35558837880),(15, 35558837880)],[31,63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2528447070304,0,21456103027280,[(15, 35558837880)],[47,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6264085302728,0,43869932421824,[(47, -22413829394544),(31, -22413829394544)],[63,127,191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,14223535152,0,120900048792,[(63, 43749032373032)],[127,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6256973535152,0,50062900048792,[(63, 49782373032)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,7111767576,0,64005908184,[(191, 49998894140608),(127, 56894140608)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨14,6249861767576,0,56248755908184,[(191, 56894140608)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(447, 56248755908184),(255, 64005908184)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,447]⟩
def initial : Sparse.Cells := [(15, 27, 187358452779735),(14, 9, -387601235580411),(13, 18, 67568778839178),(12, 9, -388113282845883),(11, 9, 5179967154117),(10, 9, -388561324203171),(9, 3, -62278953217425),(8, 6, -124557906434850),(7, 3, -62385629731065),(6, 3, -62385629731065),(5, 3, -62470970941977),(4, 1, -20844992283387),(3, 2, -41689984566774),(2, 1, -20859215818539),(1, 1, -20859215818539),(0, 1, -20866327586115)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07850

namespace NOTTKernel.R07850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07850

namespace NOTTKernel.R07850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07850

namespace NOTTKernel.R07850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07850

namespace NOTTKernel.R07850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07850

namespace NOTTKernel.R07850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07850

namespace NOTTKernel.R07850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07850
