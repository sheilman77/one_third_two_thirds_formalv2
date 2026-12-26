import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014773130815,[],[[271260231971200000,4,5,6],[2187709545038000000000,5,6,7],[2387085815537000,12,4,6],[135630115985600000000,25,7,20,173],[18466413520000000,1,0],[18466413520000000,1,1],[18466413520000000,1,2],[18466413520000000,1,3],[18466413520000000,1,4],[18466413520000000,1,5],[18466413520000000,1,6],[18466413520000000,1,7]]⟩
def wire : List Int := (([8,1,-19238232276088,19,0,0,0,2727375450526,0,0,1,1,1,2725528809174,0,1,0,1846641352,2,1,1,2725528809174,0,1,0,1846641352,3,2,1,2723682167822,0,2,2,3693282704,1,3693282704,5,2,1,2723682167822,0,1,1,3693282704,7,3,1,2721835526470] ++ [0,2,5,5539924056,3,5539924056,11,3,1,2919312975346,0,1,3,-586892422572,15,4,1,5302653327908,0,2,11,-9533361410248,7,-10323271205752,21,3,1,334749710933,0,1,5,7166797370667,23,4,1,332903069581,0,2,21,7386565408,7,9555729827556,31,5,1,2913720871019,0,2]) ++ ([23,-12904089007190,15,11944662284445,43,4,1,7386565407,0,1,11,11647705639756,47,5,1,2390726917969,0,2,43,-11916701762810,15,14559632049695,63,6,1,1794461080,0,2,47,14333594741334,31,17471558459634,79,5,1,5827598282854,0,1,15,-2624724774730,95,6,1,3438665825965,0,2,79,14333594741334] ++ [31,-3149669729676,111,6,1,2915671872915,0,2,79,17471558459634,47,-3149669729676,127,7,1,526739416026,0,3,111,16722527198223,95,20383484869573,63,-3674614684622,255,8,1,0,0,1,127,4213915328208]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,255],19,255,-19238232276088,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2727375450526,0,12286493956161,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,255]⟩] [⟨1,2725528809174,0,12284647314809,[(0, 1846641352)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2725528809174,0,14020700121998,[(0, 1846641352)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,255]⟩] [⟨3,2723682167822,0,14017006839294,[(2, 3693282704),(1, 3693282704)],[3,7,11,15,23,31,43,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2723682167822,0,12280954032105,[(1, 3693282704)],[5,7,15,21,23,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2721835526470,0,14662499923586,[(5, 5539924056),(3, 5539924056)],[7,15,23,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2919312975346,0,14603899261866,[(3, -586892422572)],[11,15,31,43,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5302653327908,0,29432527434615,[(11, -9533361410248),(7, -10323271205752)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,334749710933,0,5114156661438,[(5, 7166797370667)],[21,23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,332903069581,0,5106770096030,[(21, 7386565408),(7, 9555729827556)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2913720871019,0,18010859103220,[(23, -12904089007190),(15, 11944662284445)],[31,63,95,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,7386565407,0,2956193622110,[(11, 11647705639756)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2390726917969,0,14872895384920,[(43, -11916701762810),(15, 14559632049695)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1794461080,0,539300643586,[(47, 14333594741334),(31, 17471558459634)],[63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5827598282854,0,38408000986065,[(15, -2624724774730)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3438665825965,0,24597400197781,[(79, 14333594741334),(31, -3149669729676)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2915671872915,0,20936442526431,[(79, 17471558459634),(47, -3149669729676)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,526739416026,0,4213915328208,[(111, 16722527198223),(95, 20383484869573),(63, -3674614684622)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 4213915328208)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(18, 42, 59360090925736),(17, 42, -117624352859000),(16, 12, -209906847771829),(15, 14, -297482825099592),(14, 5, -160480787144538),(13, 16, -37479959586325),(12, 7, -114736164817729),(11, 2, -16343758269696),(10, 9, -180322984094640),(9, 4, -41072776217217),(8, 1, -12065894981365),(7, 5, -147357163270888),(6, 2, -39639169549208),(5, 3, -57681457283928),(4, 1, -19232692352032),(3, 2, -38465384704064),(2, 1, -19236385634736),(1, 1, -19236385634736),(0, 1, -19238232276088)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,20,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,10,[]⟩,⟨7,2,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,11,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07012

namespace NOTTKernel.R07012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07012

namespace NOTTKernel.R07012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07012

namespace NOTTKernel.R07012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07012

namespace NOTTKernel.R07012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07012

namespace NOTTKernel.R07012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07012

namespace NOTTKernel.R07012
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07012
