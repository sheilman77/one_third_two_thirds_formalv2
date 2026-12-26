import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017206566024,[],[[213527368716400000,4,4,5],[39323631564180000,7,5,6],[22548505940310000000,1,7],[1679663383140000000000,5,6,7],[21508207530000000,1,0],[21508207530000000,1,1],[21508207530000000,1,2],[21508207530000000,1,3],[21508207530000000,1,4],[21508207530000000,1,5],[21508207530000000,1,6]]⟩
def wire : List Int := (([8,7,-19045625642302,20,0,0,0,2269906339300,0,0,1,1,0,2267755518547,0,1,0,2150820753,2,1,0,2267755518547,0,1,0,2150820753,3,2,1,2265604697794,0,2,2,4301641506,1,4301641506,5,2,1,2421052622220,0,1,1,-306594207346,7,3,1,2418901801467] ++ [0,2,5,6452462259,3,-459891311019,11,3,1,4920506122709,0,1,3,-7964704274745,15,4,1,5229251150808,0,2,11,-1234980112396,7,-11241397397364,21,3,1,128180189878,0,1,5,6878617297026,23,4,1,126029369125,0,2,21,8603283012,7,9171489729368,31,5,1,2936378718466,0,2]) ++ ([23,-14051746746705,15,11464362161710,47,5,1,2297174073848,0,1,15,14660385384800,63,6,1,4301641506,0,2,47,13757234594052,31,17592462461760,75,4,1,5491391692094,0,1,11,-2283542277540,79,5,1,5800136720193,0,2,75,-1543725140495,15,-2854427846925,95,6,1,3507264287851,0,2,79,13757234594052] ++ [31,-3425313416310,111,6,1,2868059643233,0,2,79,17592462461760,47,-3425313416310,127,7,1,575187210891,0,3,111,16050107026394,95,20524539538720,63,-3996198985695,239,7,1,2292872432342,0,1,111,4026310476237,255,8,1,0,0,2,239,18342979458736,127,4601497687128]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,239,255],20,255,-19045625642302,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2269906339300,0,10728791609933,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,239,255]⟩] [⟨1,2267755518547,0,10726640789180,[(0, 2150820753)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2267755518547,0,12861914476343,[(0, 2150820753)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,239,255]⟩] [⟨3,2265604697794,0,12857612834837,[(2, 4301641506),(1, 4301641506)],[3,7,11,15,23,31,47,63,75,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2421052622220,0,11033234996526,[(1, -306594207346)],[5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2418901801467,0,13317504145856,[(5, 6452462259),(3, -459891311019)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4920506122709,0,27787938567889,[(3, -7964704274745)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5229251150808,0,29022918680285,[(11, -1234980112396),(7, -11241397397364)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,128180189878,0,4154617699500,[(5, 6878617297026)],[21,23,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,126029369125,0,4146014416488,[(21, 8603283012),(7, 9171489729368)],[23,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2936378718466,0,18197761163193,[(23, -14051746746705),(15, 11464362161710)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2297174073848,0,14362533295485,[(15, 14660385384800)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4301641506,0,605298701433,[(47, 13757234594052),(31, 17592462461760)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,5491391692094,0,36700342034787,[(11, -2283542277540)],[75,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,5800136720193,0,38244067175282,[(75, -1543725140495),(15, -2854427846925)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3507264287851,0,25126037225848,[(79, 13757234594052),(31, -3425313416310)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,2868059643233,0,20651604713522,[(79, 17592462461760),(47, -3425313416310)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,575187210891,0,4601497687128,[(111, 16050107026394),(95, 20524539538720),(63, -3996198985695)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨18,2292872432342,0,18342979458736,[(111, 4026310476237)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 18342979458736),(127, 4601497687128)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(19, 54, 150776678908645),(18, 12, -145383411941097),(17, 42, -117218565514466),(16, 12, -193699137655941),(15, 16, -349724214306920),(14, 7, -224478081855491),(13, 2, -58574839464656),(12, 14, -38842344688123),(11, 5, -75241725951220),(10, 9, -190718953863003),(9, 4, -43290124809513),(8, 1, -12471451731869),(7, 5, -148543652875220),(6, 2, -54007754909576),(5, 3, -58341745548760),(4, 1, -19350069028895),(3, 2, -38078346360086),(2, 1, -19043474821549),(1, 1, -19043474821549),(0, 1, -19045625642302)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,20,[]⟩,⟨7,8,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09237

namespace NOTTKernel.R09237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09237

namespace NOTTKernel.R09237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09237

namespace NOTTKernel.R09237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09237

namespace NOTTKernel.R09237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09237

namespace NOTTKernel.R09237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09237

namespace NOTTKernel.R09237
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09237
