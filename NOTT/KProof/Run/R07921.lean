import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010734176568,[],[[57487710621300000,2,5,6],[41210902022310000,7,6,7],[236457779267150000000,25,7,20,173],[13417720710000000,1,0],[13417720710000000,1,1],[13417720710000000,1,2],[13417720710000000,1,3],[13417720710000000,1,4],[13417720710000000,1,5],[13417720710000000,1,6],[13417720710000000,1,7]]⟩
def wire : List Int := (([8,1,-37116126581505,20,0,0,0,4739889761910,0,0,1,1,1,4738547989839,0,1,0,1341772071,2,1,1,4738547989839,0,1,0,1341772071,3,2,1,4737206217768,0,2,2,2683544142,1,2683544142,5,2,1,5761503187533,0,1,1,-2045910395388,7,3,1,5760161415462] ++ [0,2,5,4025316213,3,-3068865593082,15,4,1,5758819643391,0,1,7,5367088284,31,5,1,5757477871320,0,1,15,6708860355,47,5,1,4607723658894,0,1,15,5755479922485,63,6,1,4606381886823,0,2,47,8050632426,31,6906575906982,95,6,1,1760503139680,0,1,31,23981848389840]) ++ ([127,7,1,609407155183,0,2,95,8057671891479,63,27978823121480,133,3,1,5152096032350,0,1,5,1828221465549,135,4,1,5150754260279,0,2,133,5367088284,7,2437628620732,143,5,1,5149412488208,0,2,135,6708860355,15,3047035775915,159,6,1,5148070716137,0,2,143,8050632426,31,3656442931098] ++ [175,6,1,3998316503711,0,2,143,6906575906982,47,3656442931098,191,7,1,3996974731640,0,3,175,9392404497,159,8057671891479,63,4265850086281,223,7,1,1151095984497,0,2,159,27978823121480,95,4265850086281,255,8,1,0,0,3,223,9208767875976,191,31975797853120,127,4875257241464]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255],20,255,-37116126581505,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4739889761910,0,33862013194553,[],[0,1,2,3,5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩] [⟨1,4738547989839,0,33860671422482,[(0, 1341772071)],[1,3,5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,4738547989839,0,33860671422482,[(0, 1341772071)],[2,3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] [⟨3,4737206217768,0,33857987878340,[(2, 2683544142),(1, 2683544142)],[3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5761503187533,0,36930878787635,[(1, -2045910395388)],[5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5760161415462,0,36926853471422,[(5, 4025316213),(3, -3068865593082)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5758819643391,0,36921486383138,[(7, 5367088284)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5757477871320,0,36914777522783,[(15, 6708860355)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4607723658894,0,32862130995370,[(15, 5755479922485)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4606381886823,0,32854080362944,[(47, 8050632426),(31, 6906575906982)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1760503139680,0,12932929132943,[(31, 23981848389840)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,609407155183,0,4875257241464,[(95, 8057671891479),(63, 27978823121480)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,5152096032350,0,37207717578521,[(5, 1828221465549)],[133,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5150754260279,0,37202350490237,[(133, 5367088284),(7, 2437628620732)],[135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5149412488208,0,37195641629882,[(135, 6708860355),(15, 3047035775915)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5148070716137,0,37187590997456,[(143, 8050632426),(31, 3656442931098)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,3998316503711,0,31985190257617,[(143, 6906575906982),(47, 3656442931098)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3996974731640,0,31975797853120,[(175, 9392404497),(159, 8057671891479),(63, 4265850086281)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1151095984497,0,9208767875976,[(159, 27978823121480),(95, 4265850086281)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 9208767875976),(191, 31975797853120),(127, 4875257241464)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,133,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(19, 48, 49400503082338),(18, 13, -123275125620931),(17, 26, -765820978137846),(16, 10, -302788086396372),(15, 10, -368324076504654),(14, 7, -259867383965490),(13, 4, -149532824394150),(12, 1, -37332473739273),(11, 9, -56465434900869),(10, 3, -47536830589920),(9, 6, -200974558714266),(8, 3, -102236062573050),(7, 3, -119482375759440),(6, 3, -119502502340505),(5, 3, -119518603605357),(4, 1, -39160695204822),(3, 2, -74224202530584),(2, 1, -37114784809434),(1, 1, -37114784809434),(0, 1, -37116126581505)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[2]⟩,⟨127,2,[1]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07921

namespace NOTTKernel.R07921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07921

namespace NOTTKernel.R07921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07921

namespace NOTTKernel.R07921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07921

namespace NOTTKernel.R07921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07921

namespace NOTTKernel.R07921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07921

namespace NOTTKernel.R07921
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07921
