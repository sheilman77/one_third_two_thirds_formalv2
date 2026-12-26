import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070119398377,[],[[43156941523420000,7,5,6],[13764027395810000000,1,7],[27394365123710000000,1,8],[1584048684235000000000,5,6,8],[77910442640000000,1,0],[77910442640000000,1,1],[77910442640000000,1,2],[77910442640000000,1,3],[77910442640000000,1,4],[77910442640000000,1,5],[77910442640000000,1,6]]⟩
def wire : List Int := ((([9,7,-40118238394645,36,0,0,0,4170376561799,0,0,1,1,0,4162585517535,0,1,0,7791044264,2,1,0,4162585517535,0,1,0,7791044264,3,2,1,4154794473271,0,2,2,15582088528,1,15582088528,5,2,1,6811508939071,0,1,1,-5297846843072,7,3,1,6803717894807] ++ [0,2,5,23373132792,3,-7946770264608,11,3,1,4147003429007,0,1,3,23373132792,15,4,1,6795926850543,0,2,11,-10595693686144,7,31164177056,21,3,1,6803717894807,0,1,5,23373132792,23,4,1,6795926850543,0,2,21,31164177056,7,31164177056,31,5,1,6788135806279,0,2]) ++ ([23,38955221320,15,38955221320,47,5,1,1399775872373,0,1,15,26980754890850,63,6,1,1391984828109,0,2,47,46746265584,31,32376905869020,69,3,1,7951314678679,0,1,5,-3419417218824,71,4,1,7943523634415,0,2,69,31164177056,7,-4559222958432,79,5,1,7935732590151,0,2,71,38955221320] ++ [15,-5699028698040,85,4,1,7943523634415,0,2,69,31164177056,21,-4559222958432,87,5,1,7935732590151,0,3,85,38955221320,71,38955221320,23,-5699028698040,95,6,1,7927941545887,0,3,87,46746265584,79,46746265584,31,-6838834437648,111,6,1,2539581611981,0,2,79,32376905869020,47,-6838834437648,127,7])) ++ (([1,2531790567717,0,3,111,54537309848,95,37773056847190,63,-7978640177256,151,5,1,5419524110962,0,1,23,6882013697905,159,6,1,5411733066698,0,2,151,46746265584,31,8258416437486,191,7,1,15582088528,0,2,159,37773056847190,63,9634819177067,215,6,1,6559329850570,0,2,151,-6838834437648,87,8258416437486] ++ [223,7,1,6551538806306,0,3,215,54537309848,159,-7978640177256,95,9634819177067,255,8,1,1155387828136,0,3,223,43169207825360,191,-9118445916864,127,11011221916648,327,5,1,6788135806279,0,1,71,5776939140680,335,6,1,6780344762015,0,2,327,46746265584,79,6932326968816,343,6,1,6780344762015,0,2]) ++ ([327,46746265584,87,6932326968816,351,7,1,6772553717751,0,3,343,54537309848,335,54537309848,95,8087714796952,367,7,1,1384193783845,0,2,335,37773056847190,111,8087714796952,383,8,1,1376402739581,0,3,367,62328354112,351,43169207825360,127,9243102625088,471,7,1,5403942022434,0,2,343,9634819177067,215,8087714796952] ++ [479,8,1,5396150978170,0,3,471,62328354112,351,11011221916648,223,9243102625088,511,9,1,0,0,3,479,48565358803530,383,12387624656229,255,10398490453224])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479,511],36,511,-40118238394645,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4170376561799,0,27393417449301,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479,511]⟩] [⟨1,4162585517535,0,27385626405037,[(0, 7791044264)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479,511]⟩]) (HAppend.hAppend [⟨2,4162585517535,0,27385626405037,[(0, 7791044264)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479,511]⟩] [⟨3,4154794473271,0,27370044316509,[(2, 15582088528),(1, 15582088528)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6811508939071,0,37996902179709,[(1, -5297846843072)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6803717894807,0,37973529046917,[(5, 23373132792),(3, -7946770264608)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4147003429007,0,27346671183717,[(3, 23373132792)],[11,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6795926850543,0,37942364869861,[(11, -10595693686144),(7, 31164177056)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6803717894807,0,43361888980823,[(5, 23373132792)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6795926850543,0,43330724803767,[(21, 31164177056),(7, 31164177056)],[23,31,63,87,95,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6788135806279,0,43291769582447,[(23, 38955221320),(15, 38955221320)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1399775872373,0,10961609979011,[(15, 26980754890850)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1391984828109,0,10914863713427,[(47, 46746265584),(31, 32376905869020)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,7951314678679,0,52984693074689,[(5, -3419417218824)],[69,71,79,85,87,95,111,127,215,223,255,327,335,343,351,367,383,471,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7943523634415,0,52953528897633,[(69, 31164177056),(7, -4559222958432)],[71,79,87,95,111,127,215,223,255,327,335,343,351,367,383,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,7935732590151,0,52914573676313,[(71, 38955221320),(15, -5699028698040)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,7943523634415,0,59268470703966,[(69, 31164177056),(21, -4559222958432)],[85,87,95,127,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,7935732590151,0,59229515482646,[(85, 38955221320),(71, 38955221320),(23, -5699028698040)],[87,95,127,215,223,255,343,351,383,471,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7927941545887,0,59182769217062,[(87, 46746265584),(79, 46746265584),(31, -6838834437648)],[95,127,223,255,351,383,479,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2539581611981,0,20537667807293,[(79, 32376905869020),(47, -6838834437648)],[111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2531790567717,0,21409712369872,[(111, 54537309848),(95, 37773056847190),(63, -7978640177256)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,5419524110962,0,39099847649134,[(23, 6882013697905)],[151,159,191,215,223,255,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5411733066698,0,39053101383550,[(151, 46746265584),(31, 8258416437486)],[159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,15582088528,0,1280044536360,[(159, 37773056847190),(63, 9634819177067)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,6559329850570,0,53622235588432,[(151, -6838834437648),(87, 8258416437486)],[215,223,255,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6551538806306,0,53567698278584,[(215, 54537309848),(159, -7978640177256),(95, 9634819177067)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨26,1155387828136,0,10398490453224,[(223, 43169207825360),(191, -9118445916864),(127, 11011221916648)],[255,511]⟩] (List.replicate 71 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,6788135806279,0,50269756123115,[(71, 5776939140680)],[327,335,343,351,367,383,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨28,6780344762015,0,50223009857531,[(327, 46746265584),(79, 6932326968816)],[335,351,367,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,6780344762015,0,55611369791437,[(327, 46746265584),(87, 6932326968816)],[343,351,383,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,6772553717751,0,55556832481589,[(343, 54537309848),(335, 54537309848),(95, 8087714796952)],[351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,1384193783845,0,12449953010341,[(335, 37773056847190),(111, 8087714796952)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨32,1376402739581,0,12387624656229,[(367, 62328354112),(351, 43169207825360),(127, 9243102625088)],[383,511]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,5403942022434,0,48627687157642,[(343, 9634819177067),(215, 8087714796952)],[471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,5396150978170,0,48565358803530,[(471, 62328354112),(351, 11011221916648),(223, 9243102625088)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,0,0,0,[(479, 48565358803530),(383, 12387624656229),(255, 10398490453224)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,327,335,343,351,367,383,471,479]⟩
def initial : Sparse.Cells := [(35, 414, 3150143023675642),(34, 138, -4780342654881514),(33, 28, -991128375142098),(32, 138, -987164511464778),(31, 27, -314567897918227),(30, 55, -2465330343590771),(29, 14, -623298336319558),(28, 13, -593247525921545),(27, 4, -180834651661380),(26, 138, -928853209969720),(25, 55, -2439616979859261),(24, 14, -615945514458806),(23, 27, -133103735165687),(22, 13, -513774599361655),(21, 4, -159200401674400),(20, 56, -1100869312916532),(19, 14, -325598118167480),(18, 28, -1476713003030220),(17, 10, -511973939408674),(16, 2, -98740691254314),(15, 9, -474990802041845),(14, 4, -203942408224100),(13, 1, -48827711412277),(12, 14, -245266343296440),(11, 5, -107805296758575),(10, 9, -429086930686965),(9, 4, -186728456466020),(8, 1, -45384921060661),(7, 5, -242709071212825),(6, 2, -80142984258122),(5, 3, -141468192113583),(4, 1, -45408294193453),(3, 2, -80189730523706),(2, 1, -40110447350381),(1, 1, -40110447350381),(0, 1, -40118238394645)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,11,[]⟩,⟨7,11,[]⟩,⟨11,12,[]⟩,⟨15,11,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,6,[]⟩,⟨47,11,[]⟩,⟨63,4,[]⟩]
def batchB010 : List Choice := [⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,1,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨327,0,[]⟩,⟨335,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R09027

namespace NOTTKernel.R09027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09027

namespace NOTTKernel.R09027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09027

namespace NOTTKernel.R09027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09027

namespace NOTTKernel.R09027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09027

namespace NOTTKernel.R09027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09027

namespace NOTTKernel.R09027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R09027

namespace NOTTKernel.R09027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09027
