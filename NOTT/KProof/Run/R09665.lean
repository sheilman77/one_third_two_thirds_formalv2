import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008332544340,[],[[32241663963480000,7,6,7],[32464152037770000,7,7,8],[35294183998750000000,32,8,100,997,9970,5],[9258382600000000,1,0],[9258382600000000,1,1],[9258382600000000,1,2],[9258382600000000,1,3],[9258382600000000,1,4],[9258382600000000,1,5],[9258382600000000,1,6],[9258382600000000,1,7],[9258382600000000,1,8]]⟩
def wire : List Int := (([9,7,-32409393891737,25,0,0,0,3537750944213,0,0,1,1,0,3536825105953,0,1,0,925838260,2,1,0,3536825105953,0,1,0,925838260,3,2,1,3535899267693,0,2,2,1851676520,1,1851676520,5,2,1,3535899267693,0,1,1,1851676520,7,3,1,4341869928332] ++ [0,2,5,-2417911981917,3,-2417911981917,11,3,1,3534973429433,0,1,3,2777514780,15,4,1,4340944090072,0,2,11,-3223882642556,7,3703353040,21,3,1,3534973429433,0,1,5,2777514780,23,4,1,4340944090072,0,2,21,-3223882642556,7,3703353040,31,5,1,4340018251812,0,2]) ++ ([23,4629191300,15,4629191300,47,5,1,4340018251812,0,1,15,4629191300,63,6,1,5140458971365,0,2,47,-4802644317318,31,-4802644317318,127,7,1,1114000178945,0,1,63,28185211546940,191,7,1,4310387826778,0,1,63,5810498012109,255,8,1,283929034358,0,2,191,32211670339360,127,6640569156696] ++ ([263,4,1,4057940893974,0,1,7,1135716137432,271,5,1,4057015055714,0,2,263,4629191300,15,1419645171790,279,5,1,4057015055714,0,2,263,4629191300,23,1419645171790,287,6,1,4056089217454,0,3,279,5555029560,271,5555029560,31,1703574206148,303,6,1,4056089217454,0,2,271,5555029560] ++ [47,1703574206148,319,7,1,4856529937007,0,3,303,-5603085036871,287,-5603085036871,63,1987503240506,383,8,1,830071144587,0,2,319,32211670339360,127,2271432274864,447,8,1,4026458792420,0,2,319,6640569156696,191,2271432274864,511,9,1,0,0,3,447,36238129131780,383,7470640301283,255,2555361309222])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511],25,511,-32409393891737,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3537750944213,0,29364799273844,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] [⟨1,3536825105953,0,29363873435584,[(0, 925838260)],[1,3,5,7,11,15,21,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3536825105953,0,29363873435584,[(0, 925838260)],[2,3,7,11,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,3535899267693,0,29362021759064,[(2, 1851676520),(1, 1851676520)],[3,7,11,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3535899267693,0,29362021759064,[(1, 1851676520)],[5,7,15,21,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4341869928332,0,32586830239880,[(5, -2417911981917),(3, -2417911981917)],[7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3534973429433,0,29359244244284,[(3, 2777514780)],[11,15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4340944090072,0,32583126886840,[(11, -3223882642556),(7, 3703353040)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3534973429433,0,29359244244284,[(5, 2777514780)],[21,23,31,63,127,191,255,279,287,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4340944090072,0,32583126886840,[(21, -3223882642556),(7, 3703353040)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4340018251812,0,32578497695540,[(23, 4629191300),(15, 4629191300)],[31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4340018251812,0,32578497695540,[(15, 4629191300)],[47,63,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5140458971365,0,37381142012858,[(47, -4802644317318),(31, -4802644317318)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1114000178945,0,9195930465918,[(63, 28185211546940)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,4310387826778,0,34767031648582,[(63, 5810498012109)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,283929034358,0,2555361309222,[(191, 32211670339360),(127, 6640569156696)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4057940893974,0,34089409824632,[(7, 1135716137432)],[263,271,279,287,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,4057015055714,0,34084780633332,[(263, 4629191300),(15, 1419645171790)],[271,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4057015055714,0,34084780633332,[(263, 4629191300),(23, 1419645171790)],[279,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,4056089217454,0,34079225603772,[(279, 5555029560),(271, 5555029560),(31, 1703574206148)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,4056089217454,0,34079225603772,[(271, 5555029560),(47, 1703574206148)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4856529937007,0,39682310640643,[(303, -5603085036871),(287, -5603085036871),(63, 1987503240506)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨22,830071144587,0,7470640301283,[(319, 32211670339360),(127, 2271432274864)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,4026458792420,0,36238129131780,[(319, 6640569156696),(191, 2271432274864)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 36238129131780),(383, 7470640301283),(255, 2555361309222)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(24, 158, 257743866814875),(23, 65, -2087361605443279),(22, 65, -469989455639781),(21, 51, -1980479412111974),(20, 13, -436804702061692),(19, 24, -805487364712716),(18, 7, -235464164925501),(17, 8, -269672241258444),(16, 3, -101066436664326),(15, 28, -97525201909376),(14, 14, -477351272170897),(13, 14, -164105282683263),(12, 14, -558698244340423),(11, 5, -175694772070468),(10, 9, -315766451827503),(9, 4, -140090196522235),(8, 1, -32403838862177),(7, 5, -175717918026968),(6, 2, -64807677724354),(5, 3, -104473585076622),(4, 1, -32406616376957),(3, 2, -64813232753914),(2, 1, -32408468053477),(1, 1, -32408468053477),(0, 1, -32409393891737)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,5,[2,3,4]⟩,⟨191,0,[]⟩,⟨255,3,[1,2]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09665

namespace NOTTKernel.R09665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09665

namespace NOTTKernel.R09665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09665

namespace NOTTKernel.R09665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09665

namespace NOTTKernel.R09665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09665

namespace NOTTKernel.R09665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09665

namespace NOTTKernel.R09665
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09665
