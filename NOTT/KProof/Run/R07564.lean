import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,5,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007329126889,[],[[400798222405600000,0,3,4],[508799315190800000,0,4,5],[4520123120180000,7,5,6],[22600615600900000000,25,6,20,157],[10470181270000000,1,0],[10470181270000000,1,1],[10470181270000000,1,2],[10470181270000000,1,3],[10470181270000000,1,4],[10470181270000000,1,5],[10470181270000000,1,6]]⟩
def wire : List Int := (([7,1,-6472319860685,25,0,0,0,459341438906,0,0,1,1,1,458294420779,0,1,0,1047018127,2,1,1,458294420779,0,1,0,1047018127,3,2,1,457247402652,0,2,2,2094036254,1,2094036254,5,2,1,569595062805,0,1,1,-222601284052,7,3,1,568548044678] ++ ([0,2,5,3141054381,3,-333901926078,15,4,1,567501026551,0,1,7,4188072508,19,3,1,456200384525,0,1,3,4011123278437,23,4,1,567501026551,0,2,19,-445202568104,7,4012170296564,31,5,1,566454008424,0,2,23,5235090635,15,5235090635,37,3,1,4188072508,0,1] ++ [5,6784214122799,39,4,1,3141054381,0,2,37,4188072508,7,7349621113096,47,5,1,2094036254,0,2,39,5235090635,15,7915028103393,55,5,1,2094036254,0,2,39,4013217314691,23,2827034951485,63,6,1,1047018127,0,3,55,6282108762,47,6282108762,31,3392441941782,69,3,1,568548044678])) ++ ([0,1,5,3141054381,71,4,1,567501026551,0,2,69,4188072508,7,4188072508,79,5,1,566454008424,0,2,71,5235090635,15,5235090635,87,5,1,566454008424,0,2,71,4013217314691,23,5235090635,95,6,1,565406990297,0,3,87,6282108762,79,6282108762,31,6282108762,101,4] ++ ([1,3141054381,0,2,69,7349621113096,37,4188072508,103,5,1,2094036254,0,3,101,5235090635,71,7915028103393,39,5235090635,111,6,1,1047018127,0,3,103,6282108762,79,8480435093690,47,6282108762,119,6,1,1047018127,0,3,103,4014264332818,87,3392441941782,55,6282108762,127,7,1,0] ++ [0,4,119,7329126889,111,7329126889,95,3957848932079,63,7329126889])))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127],25,127,-6472319860685,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,459341438906,0,3078433360117,[],[0,1,2,3,5,7,15,19,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩] [⟨1,458294420779,0,3077386341990,[(0, 1047018127)],[1,3,5,7,15,19,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,458294420779,0,3077386341990,[(0, 1047018127)],[2,3,7,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,457247402652,0,3075292305736,[(2, 2094036254),(1, 2094036254)],[3,7,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,569595062805,0,3412335286195,[(1, -222601284052)],[5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,568548044678,0,3409194231814,[(5, 3141054381),(3, -333901926078)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,567501026551,0,3405006159306,[(7, 4188072508)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,456200384525,0,2395443619032,[(3, 4011123278437)],[19,23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,567501026551,0,2840646187136,[(19, -445202568104),(7, 4012170296564)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,566454008424,0,3399771068671,[(23, 5235090635),(15, 5235090635)],[31,63,95,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4188072508,0,23034398794,[(5, 6784214122799)],[37,39,47,55,63,101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,3141054381,0,18846326286,[(37, 4188072508),(7, 7349621113096)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,2094036254,0,13611235651,[(39, 5235090635),(15, 7915028103393)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2094036254,0,13611235651,[(39, 4013217314691),(23, 2827034951485)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,1047018127,0,7329126889,[(55, 6282108762),(47, 6282108762),(31, 3392441941782)],[63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,568548044678,0,3973554203984,[(5, 3141054381)],[69,71,79,87,95,101,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,567501026551,0,3969366131476,[(69, 4188072508),(7, 4188072508)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,566454008424,0,3964131040841,[(71, 5235090635),(15, 5235090635)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,566454008424,0,3399771068671,[(71, 4013217314691),(23, 5235090635)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,565406990297,0,3957848932079,[(87, 6282108762),(79, 6282108762),(31, 6282108762)],[95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨20,3141054381,0,18846326286,[(69, 7349621113096),(37, 4188072508)],[101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,2094036254,0,13611235651,[(101, 5235090635),(71, 7915028103393),(39, 5235090635)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1047018127,0,7329126889,[(103, 6282108762),(79, 8480435093690),(47, 6282108762)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,1047018127,0,7329126889,[(103, 4014264332818),(87, 3392441941782),(55, 6282108762)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 7329126889),(111, 7329126889),(95, 3957848932079),(63, 7329126889)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,19,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119]⟩
def initial : Sparse.Cells := [(24, 100, 101396715199232),(23, 28, 71060631003268),(22, 24, 24900033343560),(21, 10, 7320560618748),(20, 2, 753416109564),(19, 24, -106335869274052),(18, 9, -24958730446494),(17, 7, -47218560004214),(16, 4, -26970875319190),(15, 1, -6690733072229),(14, 24, 16226532112996),(13, 9, 17967641047938),(12, 7, 5328191224242),(11, 4, 1846496870992),(10, 1, 90339996189),(9, 8, -34309349433632),(8, 5, -14066899839243),(7, 2, -4916111055734),(6, 3, -20284330319469),(5, 3, -20296894536993),(4, 1, -6693874126610),(3, 2, -12938357612608),(2, 1, -6471272842558),(1, 1, -6471272842558),(0, 1, -6472319860685)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,64,[]⟩,⟨2,29,[]⟩]
def batchB002 : List Choice := [⟨3,21,[]⟩,⟨5,25,[]⟩,⟨7,14,[]⟩,⟨15,7,[4]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,8,[]⟩,⟨71,4,[]⟩]
def batchB016 : List Choice := [⟨79,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB016))⟩
end NOTTKernel.R07564

namespace NOTTKernel.R07564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07564

namespace NOTTKernel.R07564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07564

namespace NOTTKernel.R07564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07564

namespace NOTTKernel.R07564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07564

namespace NOTTKernel.R07564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07564

namespace NOTTKernel.R07564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07564

namespace NOTTKernel.R07564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB016))
end NOTTKernel.R07564

namespace NOTTKernel.R07564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,5,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07564
