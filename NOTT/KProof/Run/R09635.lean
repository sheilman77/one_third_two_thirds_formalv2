import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036428977557,[],[[37805819471930000,7,6,7],[31636237675650000,7,7,8],[305579428524200000,6,8],[40476641730000000,1,0],[40476641730000000,1,1],[40476641730000000,1,2],[40476641730000000,1,3],[40476641730000000,1,4],[40476641730000000,1,5],[40476641730000000,1,6],[40476641730000000,1,7],[40476641730000000,1,8]]⟩
def wire : List Int := (([9,7,-30623627666630,29,0,0,0,3092223262797,0,0,1,1,0,3088175598624,0,1,0,4047664173,2,1,0,3088175598624,0,1,0,4047664173,3,2,1,4154635490407,0,2,2,-2132919783566,1,-2132919783566,5,2,1,3084127934451,0,1,1,8095328346,7,3,1,4150587826234] ++ ([0,2,5,-3199379675349,3,12142992519,11,3,1,4150587826234,0,1,3,12142992519,15,4,1,4146540162061,0,2,11,16190656692,7,16190656692,21,3,1,3080080270278,0,1,5,12142992519,23,4,1,4146540162061,0,2,21,-4265839567132,7,16190656692,31,5,1,5082156140863,0,2] ++ [23,-4678079894010,15,-4678079894010,47,5,1,4142492497888,0,1,15,20238320865,63,6,1,5078108476690,0,2,47,-5613695872812,31,24285985038,127,7,1,353815222350,0,1,63,33070052780380,159,6,1,4908747968890,0,1,31,1040449031838,191,7,1,4904700304717,0,2,159,28333649211,63,1213857203811])) ++ ([255,8,1,180407050377,0,2,191,37794346034720,127,1387265375784,259,3,1,3974228440030,0,1,3,541221151131,263,4,1,3970180775857,0,2,259,16190656692,7,721628201508,267,4,1,3970180775857,0,2,259,16190656692,11,721628201508,271,5,1,3966133111684,0,3,267,20238320865,263,20238320865] ++ ([15,902035251885,279,5,1,3966133111684,0,2,263,20238320865,23,902035251885,287,6,1,4901749090486,0,3,279,-5613695872812,271,-5613695872812,31,1082442302262,303,6,1,3962085447511,0,2,271,24285985038,47,1082442302262,319,7,1,4897701426313,0,3,303,-6549311851614,287,28333649211,63,1262849352639,383,8] ++ [1,173408171973,0,2,319,37794346034720,127,1443256403016,415,7,1,4728340918513,0,2,287,1213857203811,159,1262849352639,447,8,1,4724293254340,0,3,415,32381313384,319,1387265375784,191,1443256403016,511,9,1,0,0,3,447,42518639289060,383,1560673547757,255,1623663453393])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,259,263,267,271,279,287,303,319,383,415,447,511],29,511,-30623627666630,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3092223262797,0,27178635240087,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,259,263,267,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend [⟨1,3088175598624,0,27174587575914,[(0, 4047664173)],[1,3,5,7,11,15,21,23,31,47,63,127,159,191,255,259,263,267,271,279,287,303,319,383,415,447,511]⟩] [⟨2,3088175598624,0,28375939044851,[(0, 4047664173)],[2,3,7,11,15,23,31,47,63,127,159,191,255,259,263,267,271,279,287,303,319,383,415,447,511]⟩])) (HAppend.hAppend [⟨3,4154635490407,0,30508858828417,[(2, -2132919783566),(1, -2132919783566)],[3,7,11,15,23,31,47,63,127,159,191,255,259,263,267,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3084127934451,0,27166492247568,[(1, 8095328346)],[5,7,15,21,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4150587826234,0,30496715835898,[(5, -3199379675349),(3, 12142992519)],[7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4150587826234,0,30496715835898,[(3, 12142992519)],[11,15,31,47,63,127,159,191,255,267,271,287,303,319,383,415,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4146540162061,0,30480525179206,[(11, 16190656692),(7, 16190656692)],[15,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3080080270278,0,27154349255049,[(5, 12142992519)],[21,23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4146540162061,0,31420188822181,[(21, -4265839567132),(7, 16190656692)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5082156140863,0,36098268716191,[(23, -4678079894010),(15, -4678079894010)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4142492497888,0,30460286858341,[(15, 20238320865)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5078108476690,0,36073982731153,[(47, -5613695872812),(31, 24285985038)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,353815222350,0,3003929950773,[(63, 33070052780380)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,4908747968890,0,39446343137324,[(31, 1040449031838)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4904700304717,0,39418009488113,[(159, 28333649211),(63, 1213857203811)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,180407050377,0,1623663453393,[(191, 37794346034720),(127, 1387265375784)],[255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3974228440030,0,32866422693458,[(3, 541221151131)],[259,263,267,271,279,287,303,319,383,415,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3970180775857,0,32850232036766,[(259, 16190656692),(7, 721628201508)],[263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3970180775857,0,32850232036766,[(259, 16190656692),(11, 721628201508)],[267,271,287,303,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,3966133111684,0,32829993715901,[(267, 20238320865),(263, 20238320865),(15, 902035251885)],[271,287,303,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3966133111684,0,33769657358876,[(263, 20238320865),(23, 902035251885)],[279,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,4901749090486,0,39383353231688,[(279, -5613695872812),(271, -5613695872812),(31, 1082442302262)],[287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3962085447511,0,32805707730863,[(271, 24285985038),(47, 1082442302262)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,4897701426313,0,39355019582477,[(303, -6549311851614),(287, 28333649211),(63, 1262849352639)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,173408171973,0,1560673547757,[(319, 37794346034720),(127, 1443256403016)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,4728340918513,0,42551020602444,[(287, 1213857203811),(159, 1262849352639)],[415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,4724293254340,0,42518639289060,[(415, 32381313384),(319, 1387265375784),(191, 1443256403016)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 42518639289060),(383, 1560673547757),(255, 1623663453393)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,159,191,255,259,263,267,271,279,287,303,319,383,415,447]⟩
def initial : Sparse.Cells := [(28, 245, 938830779865990),(27, 129, -4656508973626307),(26, 41, -1483463640787654),(25, 79, -43632093039954),(24, 65, -2450108617228667),(23, 19, -608781450855391),(22, 32, -1202134512268677),(21, 9, -291915723891595),(20, 14, -449943519521542),(19, 4, -128427633140392),(18, 5, -161516869288344),(17, 2, -64422557269784),(16, 37, -29301379804833),(15, 23, -847631496154058),(14, 9, -331538203214680),(13, 14, -70361557710311),(12, 14, -533342296635631),(11, 5, -164590146635691),(10, 9, -340902244501222),(9, 4, -134108187215116),(8, 1, -30599341681592),(7, 5, -164691338240016),(6, 2, -65480713587008),(5, 3, -99291577936468),(4, 1, -30611484674111),(3, 2, -65504999572046),(2, 1, -30619580002457),(1, 1, -30619580002457),(0, 1, -30623627666630)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,4,[1]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09635

namespace NOTTKernel.R09635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09635

namespace NOTTKernel.R09635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09635

namespace NOTTKernel.R09635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09635

namespace NOTTKernel.R09635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09635

namespace NOTTKernel.R09635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09635

namespace NOTTKernel.R09635
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09635
