import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,47,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038314022759,[],[[225697873829700000,4,4,5],[38715106308510000,7,5,6],[20910179714270000000,1,8],[1784749773064000000000,5,6,8],[42571136400000000,1,0],[42571136400000000,1,1],[42571136400000000,1,2],[42571136400000000,1,3],[42571136400000000,1,4],[42571136400000000,1,5],[42571136400000000,1,6],[42571136400000000,1,7]]⟩
def wire : List Int := (([9,7,-19694986883474,29,0,0,0,2125074880544,0,0,1,1,0,2120817766904,0,1,0,4257113640,2,1,0,2120817766904,0,1,0,4257113640,3,2,1,2116560653264,0,2,2,8514227280,1,8514227280,5,2,1,5027882445776,0,1,1,-5814129357744,7,3,1,5023625332136] ++ ([0,2,5,12771340920,3,-8721194036616,11,3,1,2112303539624,0,1,3,12771340920,15,4,1,5183676270645,0,2,11,-12285490924084,7,-640203754036,21,3,1,2602338541691,0,1,5,7276631712255,23,4,1,2598081428051,0,2,21,17028454560,7,9702175616340,31,5,1,2758132366560,0,2] ++ [23,-800254692545,15,12127719520425,47,5,1,2438315245005,0,1,15,13726805128200,63,6,1,12771340920,0,2,47,14553263424510,31,16472166153840,69,3,1,5325636416859,0,1,5,-893261913249,71,4,1,5321379303219,0,2,69,17028454560,7,-1191015884332,79,5,1,5481430241728,0,2,71,-800254692545])) ++ ([15,-1488769855415,85,4,1,2900092512774,0,2,69,9702175616340,21,-1191015884332,87,5,1,2895835399134,0,3,85,21285568200,71,12127719520425,23,-1488769855415,95,6,1,3055886337643,0,3,87,-960305631054,79,14553263424510,31,-1786523826498,111,6,1,2736069216088,0,2,79,16472166153840,47,-1786523826498,127,7] ++ ([1,310525312003,0,3,111,16978807328595,95,19217527179480,63,-2084277797581,175,6,1,2434058131365,0,1,47,25542681840,191,7,1,8514227280,0,2,175,16978807328595,63,29799795480,239,7,1,2731812102448,0,2,175,-2084277797581,111,29799795480,255,8,1,306268198363,0,3,239,19404351232680,191,-2382031768664] ++ [127,34056909120,367,7,1,2429801017725,0,1,111,2143877388541,383,8,1,4257113640,0,2,367,19404351232680,127,2450145586904,495,8,1,2425543904085,0,2,367,34056909120,239,2450145586904,511,9,1,0,0,3,495,21829895136765,383,38314022760,255,2756413785267])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,367,383,495,511],29,511,-19694986883474,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2125074880544,0,16424302122549,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend [⟨1,2120817766904,0,16420045008909,[(0, 4257113640)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,367,383,495,511]⟩] [⟨2,2120817766904,0,16420045008909,[(0, 4257113640)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,367,383,495,511]⟩])) (HAppend.hAppend [⟨3,2116560653264,0,16411530781629,[(2, 8514227280),(1, 8514227280)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5027882445776,0,23369753440193,[(1, -5814129357744)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5023625332136,0,25778268889718,[(5, 12771340920),(3, -8721194036616)],[7,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2112303539624,0,16398759440709,[(3, 12771340920)],[11,15,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5183676270645,0,28684250364793,[(11, -12285490924084),(7, -640203754036)],[15,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2602338541691,0,16093121727938,[(5, 7276631712255)],[21,23,31,63,85,87,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2598081428051,0,16076093273378,[(21, 17028454560),(7, 9702175616340)],[23,31,63,87,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2758132366560,0,16876347965923,[(23, -800254692545),(15, 12127719520425)],[31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2438315245005,0,14957445236593,[(15, 13726805128200)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,12771340920,0,404181812083,[(47, 14553263424510),(31, 16472166153840)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5325636416859,0,30469142342630,[(5, -893261913249)],[69,71,79,85,87,95,111,127,239,255,367,383,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,5321379303219,0,32873400678515,[(69, 17028454560),(7, -1191015884332)],[71,79,87,95,111,127,239,255,367,383,495,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5481430241728,0,35939433092099,[(71, -800254692545),(15, -1488769855415)],[79,95,111,127,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,2900092512774,0,20766966726290,[(69, 9702175616340),(21, -1191015884332)],[85,87,95,127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,2895835399134,0,20745681158090,[(85, 21285568200),(71, 12127719520425),(23, -1488769855415)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3055886337643,0,21705986789144,[(87, -960305631054),(79, 14553263424510),(31, -1786523826498)],[95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2736069216088,0,19467266938259,[(79, 16472166153840),(47, -1786523826498)],[111,127,239,255,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,310525312003,0,2488459609664,[(111, 16978807328595),(95, 19217527179480),(63, -2084277797581)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,2434058131365,0,17353189345198,[(47, 25542681840)],[175,191,239,255,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,8514227280,0,374382016603,[(175, 16978807328595),(63, 29799795480)],[191,255,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2731812102448,0,22160765017947,[(175, -2084277797581),(111, 29799795480)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,306268198363,0,2756413785267,[(239, 19404351232680),(191, -2382031768664),(127, 34056909120)],[255,511]⟩] (List.replicate 111 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2429801017725,0,19442665255440,[(111, 2143877388541)],[367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,4257113640,0,38314022760,[(367, 19404351232680),(127, 2450145586904)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨27,2425543904085,0,21829895136765,[(367, 34056909120),(239, 2450145586904)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(495, 21829895136765),(383, 38314022760),(255, 2756413785267)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,367,383,495]⟩
def initial : Sparse.Cells := [(28, 197, 804901490846732),(27, 33, -434739575452157),(26, 70, 237512471047992),(25, 14, -181191506815956),(24, 94, 19957178329354),(23, 19, -300577631515057),(22, 19, -14631354622417),(21, 5, -79367649408342),(20, 56, 9834907739804),(19, 14, -211205790255530),(18, 28, -504998537470532),(17, 10, -177173445168704),(16, 2, -36115188724142),(15, 9, -271027303690058),(14, 4, -112253047184261),(13, 1, -26398121040827),(12, 14, -20574938993770),(11, 5, -79495362817542),(10, 9, -162095388683338),(9, 4, -71403579056741),(8, 1, -18228227415323),(7, 5, -148129388458542),(6, 2, -39338888403268),(5, 3, -82298906944998),(4, 1, -25504859127578),(3, 2, -39364431085108),(2, 1, -19690729769834),(1, 1, -19690729769834),(0, 1, -19694986883474)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,4,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09078

namespace NOTTKernel.R09078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09078

namespace NOTTKernel.R09078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09078

namespace NOTTKernel.R09078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09078

namespace NOTTKernel.R09078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09078

namespace NOTTKernel.R09078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09078

namespace NOTTKernel.R09078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09078
