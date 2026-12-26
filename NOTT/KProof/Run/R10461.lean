import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040830023602,[],[[24911078053670000,7,3,4],[27097518315740000,7,6,7],[23080325576930000,7,7,8],[12455539026835000000,32,8,200,1849,9245,3],[45366692890000000,1,0],[45366692890000000,1,1],[45366692890000000,1,2],[45366692890000000,1,3],[45366692890000000,1,4],[45366692890000000,1,5],[45366692890000000,1,6],[45366692890000000,1,7],[45366692890000000,1,8]]⟩
def wire : List Int := (([9,7,-20788383186119,22,0,0,0,2531937828965,0,0,1,1,0,2527401159676,0,1,0,4536669289,2,1,0,2527401159676,0,1,0,4536669289,3,2,1,2522864490387,0,2,2,9073338578,1,9073338578,5,2,1,2522864490387,0,1,1,9073338578,7,3,1,3137492666122] ++ [0,2,5,-1843884527205,3,-1843884527205,15,4,1,22683346443,0,1,7,12459237278716,23,4,1,6197725294415,0,1,7,-12240930513172,31,5,1,3756424792474,0,2,23,12206502509705,15,-18668707230155,47,5,1,18146677154,0,1,15,22683346445,63,6,1,3751888123185,0,2,47,-22402448676186]) ++ ([31,27220015734,127,7,1,364090804585,0,1,63,23714581230200,159,6,1,3579945904852,0,1,31,1058873325732,191,7,1,3575409235563,0,2,159,31756685023,63,1235352213354,255,8,1,187611916963,0,2,191,27102378548800,127,1411831100976,279,5,1,6010113377452,0,1,23,938059584815,287,6] ++ ([1,3568812875511,0,2,279,14647803011646,31,1125671501778,319,7,1,3564276206222,0,2,287,31756685023,63,1313283418741,383,8,1,176478887622,0,2,319,27102378548800,127,1500895335704,415,7,1,3392333987889,0,2,287,1235352213354,159,1313283418741,447,8,1,3387797318600,0,3,415,36293354312,319,1411831100976] ++ [191,1500895335704,511,9,1,0,0,3,447,30490175867400,383,1588309988598,255,1688507252667])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,279,287,319,383,415,447,511],22,511,-20788383186119,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2531937828965,0,15052983984139,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,279,287,319,383,415,447,511]⟩] [⟨1,2527401159676,0,15048447314850,[(0, 4536669289)],[1,3,5,7,15,23,31,47,63,127,159,191,255,279,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,2527401159676,0,15048447314850,[(0, 4536669289)],[2,3,7,15,23,31,47,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (HAppend.hAppend [⟨3,2522864490387,0,15039373976272,[(2, 9073338578),(1, 9073338578)],[3,7,15,23,31,47,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2522864490387,0,15039373976272,[(1, 9073338578)],[5,7,15,23,31,47,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3137492666122,0,16883258503477,[(5, -1843884527205),(3, -1843884527205)],[7,15,23,31,47,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,22683346443,0,4424021224761,[(7, 12459237278716)],[15,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6197725294415,0,39037509079941,[(7, -12240930513172)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3756424792474,0,26831006570236,[(23, 12206502509705),(15, -18668707230155)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,18146677154,0,4401337878316,[(15, 22683346445)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3751888123185,0,26803786554502,[(47, -22402448676186),(31, 27220015734)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,364090804585,0,3089205324302,[(63, 23714581230200)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,3579945904852,0,28822642486490,[(31, 1058873325732)],[159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨13,3575409235563,0,28790885801467,[(159, 31756685023),(63, 1235352213354)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,187611916963,0,1688507252667,[(191, 27102378548800),(127, 1411831100976)],[255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,6010113377452,0,43370248234067,[(23, 938059584815)],[279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3568812875511,0,28722445222421,[(279, 14647803011646),(31, 1125671501778)],[287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,3564276206222,0,28690688537398,[(287, 31756685023),(63, 1313283418741)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,176478887622,0,1588309988598,[(319, 27102378548800),(127, 1500895335704)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3392333987889,0,30526469221712,[(287, 1235352213354),(159, 1313283418741)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,3387797318600,0,30490175867400,[(415, 36293354312),(319, 1411831100976),(191, 1500895335704)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 30490175867400),(383, 1588309988598),(255, 1688507252667)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255,279,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(21, 99, 436498452180210),(20, 48, -1120115399173092),(19, 15, -334603317663732),(18, 27, 17580921407112),(17, 18, -445303304291922),(16, 9, -205510787953296),(15, 3, -101764585901442),(14, 24, -7904055445164),(13, 15, -388679567385246),(12, 6, -148090400143068),(11, 9, -38466646200702),(10, 9, -251897877272502),(9, 3, -30410211240888),(8, 6, -154443640097460),(7, 3, -104578764655887),(6, 3, -30478261280223),(5, 3, -67855973116371),(4, 1, -20774773178252),(3, 2, -41549546356504),(2, 1, -20783846516830),(1, 1, -20783846516830),(0, 1, -20788383186119)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10461

namespace NOTTKernel.R10461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10461

namespace NOTTKernel.R10461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10461

namespace NOTTKernel.R10461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10461

namespace NOTTKernel.R10461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10461

namespace NOTTKernel.R10461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10461

namespace NOTTKernel.R10461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10461
