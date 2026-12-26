import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057625444160,[],[[221649865403200000,4,4,5],[38917506729840000,7,5,6],[19530785170120000000,1,7],[1945875336492000000000,5,6,7],[72031805200000000,1,0],[72031805200000000,1,1],[72031805200000000,1,2],[72031805200000000,1,3],[72031805200000000,1,4],[72031805200000000,1,5],[72031805200000000,1,6]]⟩
def wire : List Int := (([8,7,-16392545199143,23,0,0,0,2003500780649,0,0,1,1,0,1996297600129,0,1,0,7203180520,2,1,0,1996297600129,0,1,0,7203180520,3,2,1,1989094419609,0,2,2,14406361040,1,14406361040,5,2,1,5063625487886,0,1,1,-6134655775514,7,3,1,5056422307366] ++ [0,2,5,21609541560,3,-9201983663271,11,3,1,1981891239089,0,1,3,21609541560,15,4,1,5210580228860,0,2,11,-12914755959084,7,-616631685976,21,3,1,2678562551321,0,1,5,7155188809695,23,4,1,2671359370801,0,2,21,28812722080,7,9540251746260,31,5,1,2825517292295,0,2]) ++ ([23,-770789607470,15,11925314682825,47,5,1,2399469297605,0,1,15,14055554656275,63,6,1,14406361040,0,2,47,14310377619390,31,16866665587530,69,3,1,5056422307366,0,1,5,21609541560,71,4,1,5049219126846,0,2,69,28812722080,7,28812722080,79,5,1,5203377048340,0,2,71,-770789607470] ++ ([15,36015902600,85,4,1,2671359370801,0,2,69,9540251746260,21,28812722080,87,5,1,2664156190281,0,3,85,36015902600,71,11925314682825,23,36015902600,95,6,1,2818314111775,0,3,87,-924947528964,79,14310377619390,31,43219083120,111,6,1,2392266117085,0,2,79,16866665587530,47,43219083120,127,7] ++ [1,7203180520,0,3,111,16695440555955,95,19677776518785,63,50422263640,223,7,1,2811110931255,0,1,95,50422263640,255,8,1,0,0,2,223,22488887450040,127,57625444160])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223,255],23,255,-16392545199143,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2003500780649,0,15602443107501,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223,255]⟩] [⟨1,1996297600129,0,15595239926981,[(0, 7203180520)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,1996297600129,0,15595239926981,[(0, 7203180520)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,1989094419609,0,15580833565941,[(2, 14406361040),(1, 14406361040)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5063625487886,0,23387925219635,[(1, -6134655775514)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5056422307366,0,25744175434120,[(5, 21609541560),(3, -9201983663271)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1981891239089,0,15559224024381,[(3, 21609541560)],[11,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5210580228860,0,28473979983465,[(11, -12914755959084),(7, -616631685976)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2678562551321,0,16232736409940,[(5, 7155188809695)],[21,23,31,63,85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2671359370801,0,16203923687860,[(21, 28812722080),(7, 9540251746260)],[23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2825517292295,0,16974713295330,[(23, -770789607470),(15, 11925314682825)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2399469297605,0,14418425327190,[(15, 14055554656275)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,14406361040,0,108047707800,[(47, 14310377619390),(31, 16866665587530)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,5056422307366,0,28386722082841,[(5, 21609541560)],[69,71,79,85,87,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,5049219126846,0,30735769116806,[(69, 28812722080),(7, 28812722080)],[71,79,87,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5203377048340,0,33619731587645,[(71, -770789607470),(15, 36015902600)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,2671359370801,0,18846470336581,[(69, 9540251746260),(21, 28812722080)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2664156190281,0,18810454433981,[(85, 36015902600),(71, 11925314682825),(23, 36015902600)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,2818314111775,0,19735401962945,[(87, -924947528964),(79, 14310377619390),(31, 43219083120)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2392266117085,0,16753066000115,[(79, 16866665587530),(47, 43219083120)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,7203180520,0,57625444160,[(111, 16695440555955),(95, 19677776518785),(63, 50422263640)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,2811110931255,0,22488887450040,[(95, 50422263640)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 22488887450040),(127, 57625444160)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(22, 84, 521591820830126),(21, 28, -386209960697216),(20, 56, 274885908053262),(19, 14, -144681156395531),(18, 28, -387621784079136),(17, 10, -136763610798188),(16, 2, -28294132768679),(15, 9, -232952729277849),(14, 4, -96027364258542),(13, 1, -22498388252577),(12, 14, 21769026527619),(11, 5, -63744512821052),(10, 9, -137838339036049),(9, 4, -60359467917867),(8, 1, -15364808984442),(7, 5, -134022286102427),(6, 2, -32698652232046),(5, 3, -73644226894285),(4, 1, -22519997794137),(3, 2, -32741871315166),(2, 1, -16385342018623),(1, 1, -16385342018623),(0, 1, -16392545199143)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09132

namespace NOTTKernel.R09132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09132

namespace NOTTKernel.R09132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09132

namespace NOTTKernel.R09132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09132

namespace NOTTKernel.R09132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09132

namespace NOTTKernel.R09132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09132

namespace NOTTKernel.R09132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09132
