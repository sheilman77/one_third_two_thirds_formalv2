import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011397539664,[],[[33863073865660000,7,3,4],[33068463067170000,7,4,5],[19020427360450000000,1,7],[1406228263130000000000,5,5,7],[14246924580000000,1,0],[14246924580000000,1,1],[14246924580000000,1,2],[14246924580000000,1,3],[14246924580000000,1,4],[14246924580000000,1,5],[14246924580000000,1,6]]⟩
def wire : List Int := (([8,7,-15626750327500,20,0,0,0,1912015583249,0,0,1,1,0,1910590890791,0,1,0,1424692458,2,1,0,1910590890791,0,1,0,1424692458,3,2,1,1909166198333,0,2,2,2849384916,1,2849384916,5,2,1,1909166198333,0,1,1,2849384916,7,3,1,4977553119471] ++ [0,2,5,-9205160763414,3,-9205160763414,15,4,1,748154339517,0,1,7,16917595119816,23,4,1,4233672857328,0,1,7,2975521048572,31,5,1,4274077374,0,2,23,21146993899770,15,3719401310715,39,4,1,5470518207470,0,1,7,-1971860351996,47,5,1,1241119427516,0,2,39,21146993899770]) ++ ([15,-2464825439995,55,5,1,4726637945327,0,2,39,3719401310715,23,-2464825439995,63,6,1,497239165373,0,3,55,25376392679724,47,4463281572858,31,-2957790527994,95,6,1,2849384916,0,1,31,8548154748,127,7,1,495814472915,0,2,95,-3450755615993,63,9972847206,167,5,1,4974703734555,0,1] ++ [39,2479072364575,175,6,1,745304954601,0,2,167,25376392679724,47,2974886837490,183,6,1,4230823472412,0,2,167,4463281572858,55,2974886837490,191,7,1,1424692458,0,3,183,29605791459678,175,5207161835001,63,3470701310405,255,8,1,0,0,2,191,11397539664,127,3966515783320]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,167,175,183,191,255],20,255,-15626750327500,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1912015583249,0,11960418066566,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,1910590890791,0,11958993374108,[(0, 1424692458)],[1,3,5,7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,1910590890791,0,11958993374108,[(0, 1424692458)],[2,3,7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] [⟨3,1909166198333,0,11956143989192,[(2, 2849384916),(1, 2849384916)],[3,7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1909166198333,0,11956143989192,[(1, 2849384916)],[5,7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4977553119471,0,21161304752606,[(5, -9205160763414),(3, -9205160763414)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,748154339517,0,4243709632790,[(7, 16917595119816)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,4233672857328,0,21671302221845,[(7, 2975521048572)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4274077374,0,524308322075,[(23, 21146993899770),(15, 3719401310715)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,5470518207470,0,29092374322697,[(7, -1971860351996)],[39,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1241119427516,0,7945380422927,[(39, 21146993899770),(15, -2464825439995)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4726637945327,0,28858491529793,[(39, 3719401310715),(23, -2464825439995)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,497239165373,0,3482098850069,[(55, 25376392679724),(47, 4463281572858),(31, -2957790527994)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2849384916,0,515760167327,[(31, 8548154748)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,495814472915,0,3966515783320,[(95, -3450755615993),(63, 9972847206)],[127,255]⟩] (List.replicate 39 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4974703734555,0,30594952054389,[(39, 2479072364575)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,745304954601,0,5218559374665,[(167, 25376392679724),(47, 2974886837490)],[175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4230823472412,0,29617188999342,[(167, 4463281572858),(55, 2974886837490)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,1424692458,0,11397539664,[(183, 29605791459678),(175, 5207161835001),(63, 3470701310405)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 11397539664),(127, 3966515783320)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(19, 60, 137918341278855),(18, 36, 121141882888554),(17, 9, -183913221638721),(16, 9, -27064888337226),(15, 3, -72961275002883),(14, 24, -78830231837283),(13, 6, -14635999016133),(12, 18, -43669210374900),(11, 6, -142191112379352),(10, 6, -48082112398455),(9, 3, -80398492096608),(8, 6, -14687287944621),(7, 3, -65556347894904),(6, 3, -23730125681172),(5, 3, -74482911040620),(4, 1, -15622476250126),(3, 2, -31244952500252),(2, 1, -15625325635042),(1, 1, -15625325635042),(0, 1, -15626750327500)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,9,[]⟩,⟨15,14,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10175

namespace NOTTKernel.R10175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10175

namespace NOTTKernel.R10175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10175

namespace NOTTKernel.R10175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10175

namespace NOTTKernel.R10175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10175

namespace NOTTKernel.R10175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10175

namespace NOTTKernel.R10175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10175
