import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,15,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001823284846,[],[[774843480138200000,0,1,2],[183097654001200000,0,6,7],[4205886586070000000,32,8,100,997,9970,3],[2025872050000000,1,0],[2025872050000000,1,1],[2025872050000000,1,2],[2025872050000000,1,3],[2025872050000000,1,4],[2025872050000000,1,5],[2025872050000000,1,6],[2025872050000000,1,7],[2025872050000000,1,8]]⟩
def wire : List Int := (([9,7,-7401514592551,21,0,0,0,422411943452,0,0,1,1,0,422209356247,0,1,0,202587205,2,1,0,422209356247,0,1,0,202587205,3,2,1,422006769042,0,2,2,405174410,1,405174410,5,2,1,422006769042,0,1,1,7748839975792,7,3,1,421804181837] ++ [0,2,5,607761615,3,607761615,13,3,1,421804181837,0,1,5,607761615,15,4,1,421601594632,0,2,13,810348820,7,810348820,19,3,1,421804181837,0,1,3,607761615,23,4,1,421601594632,0,2,19,810348820,7,810348820,31,5,1,421399007427,0,2]) ++ ([23,1012936025,15,1012936025,47,5,1,421399007427,0,1,15,1012936025,63,6,1,421196420222,0,2,47,1215523230,31,1215523230,79,5,1,421399007427,0,1,15,1012936025,95,6,1,421196420222,0,2,79,1215523230,31,1215523230,111,6,1,421196420222,0,2,79,1215523230] ++ ([47,1215523230,127,7,1,420993833017,0,3,111,1418110435,95,1418110435,63,1418110435,191,7,1,420993833017,0,1,63,1832394650447,255,8,1,420791245812,0,2,191,1620697640,127,1620697640,447,8,1,202587205,0,1,191,3366329966496,511,9,1,0,0,2,447,1823284845] ++ [255,3787121212308])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,447,511],21,511,-7401514592551,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,422411943452,0,3794414351688,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨1,422209356247,0,3794211764483,[(0, 202587205)],[1,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,422209356247,0,3794211764483,[(0, 202587205)],[2,3,7,15,19,23,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨3,422006769042,0,3793806590073,[(2, 405174410),(1, 405174410)],[3,7,15,19,23,31,47,63,79,95,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,422006769042,0,3793806590073,[(1, 7748839975792)],[5,7,13,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,421804181837,0,3793198828458,[(5, 607761615),(3, 607761615)],[7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,421804181837,0,3793198828458,[(5, 607761615)],[13,15,31,47,63,79,95,111,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,421601594632,0,3792388479638,[(13, 810348820),(7, 810348820)],[15,31,47,63,79,95,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,421804181837,0,3793198828458,[(3, 607761615)],[19,23,31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,421601594632,0,3792388479638,[(19, 810348820),(7, 810348820)],[23,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,421399007427,0,3791375543613,[(23, 1012936025),(15, 1012936025)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,421399007427,0,3791375543613,[(15, 1012936025)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,421196420222,0,3790160020383,[(47, 1215523230),(31, 1215523230)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,421399007427,0,3791375543613,[(15, 1012936025)],[79,95,111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,421196420222,0,3790160020383,[(79, 1215523230),(31, 1215523230)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,421196420222,0,3790160020383,[(79, 1215523230),(47, 1215523230)],[111,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,420993833017,0,3788741909948,[(111, 1418110435),(95, 1418110435),(63, 1418110435)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,420993833017,0,3368153251341,[(63, 1832394650447)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,420791245812,0,3787121212308,[(191, 1620697640),(127, 1620697640)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨19,202587205,0,1823284845,[(191, 3366329966496)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 1823284845),(255, 3787121212308)],[511]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,447]⟩
def initial : Sparse.Cells := [(20, 60, 11674158259809),(19, 13, 10161210630971),(18, 47, -176505452052623),(17, 13, -33601078933477),(16, 34, -142980545908226),(15, 8, -28184342884440),(14, 13, -57422209389288),(13, 4, -14097033535140),(12, 13, -57422209389288),(11, 4, -14097033535140),(10, 9, -43340977656138),(9, 5, -29249008801123),(8, 2, -14800598138642),(7, 4, -14101085279240),(6, 1, 348135732061),(5, 3, -14452462406581),(4, 1, 347527970446),(3, 2, -14801813661872),(2, 1, -7401312005346),(1, 1, -7401312005346),(0, 1, -7401514592551)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,88,[]⟩,⟨5,3,[]⟩]
def batchB002 : List Choice := [⟨7,10,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨19,21,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R09912

namespace NOTTKernel.R09912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09912

namespace NOTTKernel.R09912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09912

namespace NOTTKernel.R09912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09912

namespace NOTTKernel.R09912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09912

namespace NOTTKernel.R09912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09912

namespace NOTTKernel.R09912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R09912

namespace NOTTKernel.R09912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,15,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09912
