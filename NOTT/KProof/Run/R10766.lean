import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028507495617,[],[[31549732670710000,7,6,7],[35758383037910000,7,7,8],[326918842913800000,6,8],[31674995130000000,1,0],[31674995130000000,1,1],[31674995130000000,1,2],[31674995130000000,1,3],[31674995130000000,1,4],[31674995130000000,1,5],[31674995130000000,1,6],[31674995130000000,1,7],[31674995130000000,1,8]]⟩
def wire : List Int := (([9,7,-31398703395982,20,0,0,0,3297695924752,0,0,1,1,0,3294528425239,0,1,0,3167499513,2,1,0,3294528425239,0,1,0,3167499513,3,2,1,3291360925726,0,2,2,6334999026,1,6334999026,5,2,1,4484170060044,0,1,1,-2379283269610,7,3,1,4481002560531] ++ [0,2,5,9502498539,3,-3568924904415,15,4,1,4477835061018,0,1,7,12669998052,31,5,1,4474667561505,0,1,15,15837497565,63,6,1,5255668667523,0,1,31,-4686006636108,127,7,1,1313359295409,0,1,63,27596165604798,191,7,1,3942861520883,0,1,63,9189650026480,255,8]) ++ ([1,552148769,0,2,191,31538474976912,127,10502457173120,261,3,1,4483617911275,0,1,5,1656446307,263,4,1,4480450411762,0,2,261,12669998052,7,2208595076,271,5,1,4477282912249,0,2,263,15837497565,15,2760743845,287,6,1,4474115412736,0,2,271,19004997078,31,3312892614,319,7] ++ [1,5255116518754,0,2,287,-5467007742126,63,3865041383,383,8,1,1312807146640,0,2,319,31538474976912,127,4417190152,447,8,1,3942309372114,0,2,319,10502457173120,191,4417190152,511,9,1,0,0,3,447,35480784349026,383,11815264319760,255,4969338921]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,261,263,271,287,319,383,447,511],20,511,-31398703395982,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3297695924752,0,29886670570472,[],[0,1,2,3,5,7,15,31,63,127,191,255,261,263,271,287,319,383,447,511]⟩] [⟨1,3294528425239,0,29883503070959,[(0, 3167499513)],[1,3,5,7,15,31,63,127,191,255,261,263,271,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3294528425239,0,29883503070959,[(0, 3167499513)],[2,3,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩] [⟨3,3291360925726,0,29877168071933,[(2, 6334999026),(1, 6334999026)],[3,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4484170060044,0,33455595474887,[(1, -2379283269610)],[5,7,15,31,63,127,191,255,261,263,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4481002560531,0,33446092976348,[(5, 9502498539),(3, -3568924904415)],[7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4477835061018,0,33433422978296,[(7, 12669998052)],[15,31,63,127,191,255,271,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4474667561505,0,33417585480731,[(15, 15837497565)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5255668667523,0,38103592116839,[(31, -4686006636108)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨9,1313359295409,0,10507426512041,[(63, 27596165604798)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,3942861520883,0,31543444315833,[(63, 9189650026480)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,552148769,0,4969338921,[(191, 31538474976912),(127, 10502457173120)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,4483617911275,0,37934244047241,[(5, 1656446307)],[261,263,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,4480450411762,0,37921574049189,[(261, 12669998052),(7, 2208595076)],[263,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4477282912249,0,37905736551624,[(263, 15837497565),(15, 2760743845)],[271,287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4474115412736,0,37886731554546,[(271, 19004997078),(31, 3312892614)],[287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,5255116518754,0,43353739296672,[(287, -5467007742126),(63, 3865041383)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1312807146640,0,11815264319760,[(319, 31538474976912),(127, 4417190152)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,3942309372114,0,35480784349026,[(319, 10502457173120),(191, 4417190152)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 35480784349026),(383, 11815264319760),(255, 4969338921)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,127,191,255,261,263,271,287,319,383,447]⟩
def initial : Sparse.Cells := [(19, 38, 146000680532458),(18, 16, -470312902172183),(17, 16, -141625123987933),(16, 13, -516772981379910),(15, 10, -344460433390070),(14, 7, -241007361263053),(13, 4, -137435435207748),(12, 1, -33773162719772),(11, 6, 1172111958472),(10, 3, -90085115613289),(9, 3, -34865568878335),(8, 3, -117654065692729),(7, 3, -103596045784405),(6, 3, -103643558277100),(5, 3, -103681568271256),(4, 1, -33774819166079),(3, 2, -62778401794886),(2, 1, -31395535896469),(1, 1, -31395535896469),(0, 1, -31398703395982)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10766

namespace NOTTKernel.R10766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10766

namespace NOTTKernel.R10766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10766

namespace NOTTKernel.R10766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10766

namespace NOTTKernel.R10766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10766

namespace NOTTKernel.R10766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10766

namespace NOTTKernel.R10766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10766
