import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,127,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014081399333,[],[[177318851784350000,2,5,6],[29072459286250000,7,7,8],[35463770356870000000,32,8,100,953,9530,5],[15645999260000000,1,0],[15645999260000000,1,1],[15645999260000000,1,2],[15645999260000000,1,3],[15645999260000000,1,4],[15645999260000000,1,5],[15645999260000000,1,6],[15645999260000000,1,7],[15645999260000000,1,8]]⟩
def wire : List Int := (([9,7,-29955303055053,21,0,0,0,3560458435020,0,0,1,1,0,3558893835094,0,1,0,1564599926,2,1,0,3558893835094,0,1,0,1564599926,3,2,1,3557329235168,0,2,2,3129199852,1,3129199852,5,2,1,3557329235168,0,1,1,3129199852,7,3,1,3555764635242] ++ [0,2,5,4693799778,3,4693799778,11,3,1,3555764635242,0,1,3,4693799778,15,4,1,3554200035316,0,2,11,6258399704,7,6258399704,21,3,1,3555764635242,0,1,5,4693799778,23,4,1,3554200035316,0,2,21,6258399704,7,6258399704,31,5,1,4275231410950,0,2]) ++ ([23,-3605156878170,15,-3605156878170,47,5,1,6258399703,0,1,15,17739708178065,63,6,1,727289775337,0,2,47,-4326188253804,31,21287649813678,95,6,1,7820043846711,0,1,31,-21268874614566,127,7,1,4272102211098,0,2,95,24835591449291,63,-24813687050327,255,8,1,640695706988,0,1,127,29051252032880] ++ ([287,6,1,3634535703962,0,1,31,3844174241928,319,7,1,86594068349,0,2,287,24835591449291,63,4484869948916,351,7,1,7179348139723,0,2,287,-24813687050327,95,4484869948916,383,8,1,3631406504110,0,3,351,28383533084904,319,-28358499486088,127,5125565655904,511,9,1,0,0,2,383,32682658536990] ++ [255,5766261362892])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,287,319,351,383,511],21,511,-29955303055053,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3560458435020,0,22238194923339,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,287,319,351,383,511]⟩] [⟨1,3558893835094,0,22236630323413,[(0, 1564599926)],[1,3,5,7,11,15,21,23,31,47,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,3558893835094,0,22236630323413,[(0, 1564599926)],[2,3,7,11,15,23,31,47,63,95,127,255,287,319,351,383,511]⟩] [⟨3,3557329235168,0,22233501123561,[(2, 3129199852),(1, 3129199852)],[3,7,11,15,23,31,47,63,95,127,255,287,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3557329235168,0,22233501123561,[(1, 3129199852)],[5,7,15,21,23,31,47,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3555764635242,0,22228807323783,[(5, 4693799778),(3, 4693799778)],[7,15,23,31,47,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3555764635242,0,22228807323783,[(3, 4693799778)],[11,15,31,47,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3554200035316,0,22222548924079,[(11, 6258399704),(7, 6258399704)],[15,31,47,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3555764635242,0,26497780335030,[(5, 4693799778)],[21,23,31,63,95,127,255,287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3554200035316,0,26491521935326,[(21, 6258399704),(7, 6258399704)],[23,31,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4275231410950,0,30096678813496,[(23, -3605156878170),(15, -3605156878170)],[31,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6258399703,0,4482840746014,[(15, 17739708178065)],[47,63,127,255,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,727289775337,0,8809028999818,[(47, -4326188253804),(31, 21287649813678)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7820043846711,0,59653104845063,[(31, -21268874614566)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,4272102211098,0,34817513395772,[(95, 24835591449291),(63, -24813687050327)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,640695706988,0,5766261362892,[(127, 29051252032880)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,3634535703962,0,29159750500193,[(31, 3844174241928)],[287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,86594068349,0,4324159050902,[(287, 24835591449291),(63, 4484869948916)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7179348139723,0,61066191621894,[(287, -24813687050327),(95, 4484869948916)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,3631406504110,0,32682658536990,[(351, 28383533084904),(319, -28358499486088),(127, 5125565655904)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 32682658536990),(255, 5766261362892)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,255,287,319,351,383]⟩
def initial : Sparse.Cells := [(20, 87, 131229035510394),(19, 64, -1951124263621777),(18, 18, -943588308077775),(17, 23, -173942417640097),(16, 9, -267305757228315),(15, 23, -141960858581705),(14, 23, -810139655337945),(13, 9, -493323196936761),(12, 14, -192945162740225),(11, 5, -60999744388640),(10, 9, -301903325405667),(9, 4, -119758628223172),(8, 1, -29945915455497),(7, 5, -149698285278965),(6, 2, -59891830910994),(5, 3, -89837746366491),(4, 1, -29950609255275),(3, 2, -59901218510550),(2, 1, -29953738455127),(1, 1, -29953738455127),(0, 1, -29955303055053)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,33,[]⟩,⟨5,29,[]⟩,⟨7,23,[]⟩]
def batchB003 : List Choice := [⟨11,22,[]⟩,⟨15,18,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨287,2,[]⟩,⟨319,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R09583

namespace NOTTKernel.R09583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09583

namespace NOTTKernel.R09583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09583

namespace NOTTKernel.R09583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09583

namespace NOTTKernel.R09583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09583

namespace NOTTKernel.R09583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09583

namespace NOTTKernel.R09583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R09583

namespace NOTTKernel.R09583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,127,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09583
