import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006669143325,[],[[90220951437600000,3,6,7,6],[41012762744600000,7,7,8],[249825710558200000000,26,8,20,177],[7410159250000000,1,0],[7410159250000000,1,1],[7410159250000000,1,2],[7410159250000000,1,3],[7410159250000000,1,4],[7410159250000000,1,5],[7410159250000000,1,6],[7410159250000000,1,7],[7410159250000000,1,8]]⟩
def wire : List Int := (([9,1,-42496810617971,26,0,0,0,5003183354487,0,0,1,1,1,5002442338562,0,1,0,741015925,2,1,1,5002442338562,0,1,0,741015925,3,2,1,5001701322637,0,2,2,1482031850,1,1482031850,5,2,1,5001701322637,0,1,1,1482031850,7,3,1,5000960306712] ++ ([0,2,5,2223047775,3,2223047775,11,3,1,5000960306712,0,1,3,2223047775,15,4,1,5084124775624,0,2,11,-332657875648,7,-332657875648,21,3,1,5000960306712,0,1,5,2223047775,23,4,1,6019591508805,0,2,21,-4074524808372,7,-4074524808372,31,5,1,6102755977717,0,2] ++ [23,-415822344560,15,-5093156010465,47,5,1,5083383759699,0,1,15,3705079625,63,6,1,6102014961792,0,2,47,-6111787212558,31,4446095550,79,5,1,4097268760487,0,1,15,4934280075685,95,6,1,5115899962580,0,2,79,-6111787212558,31,5921136090822,111,6,1,4096527744562,0,2,79,4446095550])) ++ ([47,5921136090822,127,7,1,5115158946655,0,3,111,-7130418414651,95,5187111475,63,6907992105959,191,7,1,1882834967766,0,1,63,29534259958182,255,8,1,895978952629,0,2,191,7894848121096,127,33753439952208,279,5,1,5123612556176,0,1,23,4479894763145,287,6,1,5206777025088,0,2,279,-498986813472] ++ ([31,5375873715774,319,7,1,5206036009163,0,2,287,5187111475,63,6271852668403,351,7,1,4219921009951,0,2,287,6907992105959,95,6271852668403,383,8,1,4219179994026,0,3,351,5928127400,319,7894848121096,127,7167831621032,447,8,1,986856015137,0,2,319,33753439952208,191,7167831621032,511,9,1,0] ++ [0,3,447,8881704136233,383,37972619946234,255,8063810573661])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511],26,511,-42496810617971,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5003183354487,0,39056624739908,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5002442338562,0,39055883723983,[(0, 741015925)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩] [⟨2,5002442338562,0,39055883723983,[(0, 741015925)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5001701322637,0,39054401692133,[(2, 1482031850),(1, 1482031850)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5001701322637,0,39054401692133,[(1, 1482031850)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5000960306712,0,39052178644358,[(5, 2223047775),(3, 2223047775)],[7,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,5000960306712,0,39052178644358,[(3, 2223047775)],[11,15,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5084124775624,0,39384836520006,[(11, -332657875648),(7, -332657875648)],[15,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5000960306712,0,41007017595557,[(5, 2223047775)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6019591508805,0,45081542403929,[(21, -4074524808372),(7, -4074524808372)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6102755977717,0,45497364748489,[(23, -415822344560),(15, -5093156010465)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,5083383759699,0,39381131440381,[(15, 3705079625)],[47,63,111,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,6102014961792,0,45492918652939,[(47, -6111787212558),(31, 4446095550)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4097268760487,0,34691278206768,[(15, 4934280075685)],[79,95,111,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5115899962580,0,41822437637344,[(79, -6111787212558),(31, 5921136090822)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,4096527744562,0,34686832111218,[(79, 4446095550),(47, 5921136090822)],[111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5115158946655,0,41817250525869,[(111, -7130418414651),(95, 5187111475),(63, 6907992105959)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,1882834967766,0,15958658694757,[(63, 29534259958182)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨18,895978952629,0,8063810573661,[(191, 7894848121096),(127, 33753439952208)],[255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,5123612556176,0,42141344386444,[(23, 4479894763145)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,5206777025088,0,42640331199916,[(279, -498986813472),(31, 5375873715774)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,5206036009163,0,42635144088441,[(287, 5187111475),(63, 6271852668403)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4219921009951,0,37978548073634,[(287, 6907992105959),(95, 6271852668403)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4219179994026,0,37972619946234,[(351, 5928127400),(319, 7894848121096),(127, 7167831621032)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,986856015137,0,8881704136233,[(319, 33753439952208),(191, 7167831621032)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 8881704136233),(383, 37972619946234),(255, 8063810573661)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 185, 186846089970962),(24, 41, -380731763279451),(23, 92, -3229018715458444),(22, 27, -966117127692881),(21, 27, -1133756677558921),(20, 13, -549482800826596),(19, 4, -168347978270592),(18, 52, -480352485760596),(17, 14, -258667607124594),(16, 38, -1614843470515250),(15, 10, -373932387272280),(14, 14, -594244161601394),(13, 5, -189453711611920),(12, 14, -672147246539142),(11, 5, -214106586592220),(10, 9, -427521738744082),(9, 4, -186267557323172),(8, 1, -42492364522421),(7, 5, -214125111990345),(6, 2, -84984729044842),(5, 3, -127477093567263),(4, 1, -42494587570196),(3, 2, -84989175140392),(2, 1, -42496069602046),(1, 1, -42496069602046),(0, 1, -42496810617971)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07157

namespace NOTTKernel.R07157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07157

namespace NOTTKernel.R07157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07157

namespace NOTTKernel.R07157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07157

namespace NOTTKernel.R07157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07157

namespace NOTTKernel.R07157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07157

namespace NOTTKernel.R07157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07157
