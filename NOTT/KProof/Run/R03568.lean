import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,13,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002410153822,[],[[589693034120100000,0,1,2],[66347995051500000,0,2,3],[272842171984000000,0,5,6],[711167988443000000,27,7958],[3443076890000000,1,0],[3443076890000000,1,1],[3443076890000000,1,2],[3443076890000000,1,3],[3443076890000000,1,4],[3443076890000000,1,5],[3443076890000000,1,6]]⟩
def wire : List Int := (([7,6,-8772076528780,21,0,0,0,713578142266,-4267007930658,0,1,1,0,713233834577,-4267007930658,1,0,344307689,2,1,1,713233834577,0,1,0,344307689,3,2,1,712889526888,0,2,2,688615378,1,688615378,5,2,1,712889526888,-4267007930658,1,1,5897618956579,7,3,1,712545219199] ++ [0,2,5,1032923067,3,1032923067,9,2,1,712889526888,-4267007930658,1,1,664168565893,11,3,1,712545219199,0,2,9,1032923067,3,664512873582,13,3,1,712545219199,-4267007930658,2,9,5897963264268,5,1032923067,15,4,1,712200911510,0,3,13,1377230756,11,1377230756,7,1377230756,21,3]) ++ ([1,712545219199,-4267007930658,1,5,1032923067,23,4,1,712200911510,0,2,21,1377230756,7,1377230756,29,4,1,712200911510,-4267007930658,2,21,1377230756,13,1377230756,31,5,1,711856603821,0,3,29,1721538445,23,1721538445,15,1721538445,45,4,1,712200911510,-4267007930658,1,13,1377230756,47,5] ++ ([1,711856603821,0,2,45,1721538445,15,1721538445,61,5,1,711856603821,-4267007930658,2,45,1721538445,29,1721538445,63,6,1,711512296132,0,3,61,2065846134,47,2065846134,31,2065846134,87,5,1,688615378,0,1,23,6285983200500,95,6,1,344307689,0,2,87,2065846134,31,6997495496632] ++ [127,7,1,0,0,2,95,2410153823,63,4980586072924])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,87,95,127],21,127,-8772076528780,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,713578142266,-4267007930658,4987816534393,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,87,95,127]⟩] [⟨1,713233834577,-4267007930658,4987472226704,[(0, 344307689)],[1,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,87,95,127]⟩]) (HAppend.hAppend [⟨2,713233834577,0,4987472226704,[(0, 344307689)],[2,3,7,11,15,23,31,47,63,87,95,127]⟩] [⟨3,712889526888,0,4986783611326,[(2, 688615378),(1, 688615378)],[3,7,11,15,23,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,712889526888,-4267007930658,4986783611326,[(1, 5897618956579)],[5,7,13,15,21,23,29,31,45,47,61,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,712545219199,0,4985750688259,[(5, 1032923067),(3, 1032923067)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,712889526888,-4267007930658,4986783611326,[(1, 664168565893)],[9,11,13,15,29,31,45,47,61,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,712545219199,0,4985750688259,[(9, 1032923067),(3, 664512873582)],[11,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,712545219199,-4267007930658,4985750688259,[(9, 5897963264268),(5, 1032923067)],[13,15,29,31,45,47,61,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,712200911510,0,4984373457503,[(13, 1377230756),(11, 1377230756),(7, 1377230756)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,712545219199,-4267007930658,4985750688259,[(5, 1032923067)],[21,23,29,31,61,63,87,95,127]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,712200911510,0,4984373457503,[(21, 1377230756),(7, 1377230756)],[23,31,63,87,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨12,712200911510,-4267007930658,4984373457503,[(21, 1377230756),(13, 1377230756)],[29,31,61,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,711856603821,0,4982651919058,[(29, 1721538445),(23, 1721538445),(15, 1721538445)],[31,63,95,127]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨14,712200911510,-4267007930658,4984373457503,[(13, 1377230756)],[45,47,61,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,711856603821,0,4982651919058,[(45, 1721538445),(15, 1721538445)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,711856603821,-4267007930658,4982651919058,[(45, 1721538445),(29, 1721538445)],[61,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,711512296132,0,4980586072924,[(61, 2065846134),(47, 2065846134),(31, 2065846134)],[63,127]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,688615378,0,4475999957,[(23, 6285983200500)],[87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,344307689,0,2410153823,[(87, 2065846134),(31, 6997495496632)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(95, 2410153823),(63, 4980586072924)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,87,95]⟩
def initial : Sparse.Cells := [(20, 49, 26447617930191),(19, 19, 25823119291366),(18, 4, 1863259676842),(17, 30, -148838876471532),(16, 5, -34357987613480),(15, 10, -54867067675870),(14, 2, -13613942132179),(13, 15, -81010836219492),(12, 3, -20752653173526),(11, 4, -23280673125158),(10, 1, -7140088272103),(9, 8, -49804356789457),(8, 2, -13616696593691),(7, 3, -24319592196393),(6, 1, -12374571585856),(5, 3, -20413101706737),(4, 1, -7141121195170),(3, 2, -17542087211426),(2, 1, -8771732221091),(1, 1, -13038740151749),(0, 1, -13039084459438)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,35,[]⟩,⟨3,19,[]⟩,⟨5,18,[]⟩,⟨7,5,[]⟩]
def batchB004 : List Choice := [⟨9,21,[]⟩,⟨11,4,[]⟩,⟨13,8,[]⟩,⟨15,2,[]⟩,⟨21,5,[]⟩,⟨23,1,[]⟩,⟨29,2,[]⟩,⟨31,0,[]⟩,⟨45,3,[]⟩,⟨47,0,[]⟩,⟨61,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R03568

namespace NOTTKernel.R03568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03568

namespace NOTTKernel.R03568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03568

namespace NOTTKernel.R03568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03568

namespace NOTTKernel.R03568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03568

namespace NOTTKernel.R03568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03568

namespace NOTTKernel.R03568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R03568

namespace NOTTKernel.R03568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,13,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03568
