import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09039
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062228367405,[],[[50000000000000000,7,5,6],[40682759833990000000,1,8],[938638279646000000000,5,6,8],[69142630450000000,1,0],[69142630450000000,1,1],[69142630450000000,1,2],[69142630450000000,1,3],[69142630450000000,1,4],[69142630450000000,1,5],[69142630450000000,1,6],[69142630450000000,1,7]]⟩
def wire : List Int := (([9,7,-40805729849626,28,0,0,0,4123590087759,0,0,1,1,0,4116675824714,0,1,0,6914263045,2,1,0,4116675824714,0,1,0,6914263045,3,2,1,4109761561669,0,2,2,13828526090,1,13828526090,5,2,1,6291149841315,0,1,1,-4348948033202,7,3,1,6284235578270] ++ ([0,2,5,20742789135,3,-6523422049803,11,3,1,4102847298624,0,1,3,20742789135,15,4,1,6277321315225,0,2,11,-8697896066404,7,27657052180,21,3,1,6284235578270,0,1,5,20742789135,23,4,1,6277321315225,0,2,21,27657052180,7,27657052180,31,5,1,6270407052180,0,2] ++ [23,34571315225,15,34571315225,47,5,1,27657052180,0,1,15,31248321315225,63,6,1,20742789135,0,2,47,41485578270,31,37497985578270,69,3,1,9406959018978,0,1,5,-9347427532989,71,4,1,9400044755933,0,2,69,27657052180,7,-12463236710652,79,5,1,9393130492888,0,2,71,34571315225])) ++ ([15,-15579045888315,85,4,1,9400044755933,0,2,69,27657052180,21,-12463236710652,87,5,1,9393130492888,0,3,85,34571315225,71,34571315225,23,-15579045888315,95,6,1,9386216229843,0,3,87,41485578270,79,41485578270,31,-18694855065978,111,6,1,3143466229843,0,2,79,37497985578270,47,-18694855065978,127,7] ++ ([1,3136551966798,0,3,111,48399841315,95,43747649841315,63,-21810664243641,151,5,1,6270407052180,0,1,23,34571315225,159,6,1,6263492789135,0,2,151,41485578270,31,41485578270,191,7,1,13828526090,0,2,159,43747649841315,63,48399841315,215,6,1,9386216229843,0,2,151,-18694855065978,87,41485578270] ++ [223,7,1,9379301966798,0,3,215,48399841315,159,-21810664243641,95,48399841315,255,8,1,3129637703753,0,3,223,49997314104360,191,-24926473421304,127,55314104360,511,9,1,0,0,1,255,28166739333777])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,511],28,511,-40805729849626,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4123590087759,0,25922062159149,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,511]⟩] (HAppend.hAppend [⟨1,4116675824714,0,25915147896104,[(0, 6914263045)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,511]⟩] [⟨2,4116675824714,0,25915147896104,[(0, 6914263045)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,511]⟩])) (HAppend.hAppend [⟨3,4109761561669,0,25901319370014,[(2, 13828526090),(1, 13828526090)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6291149841315,0,34626872488598,[(1, -4348948033202)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6284235578270,0,34606129699463,[(5, 20742789135),(3, -6523422049803)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4102847298624,0,25880576580879,[(3, 20742789135)],[11,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6277321315225,0,34578472647283,[(11, -8697896066404),(7, 27657052180)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6284235578270,0,40848879699463,[(5, 20742789135)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6277321315225,0,40821222647283,[(21, 27657052180),(7, 27657052180)],[23,31,63,87,95,127,151,159,191,215,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6270407052180,0,40786651332058,[(23, 34571315225),(15, 34571315225)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,27657052180,0,3330151332058,[(15, 31248321315225)],[47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,20742789135,0,3288665753788,[(47, 41485578270),(31, 37497985578270)],[63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,9406959018978,0,65830667225127,[(5, -9347427532989)],[69,71,79,85,87,95,111,127,215,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,9400044755933,0,65803010172947,[(69, 27657052180),(7, -12463236710652)],[71,79,87,95,111,127,215,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,9393130492888,0,65768438857722,[(71, 34571315225),(15, -15579045888315)],[79,95,111,127,223,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,9400044755933,0,72045760172947,[(69, 27657052180),(21, -12463236710652)],[85,87,95,127,215,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,9393130492888,0,72011188857722,[(85, 34571315225),(71, 34571315225),(23, -15579045888315)],[87,95,127,215,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,9386216229843,0,71969703279452,[(87, 41485578270),(79, 41485578270),(31, -18694855065978)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3143466229843,0,28270453279452,[(79, 37497985578270),(47, -18694855065978)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3136551966798,0,28222053438137,[(111, 48399841315),(95, 43747649841315),(63, -21810664243641)],[127,255,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6270407052180,0,47029401332058,[(23, 34571315225)],[151,159,191,215,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6263492789135,0,46987915753788,[(151, 41485578270),(31, 41485578270)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,13828526090,0,3240265912473,[(159, 43747649841315),(63, 48399841315)],[191,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,9386216229843,0,78212453279452,[(151, -18694855065978),(87, 41485578270)],[215,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,9379301966798,0,78164053438137,[(215, 48399841315),(159, -21810664243641),(95, 48399841315)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3129637703753,0,28166739333777,[(223, 49997314104360),(191, -24926473421304),(127, 55314104360)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨27,0,0,0,[(255, 28166739333777)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255]⟩
def initial : Sparse.Cells := [(27, 138, 931753110940730),(26, 138, -2955256917120496),(25, 55, -3467107833595890),(24, 14, -849514373154226),(23, 27, -205408308890270),(22, 13, -607116872301109),(21, 4, -184621946412264),(20, 56, -1362675857843088),(19, 14, -386279123154226),(18, 28, -1728970746308452),(17, 10, -590527862260750),(16, 2, -112057791641892),(15, 9, -547943176034675),(14, 4, -231601083283784),(13, 1, -54495191152772),(12, 14, -167688482304666),(11, 5, -82343541994091),(10, 9, -423034238406355),(9, 4, -184760231673164),(8, 1, -45127020830648),(7, 5, -238585148570216),(6, 2, -81528488542712),(5, 3, -139743839051236),(4, 1, -45147763619783),(3, 2, -81569974120982),(2, 1, -40798815586581),(1, 1, -40798815586581),(0, 1, -40805729849626)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,63,[]⟩,⟨5,18,[]⟩]
def batchB002 : List Choice := [⟨7,21,[]⟩,⟨11,46,[]⟩,⟨15,25,[]⟩]
def batchB005 : List Choice := [⟨21,6,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R09039

namespace NOTTKernel.R09039
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09039

namespace NOTTKernel.R09039
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09039

namespace NOTTKernel.R09039
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09039

namespace NOTTKernel.R09039
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09039

namespace NOTTKernel.R09039
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09039

namespace NOTTKernel.R09039
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09039

namespace NOTTKernel.R09039
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R09039

namespace NOTTKernel.R09039
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09039
