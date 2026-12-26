import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023972984371,[],[[32390683494780000,7,4,5],[33804658252610000,7,5,6],[1339880953303000000000,5,6,8],[10202924359795000000,32,8,200,1849,9245,3],[26636649300000000,1,0],[26636649300000000,1,1],[26636649300000000,1,2],[26636649300000000,1,3],[26636649300000000,1,4],[26636649300000000,1,5],[26636649300000000,1,6],[26636649300000000,1,7],[26636649300000000,1,8]]⟩
def wire : List Int := (([9,7,-16812377521564,20,0,0,0,2064557856327,0,0,1,1,0,2061894191397,0,1,0,2663664930,2,1,0,2061894191397,0,1,0,2663664930,3,2,1,2059230526467,0,2,2,5327329860,1,5327329860,5,2,1,2059230526467,0,1,1,5327329860,7,3,1,2056566861537] ++ [0,2,5,7990994790,3,7990994790,15,4,1,5039069369042,0,1,7,-11930010030020,31,5,1,992266916372,0,1,15,20234012263350,47,5,1,4054793447461,0,1,15,4921379607905,63,6,1,7990994791,0,2,47,24280814716020,31,5905655529486,79,5,1,5737109622767,0,1,15,-3490201268625]) ++ ([95,6,1,1690307170097,0,2,79,24280814716020,31,-4188241522350,111,6,1,4752833701186,0,2,79,5905655529486,47,-4188241522350,127,7,1,706031248516,0,3,111,28327617168690,95,6889931451067,63,-4886281776075,159,6,1,989603251442,0,1,31,15981989580,191,7,1,5327329861,0,2,159,6889931451067] ++ [63,18645654510,223,7,1,1687643505167,0,2,159,-4886281776075,95,18645654510,255,8,1,703367583586,0,3,223,7874207372648,191,-5584322029800,127,21309319440,383,8,1,2663664930,0,1,127,5626940668688,511,9,1,0,0,2,383,23972984370,255,6330308252274]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,383,511],20,511,-16812377521564,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2064557856327,0,14990271629379,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] [⟨1,2061894191397,0,14987607964449,[(0, 2663664930)],[1,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend [⟨2,2061894191397,0,14987607964449,[(0, 2663664930)],[2,3,7,15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] [⟨3,2059230526467,0,14982280634589,[(2, 5327329860),(1, 5327329860)],[3,7,15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2059230526467,0,14982280634589,[(1, 5327329860)],[5,7,15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2056566861537,0,14974289639799,[(5, 7990994790),(3, 7990994790)],[7,15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5039069369042,0,26904299669819,[(7, -11930010030020)],[15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,992266916372,0,6670287406469,[(15, 20234012263350)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4054793447461,0,25045446593003,[(15, 4921379607905)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,7990994791,0,764631876983,[(47, 24280814716020),(31, 5905655529486)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5737109622767,0,36821659820145,[(15, -3490201268625)],[79,95,111,127,223,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1690307170097,0,12540845104125,[(79, 24280814716020),(31, -4188241522350)],[95,127,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4752833701186,0,33978530821748,[(79, 5905655529486),(47, -4188241522350)],[111,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,706031248516,0,5650913653058,[(111, 28327617168690),(95, 6889931451067),(63, -4886281776075)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,989603251442,0,7635917673541,[(31, 15981989580)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5327329861,0,745986222474,[(159, 6889931451067),(63, 18645654510)],[191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,1687643505167,0,14204515624922,[(159, -4886281776075),(95, 18645654510)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,703367583586,0,6330308252274,[(223, 7874207372648),(191, -5584322029800),(127, 21309319440)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨18,2663664930,0,23972984370,[(127, 5626940668688)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 23972984370),(255, 6330308252274)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(19, 54, 139579813670004),(18, 18, 52177748937120),(17, 36, -140920546067640),(16, 9, -101825486135226),(15, 9, -10980412668702),(14, 3, -25429233927222),(13, 18, -49107183099264),(12, 6, -162912656332776),(11, 6, -61849280806839),(10, 3, -96649820491887),(9, 6, -6332847021741),(8, 3, -71415077862297),(7, 3, -25477179895962),(6, 3, -86179216686012),(5, 3, -50389186595952),(4, 1, -16804386526774),(3, 2, -33608773053548),(2, 1, -16809713856634),(1, 1, -16809713856634),(0, 1, -16812377521564)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10580

namespace NOTTKernel.R10580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10580

namespace NOTTKernel.R10580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10580

namespace NOTTKernel.R10580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10580

namespace NOTTKernel.R10580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10580

namespace NOTTKernel.R10580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10580

namespace NOTTKernel.R10580
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10580
