import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,63,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040656206760,[],[[49060106378280000,7,6,7],[5093989362172000000,27,8688],[50820258450000000,1,0],[50820258450000000,1,1],[50820258450000000,1,2],[50820258450000000,1,3],[50820258450000000,1,4],[50820258450000000,1,5],[50820258450000000,1,6],[50820258450000000,1,7]]⟩
def wire : List Int := (([8,6,-40816543484494,20,0,0,0,5134645568931,-30563936173032,0,1,1,0,5129563543086,-30563936173032,1,0,5082025845,2,1,1,5129563543086,0,1,0,5082025845,3,2,1,5124481517241,0,2,2,10164051690,1,10164051690,5,2,1,5124481517241,-30563936173032,1,1,10164051690,7,3,1,6338788435429] ++ [0,2,5,-3642920754564,3,-3642920754564,9,2,1,5124481517241,-30563936173032,1,1,10164051690,11,3,1,5119399491396,0,2,9,15246077535,3,15246077535,13,3,1,5119399491396,-30563936173032,2,9,15246077535,5,15246077535,15,4,1,6333706409584,0,3,13,-4857227672752,11,-4857227672752,7,20328103380,23,4]) ++ ([1,6333706409584,0,1,7,20328103380,31,5,1,6328624383739,0,2,23,25410129225,15,25410129225,63,6,1,6323542357894,0,1,31,30492155070,127,7,1,193060750189,0,1,63,42913371253935,135,4,1,6145727685240,0,1,7,772243000756,143,5,1,6140645659395,0,2,135,25410129225] ++ [15,965303750945,151,5,1,6140645659395,0,2,135,25410129225,23,965303750945,159,6,1,6135563633550,0,3,151,30492155070,143,30492155070,31,1158364501134,191,7,1,6130481607705,0,2,159,35574180915,63,1351425251323,255,8,1,0,0,2,191,49043852861640,127,1544486001512]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,127,135,143,151,159,191,255],20,255,-40816543484494,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5134645568931,-30563936173032,39687024022060,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,127,135,143,151,159,191,255]⟩] [⟨1,5129563543086,-30563936173032,39681941996215,[(0, 5082025845)],[1,3,5,7,9,11,13,15,23,31,63,127,135,143,151,159,191,255]⟩]) (HAppend.hAppend [⟨2,5129563543086,0,39681941996215,[(0, 5082025845)],[2,3,7,11,15,23,31,63,127,135,143,151,159,191,255]⟩] [⟨3,5124481517241,0,39671777944525,[(2, 10164051690),(1, 10164051690)],[3,7,11,15,23,31,63,127,135,143,151,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5124481517241,-30563936173032,39671777944525,[(1, 10164051690)],[5,7,13,15,23,31,63,127,135,143,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6338788435429,0,44534087643122,[(5, -3642920754564),(3, -3642920754564)],[7,15,23,31,63,127,135,143,151,159,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5124481517241,-30563936173032,39671777944525,[(1, 10164051690)],[9,11,13,15,31,63,127,143,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5119399491396,0,39656531866990,[(9, 15246077535),(3, 15246077535)],[11,15,31,63,127,143,159,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5119399491396,-30563936173032,39656531866990,[(9, 15246077535),(5, 15246077535)],[13,15,31,63,127,143,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,6333706409584,0,44513759539742,[(13, -4857227672752),(11, -4857227672752),(7, 20328103380)],[15,31,63,127,143,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6333706409584,0,44513759539742,[(7, 20328103380)],[23,31,63,127,151,159,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6328624383739,0,44488349410517,[(23, 25410129225),(15, 25410129225)],[31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6323542357894,0,44457857255447,[(31, 30492155070)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,193060750189,0,1544486001512,[(63, 42913371253935)],[127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6145727685240,0,49135329326850,[(7, 772243000756)],[135,143,151,159,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6140645659395,0,49109919197625,[(135, 25410129225),(15, 965303750945)],[143,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,6140645659395,0,49109919197625,[(135, 25410129225),(23, 965303750945)],[151,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6135563633550,0,49079427042555,[(151, 30492155070),(143, 30492155070),(31, 1158364501134)],[159,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,6130481607705,0,49043852861640,[(159, 35574180915),(63, 1351425251323)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 49043852861640),(127, 1544486001512)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,127,135,143,151,159,191]⟩
def initial : Sparse.Cells := [(19, 50, 202078193700870),(18, 39, -1705523687480514),(17, 28, -1227240632078194),(16, 6, -261315454016220),(15, 11, -484705330272375),(14, 3, -131015925482301),(13, 11, -22097726439208),(12, 11, -494144810232493),(11, 11, -494480223938263),(10, 3, -133271670174429),(9, 8, -361488065185309),(8, 2, -142699975004912),(7, 3, -122358153988272),(6, 1, -71365233579991),(5, 3, -133332654484569),(4, 1, -71365233579991),(3, 2, -81602594813918),(2, 1, -40811461458649),(1, 1, -71375397631681),(0, 1, -71380479657526)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[1]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06596

namespace NOTTKernel.R06596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06596

namespace NOTTKernel.R06596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06596

namespace NOTTKernel.R06596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06596

namespace NOTTKernel.R06596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06596

namespace NOTTKernel.R06596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06596

namespace NOTTKernel.R06596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,63,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06596
