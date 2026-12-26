import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,63,85],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048476454103,[],[[47007568998990000,7,5,6],[6038724728810000000,1,7],[26829426761590000000,1,8],[2023200496418000000000,5,6,8],[53862726780000000,1,0],[53862726780000000,1,1],[53862726780000000,1,2],[53862726780000000,1,3],[53862726780000000,1,4],[53862726780000000,1,5],[53862726780000000,1,6]]⟩
def wire : List Int := (([9,7,-32083568270900,28,0,0,0,3324519057785,0,0,1,1,0,3319132785107,0,1,0,5386272678,2,1,0,3319132785107,0,1,0,5386272678,3,2,1,3313746512429,0,2,2,10772545356,1,10772545356,5,2,1,6505320136317,0,1,1,-6372374702420,7,3,1,6499933863639] ++ ([0,2,5,16158818034,3,-9558562053630,11,3,1,3308360239751,0,1,3,16158818034,15,4,1,6494547590961,0,2,11,-12744749404840,7,21545090712,21,3,1,6499933863639,0,1,5,16158818034,23,4,1,6494547590961,0,2,21,21545090712,7,21545090712,31,5,1,6489161318283,0,2] ++ [23,26931363390,15,26931363390,47,5,1,620031290915,0,1,15,29372581500230,63,6,1,614645018237,0,2,47,32317636068,31,35247097800276,69,3,1,7154289770702,0,1,5,-1946908903155,71,4,1,7148903498024,0,2,69,21545090712,7,-2595878537540,79,5,1,7143517225346,0,2,71,26931363390])) ++ ([15,-3244848171925,85,4,1,7148903498024,0,2,69,21545090712,21,-2595878537540,87,5,1,7143517225346,0,3,85,26931363390,71,26931363390,23,-3244848171925,95,6,1,7138130952668,0,3,87,32317636068,79,32317636068,31,-3893817806310,111,6,1,1269000925300,0,2,79,35247097800276,47,-3893817806310,127,7] ++ ([1,1263614652622,0,3,111,37703908746,95,41121614100322,63,-4542787440695,191,7,1,10772545356,0,1,63,4227107310167,255,8,1,659742179741,0,2,191,-5191757075080,127,4830979783048,341,5,1,6489161318283,0,1,85,3298710898705,343,6,1,6483775045605,0,2,341,32317636068,87,3958453078446,351,7] ++ [1,6478388772927,0,2,343,37703908746,95,4618195258187,383,8,1,603872472881,0,2,351,46996130400368,127,5277937437928,511,9,1,0,0,2,383,5434852255929,255,5937679617669])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,341,343,351,383,511],28,511,-32083568270900,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3324519057785,0,21665497220282,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,341,343,351,383,511]⟩] (HAppend.hAppend [⟨1,3319132785107,0,21660110947604,[(0, 5386272678)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,341,343,351,383,511]⟩] [⟨2,3319132785107,0,21660110947604,[(0, 5386272678)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩])) (HAppend.hAppend [⟨3,3313746512429,0,21649338402248,[(2, 10772545356),(1, 10772545356)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6505320136317,0,34415632897800,[(1, -6372374702420)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,341,343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6499933863639,0,34399474079766,[(5, 16158818034),(3, -9558562053630)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3308360239751,0,21633179584214,[(3, 16158818034)],[11,15,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6494547590961,0,34377928989054,[(11, -12744749404840),(7, 21545090712)],[15,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6499933863639,0,40268604107134,[(5, 16158818034)],[21,23,31,63,85,87,95,127,191,255,341,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6494547590961,0,40247059016422,[(21, 21545090712),(7, 21545090712)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6489161318283,0,40220127653032,[(23, 26931363390),(15, 26931363390)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,620031290915,0,5005347488824,[(15, 29372581500230)],[47,63,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,614645018237,0,4973029852756,[(47, 32317636068),(31, 35247097800276)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,7154289770702,0,46046067856981,[(5, -1946908903155)],[69,71,79,85,87,95,111,127,255,341,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,7148903498024,0,46024522766269,[(69, 21545090712),(7, -2595878537540)],[71,79,87,95,111,127,255,343,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,7143517225346,0,45997591402879,[(71, 26931363390),(15, -3244848171925)],[79,95,111,127,255,351,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,7148903498024,0,51893652793637,[(69, 21545090712),(21, -2595878537540)],[85,87,95,127,255,341,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,7143517225346,0,51866721430247,[(85, 26931363390),(71, 26931363390),(23, -3244848171925)],[87,95,127,255,343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,7138130952668,0,51834403794179,[(87, 32317636068),(79, 32317636068),(31, -3893817806310)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1269000925300,0,10750493602603,[(79, 35247097800276),(47, -3893817806310)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1263614652622,0,10712789693857,[(111, 37703908746),(95, 41121614100322),(63, -4542787440695)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,10772545356,0,745922542589,[(63, 4227107310167)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,659742179741,0,5937679617669,[(191, -5191757075080),(127, 4830979783048)],[255,511]⟩])) (HAppend.hAppend (List.replicate 85 (default : Site)) (HAppend.hAppend [⟨23,6489161318283,0,52501004201111,[(85, 3298710898705)],[341,343,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6483775045605,0,52468686565043,[(341, 32317636068),(87, 3958453078446)],[343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6478388772927,0,52430982656297,[(343, 37703908746),(95, 4618195258187)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,603872472881,0,5434852255929,[(351, 46996130400368),(127, 5277937437928)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,0,0,0,[(383, 5434852255929),(255, 5937679617669)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,341,343,351,383]⟩
def initial : Sparse.Cells := [(27, 166, 855344540986715),(26, 96, 199040685197543),(25, 40, -1556230933848889),(24, 12, -459268065956485),(23, 2, -74808775135823),(22, 70, -281079534016842),(21, 14, -58791709324154),(20, 56, -420138093492256),(19, 14, -163776125160902),(18, 28, -1226724782026592),(17, 10, -424108456877258),(16, 2, -81406196933233),(15, 9, -397180118130178),(14, 4, -169849897021305),(13, 1, -40397465603797),(12, 14, -117971211666492),(11, 5, -64350798201658),(10, 9, -371005881847658),(9, 4, -160034558415360),(8, 1, -38434397882608),(7, 5, -211213705702808),(6, 2, -64102501269664),(5, 3, -121686340895600),(4, 1, -38450556700642),(3, 2, -64134818905732),(2, 1, -32078181998222),(1, 1, -32078181998222),(0, 1, -32083568270900)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,17,[]⟩,⟨5,4,[]⟩,⟨7,5,[]⟩,⟨11,16,[]⟩,⟨15,13,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,14,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩]
def batchB011 : List Choice := [⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨341,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB011)⟩
end NOTTKernel.R09120

namespace NOTTKernel.R09120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09120

namespace NOTTKernel.R09120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09120

namespace NOTTKernel.R09120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09120

namespace NOTTKernel.R09120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09120

namespace NOTTKernel.R09120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09120

namespace NOTTKernel.R09120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB011)
end NOTTKernel.R09120

namespace NOTTKernel.R09120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,63,85],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09120
