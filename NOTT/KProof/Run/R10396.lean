import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010405018007,[],[[32277973246700000,7,3,4],[50700129220650000,2,6,7],[25304027662460000,7,7,8],[16138986623350000000,32,8,200,1849,9245,3],[11561131120000000,1,0],[11561131120000000,1,1],[11561131120000000,1,2],[11561131120000000,1,3],[11561131120000000,1,4],[11561131120000000,1,5],[11561131120000000,1,6],[11561131120000000,1,7],[11561131120000000,1,8]]⟩
def wire : List Int := (([9,7,-27314861013097,22,0,0,0,3238202342676,0,0,1,1,0,3237046229564,0,1,0,1156113112,2,1,0,3237046229564,0,1,0,1156113112,3,2,1,3235890116452,0,2,2,2312226224,1,2312226224,5,2,1,3235890116452,0,1,1,2312226224,7,3,1,4037003028387] ++ [0,2,5,-2403338735805,3,-2403338735805,15,4,1,5780565559,0,1,7,16124889851312,23,4,1,7892575847496,0,1,7,-15422291276436,31,5,1,3861353384668,0,2,23,20156112314140,15,-19277864095545,47,5,1,4624452447,0,1,15,5780565560,63,6,1,3860197271556,0,2,47,-23133436914654]) ++ ([31,6936678672,95,6,1,2846194687143,0,1,31,6090952185150,127,7,1,2845038574031,0,2,95,8092791784,63,7106110882675,191,7,1,1713709369061,0,1,63,15025415317465,255,8,1,698550671536,0,2,191,8121269580200,127,17171903219960,279,5,1,7194025175960,0,1,23,3492753357680,287,6] ++ ([1,3162802713132,0,2,279,24187334776968,31,4191304029216,319,7,1,3161646600020,0,2,287,8092791784,63,4889854700752,351,7,1,2147644015607,0,2,287,7106110882675,95,4889854700752,383,8,1,2146487902495,0,3,351,9248904896,319,8121269580200,127,5588405372288,447,8,1,1015158697525,0,2,319,17171903219960] ++ [191,5588405372288,511,9,1,0,0,3,447,9136428277725,383,19318391122455,255,6286956043824])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511],22,511,-27314861013097,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3238202342676,0,20031004047238,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] [⟨1,3237046229564,0,20029847934126,[(0, 1156113112)],[1,3,5,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,3237046229564,0,20029847934126,[(0, 1156113112)],[2,3,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,3235890116452,0,20027535707902,[(2, 2312226224),(1, 2312226224)],[3,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3235890116452,0,20027535707902,[(1, 2312226224)],[5,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4037003028387,0,22430874443707,[(5, -2403338735805),(3, -2403338735805)],[7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5780565559,0,6305984592395,[(7, 16124889851312)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,7892575847496,0,49596689934301,[(7, -15422291276436)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3861353384668,0,29440577620161,[(23, 20156112314140),(15, -19277864095545)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4624452447,0,6300204026835,[(15, 5780565560)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3860197271556,0,29433640941489,[(47, -23133436914654),(31, 6936678672)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,2846194687143,0,23466952055568,[(31, 6090952185150)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,2845038574031,0,23458859263784,[(95, 8092791784),(63, 7106110882675)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨13,1713709369061,0,14408225624024,[(63, 15025415317465)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,698550671536,0,6286956043824,[(191, 8121269580200),(127, 17171903219960)],[255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,7194025175960,0,50503759066437,[(23, 3492753357680)],[279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3162802713132,0,26316424289469,[(279, 24187334776968),(31, 4191304029216)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,3161646600020,0,26308331497685,[(287, 8092791784),(63, 4889854700752)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,2147644015607,0,19327640027351,[(287, 7106110882675),(95, 4889854700752)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2146487902495,0,19318391122455,[(351, 9248904896),(319, 8121269580200),(127, 5588405372288)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,1015158697525,0,9136428277725,[(319, 17171903219960),(191, 5588405372288)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 9136428277725),(383, 19318391122455),(255, 6286956043824)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(21, 99, 109735378051320),(20, 27, -229382099409858),(19, 48, -811324493620104),(18, 15, -244474836373245),(17, 18, -440344021849920),(16, 9, -200768827555749),(15, 3, -124932807984966),(14, 24, -174411311346909),(13, 9, -148427983869810),(12, 15, -356653301998299),(11, 6, -137000134966083),(10, 9, -283656721726995),(9, 3, -40752182978082),(8, 6, -173545848076983),(7, 3, -135411068058006),(6, 3, -40769524674762),(5, 3, -89144194228698),(4, 1, -27311392673761),(3, 2, -54622785347522),(2, 1, -27313704899985),(1, 1, -27313704899985),(0, 1, -27314861013097)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,7,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10396

namespace NOTTKernel.R10396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10396

namespace NOTTKernel.R10396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10396

namespace NOTTKernel.R10396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10396

namespace NOTTKernel.R10396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10396

namespace NOTTKernel.R10396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10396

namespace NOTTKernel.R10396
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10396
