import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,71],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10086571502489,[],[[245489137105700000,4,5,6],[2454891371057000000000,5,6,7],[2635325886830000,12,4,6],[122744568552850000000,25,7,20,173],[108214378110000000,1,0],[108214378110000000,1,1],[108214378110000000,1,2],[108214378110000000,1,3],[108214378110000000,1,4],[108214378110000000,1,5],[108214378110000000,1,6],[108214378110000000,1,7]]⟩
def wire : List Int := (([8,1,-17191246414938,28,0,0,0,2541462873543,0,0,1,1,1,2530641435732,0,1,0,10821437811,2,1,1,2530641435732,0,1,0,10821437811,3,2,1,2519819997921,0,2,2,21642875622,1,21642875622,5,2,1,5153427460791,0,1,1,-5245572050118,7,3,1,5142606022980] ++ ([0,2,5,32464313433,3,-7868358075177,11,3,1,2687714651923,0,1,3,-503683962006,15,4,1,5310500676982,0,2,11,-10491144100236,7,-671578616008,21,3,1,2507280136150,0,1,5,7938441973923,23,4,1,2496458698339,0,2,21,43285751244,7,10584589298564,31,5,1,2664353352341,0,2] ++ [23,-839473270010,15,13230736623205,43,4,1,43285751243,0,1,11,10577715602720,47,5,1,2666071776302,0,2,43,-13113930125295,15,13222144503400,63,6,1,19924451661,0,2,47,15876883947846,31,15866573404080,69,3,1,5144324446941,0,1,5,27309041550,71,4,1,5133503009130,0,2,69,43285751244])) ++ ([7,36412055400,79,5,1,5301397663132,0,2,71,-839473270010,15,45515069250,85,4,1,2498177122300,0,2,69,10584589298564,21,36412055400,87,5,1,2487355684489,0,3,85,54107189055,71,13230736623205,23,45515069250,95,6,1,2655250338491,0,3,87,-1007367924012,79,15876883947846,31,54618083100,111,6] ++ ([1,2656968762452,0,2,79,15866573404080,47,54618083100,127,7,1,10821437811,0,3,111,18523031272487,95,18511002304760,63,63721096950,199,5,1,5122681571319,0,1,71,54107189055,207,6,1,5290576225321,0,2,199,-1007367924012,79,64928626866,215,6,1,2476534246678,0,2,199,15876883947846,87,64928626866] ++ [223,7,1,2644428900680,0,3,215,-1175262578014,207,18523031272487,95,75750064677,239,7,1,2646147324641,0,2,207,18511002304760,111,75750064677,255,8,1,0,0,3,239,21169178597128,223,21155431205440,127,86571502488])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255],28,255,-17191246414938,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2541462873543,0,13019742376136,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2530641435732,0,13008920938325,[(0, 10821437811)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩] [⟨2,2530641435732,0,13008920938325,[(0, 10821437811)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend [⟨3,2519819997921,0,12987278062703,[(2, 21642875622),(1, 21642875622)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5153427460791,0,23159120458675,[(1, -5245572050118)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5142606022980,0,25761982032072,[(5, 32464313433),(3, -7868358075177)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2687714651923,0,13490962024709,[(3, -503683962006)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5310500676982,0,29247602626723,[(11, -10491144100236),(7, -671578616008)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2507280136150,0,15220678484752,[(5, 7938441973923)],[21,23,31,63,85,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2496458698339,0,15177392733508,[(21, 43285751244),(7, 10584589298564)],[23,31,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2664353352341,0,16016866003518,[(23, -839473270010),(15, 13230736623205)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,43285751243,0,2913246421989,[(11, 10577715602720)],[43,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2666071776302,0,16027176547284,[(43, -13113930125295),(15, 13222144503400)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,19924451661,0,150292599438,[(47, 15876883947846),(31, 15866573404080)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,5144324446941,0,28228902370855,[(5, 27309041550)],[69,71,79,85,87,95,111,127,199,207,215,223,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,5133503009130,0,30820942506441,[(69, 43285751244),(7, 36412055400)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,5301397663132,0,34474457755094,[(71, -839473270010),(15, 45515069250)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨17,2498177122300,0,17644313072291,[(69, 10584589298564),(21, 36412055400)],[85,87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,2487355684489,0,17590205883236,[(85, 54107189055),(71, 13230736623205),(23, 45515069250)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,2655250338491,0,18597573807248,[(87, -1007367924012),(79, 15876883947846),(31, 54618083100)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2656968762452,0,18609602774975,[(79, 15866573404080),(47, 54618083100)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,10821437811,0,86571502488,[(111, 18523031272487),(95, 18511002304760),(63, 63721096950)],[127,255]⟩] (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨22,5122681571319,0,35857052575272,[(71, 54107189055)],[199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5290576225321,0,39678462477927,[(199, -1007367924012),(79, 64928626866)],[207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2476534246678,0,19980168627426,[(199, 15876883947846),(87, 64928626866)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2644428900680,0,21155431205440,[(215, -1175262578014),(207, 18523031272487),(95, 75750064677)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2646147324641,0,21169178597128,[(207, 18511002304760),(111, 75750064677)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 21169178597128),(223, 21155431205440),(127, 86571502488)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(27, 144, 1222697551222239),(26, 29, -275130686340017),(25, 55, -594535875649456),(24, 14, -153205042465275),(23, 13, -326516730545372),(22, 4, -94477550379207),(21, 60, 309714927446520),(20, 16, -190468986791357),(19, 28, -341280834899900),(18, 10, -122884314146112),(17, 2, -26265241685053),(16, 9, -228594066111911),(15, 4, -94693979135427),(14, 1, -22398687985695),(13, 16, 25768646693505),(12, 7, -105056407897866),(11, 2, -14169500921582),(10, 9, -123112293680271),(9, 4, -55138314473562),(8, 1, -14487555053322),(7, 5, -130769769242694),(6, 2, -35324932127022),(5, 3, -72447813067176),(4, 1, -22425997027245),(3, 2, -34317564203010),(2, 1, -17180424977127),(1, 1, -17180424977127),(0, 1, -17191246414938)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06987

namespace NOTTKernel.R06987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06987

namespace NOTTKernel.R06987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06987

namespace NOTTKernel.R06987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06987

namespace NOTTKernel.R06987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06987

namespace NOTTKernel.R06987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06987

namespace NOTTKernel.R06987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,71],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06987
