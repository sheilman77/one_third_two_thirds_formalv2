import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067691765379,[],[[287983824835800000,4,1,2],[35600808758210000,7,4,5],[178004043791050000000,25,6,20,157],[96702521970000000,1,0],[96702521970000000,1,1],[96702521970000000,1,2],[96702521970000000,1,3],[96702521970000000,1,4],[96702521970000000,1,5],[96702521970000000,1,6]]⟩
def wire : List Int := (([7,4,-26003452709128,24,0,0,0,3837424865678,0,0,1,1,1,4037406837962,0,1,0,-199981972284,2,1,1,738264140643,0,1,0,3099160725035,3,2,1,938246112927,0,2,2,-399963944568,1,6198321450070,5,2,1,7582780711329,0,1,1,-7090747746734,7,3,1,4483619986294] ++ [0,2,5,9297482175105,3,-10636121620101,9,2,1,4027736585765,0,1,1,19340504394,11,3,1,928575860730,0,2,9,9297482175105,3,29010756591,13,3,1,7573110459132,0,2,9,-10636121620101,5,29010756591,15,4,1,4473949734097,0,3,13,12396642900140,11,-14181495493468,7,38681008788,21,3]) ++ ([1,3128171481626,0,1,5,13363827689109,23,4,1,29010756591,0,2,21,12396642900140,7,17818436918812,29,4,1,3118501229429,0,2,21,38681008788,13,17818436918812,31,5,1,19340504394,0,3,29,15495803625175,23,48351260985,15,22273046148515,37,3,1,11133191334953,0,1,5,-10651231870872,39,4] ++ ([1,8034030609918,0,2,37,12396642900140,7,-14201642494496,45,4,1,11123521082756,0,2,37,38681008788,13,-14201642494496,47,5,1,8024360357721,0,3,45,15495803625175,39,48351260985,15,-17752053118120,53,4,1,6678582105250,0,2,37,17818436918812,21,-14201642494496,55,5,1,3579421380215,0,3,53,15495803625175] ++ [39,22273046148515,23,-17752053118120,61,5,1,6668911853053,0,3,53,48351260985,45,22273046148515,29,-17752053118120,63,6,1,3569751128018,0,4,61,18594964350210,55,58021513182,47,26727655378218,31,-21302463741744,111,6,1,4454609229703,0,1,47,21418506768108,127,7,1,0,0,2,111,31182264607921,63,24988257896126])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,111,127],24,127,-26003452709128,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3837424865678,0,13615657494545,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,111,127]⟩] [⟨1,4037406837962,0,17114782164148,[(0, -199981972284)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,111,127]⟩]) (HAppend.hAppend [⟨2,738264140643,0,10516496769510,[(0, 3099160725035)],[2,3,7,11,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,938246112927,0,10916460714078,[(2, -399963944568),(1, 6198321450070)],[3,7,11,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7582780711329,0,29494616004616,[(1, -7090747746734)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4483619986294,0,21552582334179,[(5, 9297482175105),(3, -10636121620101)],[7,15,23,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4027736585765,0,21074826984534,[(1, 19340504394)],[9,11,13,15,29,31,45,47,61,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,928575860730,0,11777344809429,[(9, 9297482175105),(3, 29010756591)],[11,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,7573110459132,0,37000034698369,[(9, -10636121620101),(5, 29010756591)],[13,15,29,31,45,47,61,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4473949734097,0,25958840302897,[(13, 12396642900140),(11, -14181495493468),(7, 38681008788)],[15,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,3128171481626,0,16130788315507,[(5, 13363827689109)],[21,23,29,31,53,55,61,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,29010756591,0,3734145415367,[(21, 12396642900140),(7, 17818436918812)],[23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3118501229429,0,19181597779557,[(21, 38681008788),(13, 17818436918812)],[29,31,61,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,19340504394,0,3685794154382,[(29, 15495803625175),(23, 48351260985),(15, 22273046148515)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,11133191334953,0,58360519953295,[(5, -10651231870872)],[37,39,45,47,53,55,61,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,8034030609918,0,47319325557823,[(37, 12396642900140),(7, -14201642494496)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,11123521082756,0,65856268394851,[(37, 38681008788),(13, -14201642494496)],[45,47,61,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,8024360357721,0,51715913274344,[(45, 15495803625175),(39, 48351260985),(15, -17752053118120)],[47,63,111,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6678582105250,0,40542083034483,[(37, 17818436918812),(21, -14201642494496)],[53,55,61,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,3579421380215,0,25046279409308,[(53, 15495803625175),(39, 22273046148515),(23, -17752053118120)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6668911853053,0,43583222246336,[(53, 48351260985),(45, 22273046148515),(29, -17752053118120)],[61,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨21,3569751128018,0,24988257896126,[(61, 18594964350210),(55, 58021513182),(47, 26727655378218),(31, -21302463741744)],[63,127]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨22,4454609229703,0,31182264607921,[(47, 21418506768108)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 31182264607921),(63, 24988257896126)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,111]⟩
def initial : Sparse.Cells := [(23, 63, 376890526631517),(22, 15, -315622242211797),(21, 48, -974657579289549),(20, 8, -243334886109779),(19, 10, -216572120513128),(18, 2, -60258974613739),(17, 15, -636899843733417),(16, 3, -142395405747896),(15, 4, -162732011535612),(14, 1, -43945414299018),(13, 15, -108568533413835),(12, 3, -54340187361299),(11, 4, -42656713735707),(10, 1, -19930354739037),(9, 8, -236436817424414),(8, 2, -70085387468674),(7, 3, -60137959648734),(6, 1, -26184094177018),(5, 3, -88578312653246),(4, 1, -33294182428146),(3, 2, -43309369160003),(2, 1, -22904291984093),(1, 1, -26203434681412),(0, 1, -26003452709128)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,24,[]⟩,⟨2,46,[]⟩,⟨3,22,[]⟩]
def batchB003 : List Choice := [⟨5,6,[]⟩,⟨7,6,[]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R00785

namespace NOTTKernel.R00785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00785

namespace NOTTKernel.R00785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00785

namespace NOTTKernel.R00785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00785

namespace NOTTKernel.R00785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00785

namespace NOTTKernel.R00785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00785

namespace NOTTKernel.R00785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R00785

namespace NOTTKernel.R00785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00785
