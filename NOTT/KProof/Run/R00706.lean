import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004893385784,[],[[507179862470700000,0,2,3],[311247505408400000,0,5,6],[39329200903900000,4,1,2],[7112171560850000,7,2,3],[35560857804250000000,25,6,20,157],[6990551120000000,1,0],[6990551120000000,1,1],[6990551120000000,1,2],[6990551120000000,1,3],[6990551120000000,1,4],[6990551120000000,1,5],[6990551120000000,1,6]]⟩
def wire : List Int := (([7,4,-7950482101822,19,0,0,0,744742200125,0,0,1,1,1,949447827417,0,1,0,-204705627292,2,1,1,322119477716,0,1,0,422622722409,3,2,1,526825105008,0,2,2,-409411254584,1,845245444818,5,2,1,425418942857,0,1,1,1048057769120,7,3,1,2796220448] ++ [0,2,5,1267868167227,3,1572086653680,9,2,1,1659965928390,0,1,1,3650762422761,11,3,1,1237343205981,0,2,9,1267868167227,3,2940244321788,13,3,1,1135937043830,0,2,9,1572086653680,5,-2131554302919,15,4,1,713314321421,0,3,13,1690490889636,11,2096115538240,7,-2842072403892,19,3]) ++ ([1,526126049896,0,1,3,2097165336,23,4,1,2097165336,0,2,19,2096115538240,7,2796220448,27,4,1,1236644150869,0,2,19,2229726220815,11,2796220448,31,5,1,712615266309,0,3,27,2620144422800,23,-3552590504865,15,3495275560,45,4,1,1135237988718,0,1,13,2796220448,47,5] ++ [1,712615266309,0,2,45,2113113612045,15,3495275560,63,6,1,711916211197,0,2,47,4194330672,31,4194330672,95,6,1,699055112,0,1,31,7383972321266,127,7,1,0,0,2,95,4893385784,63,4983413478379]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,95,127],19,127,-7950482101822,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,744742200125,0,3023111646139,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,95,127]⟩] [⟨1,949447827417,0,3753739460981,[(0, -204705627292)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,95,127]⟩]) (HAppend.hAppend [⟨2,322119477716,0,2600488923730,[(0, 422622722409)],[2,3,7,11,15,19,23,27,31,47,63,95,127]⟩] [⟨3,526825105008,0,3009900178314,[(2, -409411254584),(1, 845245444818)],[3,7,11,15,19,23,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,425418942857,0,2705681691861,[(1, 1048057769120)],[5,7,13,15,23,31,45,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2796220448,0,1437813524634,[(5, 1267868167227),(3, 1572086653680)],[7,15,23,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1659965928390,0,8253680627927,[(1, 3650762422761)],[9,11,13,15,27,31,45,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1237343205981,0,7087218622851,[(9, 1267868167227),(3, 2940244321788)],[11,15,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1135937043830,0,6681593974247,[(9, 1572086653680),(5, -2131554302919)],[13,15,31,45,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,713314321421,0,4991103084611,[(13, 1690490889636),(11, 2096115538240),(7, -2842072403892)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,526126049896,0,3531132842426,[(3, 2097165336)],[19,23,27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,2097165336,0,1435017304186,[(19, 2096115538240),(7, 2796220448)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1236644150869,0,7607752231851,[(19, 2229726220815),(11, 2796220448)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,712615266309,0,4987607809051,[(27, 2620144422800),(23, -3552590504865),(15, 3495275560)],[31,63,95,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1135237988718,0,7100721421096,[(13, 2796220448)],[45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,712615266309,0,4987607809051,[(45, 2113113612045),(15, 3495275560)],[47,63,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,711916211197,0,4983413478379,[(47, 4194330672),(31, 4194330672)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,699055112,0,4893385784,[(31, 7383972321266)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 4893385784),(63, 4983413478379)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,95]⟩
def initial : Sparse.Cells := [(18, 46, 26026021966105),(17, 18, 34340579874143),(16, 28, -147938216246762),(15, 10, -49484735596933),(14, 2, -12165430474690),(13, 18, -98570921908645),(12, 5, -23378458898490),(11, 5, -28984700253497),(10, 2, -15243018587621),(9, 8, -41573494550813),(8, 2, -12171022915586),(7, 3, -12603281413843),(6, 1, -4504425306353),(5, 3, -17942301403700),(4, 1, -7107129959994),(3, 2, -15247212918293),(2, 1, -7527859379413),(1, 1, -8155187729114),(0, 1, -7950482101822)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,67,[]⟩]
def batchB001 : List Choice := [⟨2,55,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,28,[]⟩,⟨7,14,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,5,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00706

namespace NOTTKernel.R00706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00706

namespace NOTTKernel.R00706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00706

namespace NOTTKernel.R00706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00706

namespace NOTTKernel.R00706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00706

namespace NOTTKernel.R00706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00706

namespace NOTTKernel.R00706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00706

namespace NOTTKernel.R00706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00706

namespace NOTTKernel.R00706
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00706
