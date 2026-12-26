import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07553
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,2,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001203458748,[],[[463585841464400000,0,0,1],[276395424873400000,0,3,4],[235815998804600000,0,4,5],[2422279250340000000,1,5],[2005764580000000,1,0],[2005764580000000,1,1],[2005764580000000,1,2],[2005764580000000,1,3],[2005764580000000,1,4]]⟩
def wire : List Int := ([6,1,-5043405578817,13,0,0,0,243230807324,0,0,1,1,1,243030230866,0,1,0,200576458,2,1,1,243030230866,0,1,0,4636058991102,3,2,1,242829654408,0,2,2,401152916,1,401152916,5,2,1,242829654408,0,1,1,401152916,7,3,1,242629077950] ++ ([0,2,5,601729374,3,601729374,15,4,1,242428501492,0,1,7,802305832,18,2,1,242829654408,0,1,2,2764355401650,19,3,1,242629077950,0,2,18,601729374,3,2764555978108,23,4,1,242428501492,0,2,19,802305832,7,2764756554566,31,5,1,242227925034,0,2] ++ [23,1002882290,15,1002882290,47,5,1,200576458,0,1,15,3569299613216,63,6,1,0,0,2,47,1203458748,31,1453367550204]))
def view : Image := ⟨[0,1,2,3,5,7,15,18,19,23,31,47,63],13,63,-5043405578817,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,243230807324,0,1456376197074,[],[0,1,2,3,5,7,15,18,19,23,31,47,63]⟩] [⟨1,243030230866,0,1456175620616,[(0, 200576458)],[1,3,5,7,15,19,23,31,47,63]⟩]) (HAppend.hAppend [⟨2,243030230866,0,1456175620616,[(0, 4636058991102)],[2,3,7,15,18,19,23,31,47,63]⟩] (HAppend.hAppend [⟨3,242829654408,0,1455774467700,[(2, 401152916),(1, 401152916)],[3,7,15,19,23,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,242829654408,0,1455774467700,[(1, 401152916)],[5,7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,242629077950,0,1455172738326,[(5, 601729374),(3, 601729374)],[7,15,23,31,47,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,242428501492,0,1454370432494,[(7, 802305832)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨7,242829654408,0,1455774467700,[(2, 2764355401650)],[18,19,23,31,63]⟩]) (HAppend.hAppend [⟨8,242629077950,0,1455172738326,[(18, 601729374),(3, 2764555978108)],[19,23,31,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,242428501492,0,1454370432494,[(19, 802305832),(7, 2764756554566)],[23,31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,242227925034,0,1453367550204,[(23, 1002882290),(15, 1002882290)],[31,63]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,200576458,0,1203458748,[(15, 3569299613216)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,0,0,0,[(47, 1203458748),(31, 1453367550204)],[63]⟩])))))).toArray,[1,2,3,5,7,15,18,19,23,31,47]⟩
def initial : Sparse.Cells := [(12, 12, 3067062903118),(11, 3, 219557811581),(10, 9, -10236413236543),(9, 6, 242901850914),(8, 3, 2436973215283),(7, 1, 2357008813935),(6, 3, -10488341028067),(5, 3, -10490747945563),(4, 1, -5042803849443),(3, 2, -5449749284242),(2, 1, -407346587715),(1, 1, -5043205002359),(0, 1, -5043405578817)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[1,36,37,45,53,61,62]⟩,⟨2,15,[]⟩,⟨3,9,[8]⟩]
def batchB003 : List Choice := [⟨5,21,[1,9,17,18]⟩,⟨7,7,[4]⟩,⟨15,6,[1]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07553

namespace NOTTKernel.R07553
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07553

namespace NOTTKernel.R07553
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07553

namespace NOTTKernel.R07553
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07553

namespace NOTTKernel.R07553
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07553

namespace NOTTKernel.R07553
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07553

namespace NOTTKernel.R07553
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07553

namespace NOTTKernel.R07553
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,2,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07553
