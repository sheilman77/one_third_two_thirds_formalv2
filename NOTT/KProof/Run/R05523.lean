import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,13,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054163012592,[],[[144218559647800000,4,1,2],[29890397794640000,7,4,5],[278438731202900000,4,5,6],[102326233717000000000,5,3,6],[2682061078312000000,27,8688],[67703765740000000,1,0],[67703765740000000,1,1],[67703765740000000,1,2],[67703765740000000,1,3],[67703765740000000,1,4],[67703765740000000,1,5],[67703765740000000,1,6],[67703765740000000,1,7]]⟩
def wire : List Int := (([8,6,-20979629105572,28,0,0,0,2841215202323,-16092366469872,0,1,1,0,3041762170890,-16092366469872,1,0,-200546968567,2,1,1,1287268117848,0,1,0,1553947084475,3,2,1,1487815086415,0,2,2,-401093937134,1,3107894168950,5,2,1,5317815512873,-16092366469872,1,1,-4552106683966,7,3,1,3763868428398] ++ ([0,2,5,4661841253425,3,-6828160025949,9,2,1,2830339326882,-16092366469872,1,1,422845688016,11,3,1,1276392242407,0,2,9,4661841253425,3,634268532024,13,3,1,5309096065181,-16092366469872,2,9,-7436270214897,5,26158343076,15,4,1,3755148980706,0,3,13,6215788337900,11,-9915026953196,7,34877790768,23,4] ++ [1,25132435175,0,1,7,14954943972892,31,5,1,16412987483,0,2,23,43597238460,15,18693679966115,37,3,1,5312994207419,-16092366469872,1,5,14463916362,39,4,1,3759047122944,0,2,37,6215788337900,7,19285221816,45,4,1,5304274759727,-16092366469872,2,37,34877790768,13,19285221816,47,5,1,3750327675252])) ++ ([0,3,45,7769735422375,39,43597238460,15,24106527270,55,5,1,20311129721,0,2,39,18693679966115,23,24106527270,63,6,1,11591682029,0,3,55,52316686152,47,22432415959338,31,28927832724,77,4,1,7986335838038,-16092366469872,1,13,-10708959091428,79,5,1,6432388753563,0,2,77,7769735422375,15,-13386198864285] ++ ([95,6,1,2693652760340,0,2,79,22432415959338,31,-16063438637142,109,5,1,7981514532584,-16092366469872,2,77,24106527270,45,-13386198864285,111,6,1,6427567448109,0,3,109,9323682506850,79,28927832724,47,-16063438637142,127,7,1,2688831454886,0,3,111,26171151952561,95,33749138178,63,-18740678409999,207,6,1,3743557298677] ++ [0,1,79,16132988729316,223,7,1,4821305454,0,2,207,26171151952561,95,18821820184202,239,7,1,3738735993223,0,2,207,33749138178,111,18821820184202,255,8,1,0,0,3,239,29909887945784,223,38570443632,127,21510651639088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239,255],28,255,-20979629105572,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2841215202323,-16092366469872,12120186323436,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3041762170890,-16092366469872,14075227345045,[(0, -200546968567)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239,255]⟩] [⟨2,1287268117848,0,10566239238961,[(0, 1553947084475)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,1487815086415,0,10967333176095,[(2, -401093937134),(1, 3107894168950)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5317815512873,-16092366469872,22457334455469,[(1, -4552106683966)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3763868428398,0,17795493202044,[(5, 4661841253425),(3, -6828160025949)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2830339326882,-16092366469872,16237446257036,[(1, 422845688016)],[9,11,13,15,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1276392242407,0,11575605003611,[(9, 4661841253425),(3, 634268532024)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5309096065181,-16092366469872,27706420294707,[(9, -7436270214897),(5, 26158343076)],[13,15,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3755148980706,0,21490631956807,[(13, 6215788337900),(11, -9915026953196),(7, 34877790768)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,25132435175,0,2840549229152,[(7, 14954943972892)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,16412987483,0,2796951990692,[(23, 43597238460),(15, 18693679966115)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,5312994207419,-16092366469872,27731758219256,[(5, 14463916362)],[37,39,45,47,55,63,109,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3759047122944,0,21515969881356,[(37, 6215788337900),(7, 19285221816)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,5304274759727,-16092366469872,32972124610802,[(37, 34877790768),(13, 19285221816)],[45,47,63,109,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,3750327675252,0,25202389188427,[(45, 7769735422375),(39, 43597238460),(15, 24106527270)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,20311129721,0,2822289915241,[(39, 18693679966115),(23, 24106527270)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,11591682029,0,2769973229089,[(55, 52316686152),(47, 22432415959338),(31, 28927832724)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨18,7986335838038,-16092366469872,49062542009547,[(13, -10708959091428)],[77,79,95,109,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6432388753563,0,41292806587172,[(77, 7769735422375),(15, -13386198864285)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2693652760340,0,18860390627834,[(79, 22432415959338),(31, -16063438637142)],[95,127,223,255]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,7981514532584,-16092366469872,57005486098499,[(77, 24106527270),(45, -13386198864285)],[109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,6427567448109,0,47681803591649,[(109, 9323682506850),(79, 28927832724),(47, -16063438637142)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,2688831454886,0,21510651639088,[(111, 26171151952561),(95, 33749138178),(63, -18740678409999)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3743557298677,0,26209722396193,[(79, 16132988729316)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4821305454,0,38570443632,[(207, 26171151952561),(95, 18821820184202)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3738735993223,0,29909887945784,[(207, 33749138178),(111, 18821820184202)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 29909887945784),(223, 38570443632),(127, 21510651639088)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(27, 155, 889128946935874),(26, 40, -733748471373585),(25, 31, 64728407139135),(24, 10, -201998301154876),(23, 84, -1446336928097020),(22, 30, -1096742267126549),(21, 5, -275433954709972),(20, 21, -390243035099841),(19, 10, -363328188448036),(18, 2, -107502376138649),(17, 33, -126752528819231),(16, 7, -44983942313445),(15, 15, -344398067622261),(14, 3, -127821195033008),(13, 4, -92069994258393),(12, 1, -41810185311615),(11, 11, -74541181236623),(10, 3, -27760987501322),(9, 8, -196460425179601),(8, 2, -86084457955793),(7, 3, -52726009932070),(6, 1, -36849696855995),(5, 3, -72625819419998),(4, 1, -41824649227977),(3, 2, -37899057863420),(2, 1, -19425682021097),(1, 1, -37272542544011),(0, 1, -37071995575444)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,89,[]⟩]
def batchB001 : List Choice := [⟨3,59,[]⟩]
def batchB002 : List Choice := [⟨5,75,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,31,[]⟩,⟨11,5,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨23,21,[]⟩,⟨31,4,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R05523

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05523

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05523

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05523

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05523

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05523

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05523

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05523

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05523

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R05523

namespace NOTTKernel.R05523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,13,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05523
