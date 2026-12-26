import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014196200904,[],[[97470595768800000,4,4,5],[45126470211560000,7,5,6],[25103684022780000000,1,7],[2004053143991000000000,5,6,7],[17745251130000000,1,0],[17745251130000000,1,1],[17745251130000000,1,2],[17745251130000000,1,3],[17745251130000000,1,4],[17745251130000000,1,5],[17745251130000000,1,6]]⟩
def wire : List Int := (([8,7,-21681176935534,19,0,0,0,2522790078067,0,0,1,1,0,2521015552954,0,1,0,1774525113,2,1,0,2521015552954,0,1,0,1774525113,3,2,1,2519241027841,0,2,2,3549050226,1,3549050226,5,2,1,2590199621561,0,1,1,-138368137214,7,3,1,2588425096448] ++ [0,2,5,5323575339,3,-207552205821,11,3,1,5643138063828,0,1,3,-9371691107961,15,4,1,5783280726155,0,2,11,-560570649308,7,-12779422518828,21,3,1,1542760545041,0,1,5,3142317229560,23,4,1,1540986019928,0,2,21,7098100452,7,4189756306080,31,5,1,4735841649635,0,2]) ++ ([23,-15974278148535,15,5237195382600,47,5,1,1050988126746,0,1,15,23661462997045,63,6,1,3549050226,0,2,47,6284634459120,31,28393755596454,75,4,1,6145904271889,0,1,11,-2011064832244,79,5,1,6286046934216,0,2,75,-700713311635,15,-2513831040305,95,6,1,5238607857696,0,2,79,6284634459120] ++ [31,-3016597248366,111,6,1,1553754334807,0,2,79,28393755596454,47,-3016597248366,127,7,1,506315258287,0,3,111,7332073535640,95,33126048195863,63,-3519363456427,255,8,1,0,0,1,127,4050522066296]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,255],19,255,-21681176935534,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2522790078067,0,15963457775699,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,255]⟩] [⟨1,2521015552954,0,15961683250586,[(0, 1774525113)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2521015552954,0,16936389208273,[(0, 1774525113)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,255]⟩] [⟨3,2519241027841,0,16932840158047,[(2, 3549050226),(1, 3549050226)],[3,7,11,15,23,31,47,63,75,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2590199621561,0,16100051387800,[(1, -138368137214)],[5,7,15,21,23,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2588425096448,0,17140392363868,[(5, 5323575339),(3, -207552205821)],[7,15,23,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5643138063828,0,29916685416726,[(3, -9371691107961)],[11,15,31,47,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5783280726155,0,30477256066034,[(11, -560570649308),(7, -12779422518828)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1542760545041,0,12957734158240,[(5, 3142317229560)],[21,23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1540986019928,0,12950636057788,[(21, 7098100452),(7, 4189756306080)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4735841649635,0,28924914206323,[(23, -15974278148535),(15, 5237195382600)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1050988126746,0,6815793068989,[(15, 23661462997045)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3549050226,0,531158609869,[(47, 6284634459120),(31, 28393755596454)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨13,6145904271889,0,39075637886755,[(11, -2011064832244)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6286046934216,0,39776351198390,[(75, -700713311635),(15, -2513831040305)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,5238607857696,0,37176570262159,[(79, 6284634459120),(31, -3016597248366)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1553754334807,0,11382595601936,[(79, 28393755596454),(47, -3016597248366)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,506315258287,0,4050522066296,[(111, 7332073535640),(95, 33126048195863),(63, -3519363456427)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 4050522066296)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127]⟩
def initial : Sparse.Cells := [(18, 42, 81193367106640),(17, 42, -88928559677792),(16, 12, -112374694298502),(15, 16, -506901726323380),(14, 7, -247221556321335),(13, 2, -66117218600800),(12, 14, -38382704227420),(11, 5, -48826440910515),(10, 9, -276523235980591),(9, 4, -71678344403711),(8, 1, -18675453318075),(7, 5, -167133755895740),(6, 2, -62095088936312),(5, 3, -65579258104328),(4, 1, -21817770547635),(3, 2, -43351706720390),(2, 1, -21679402410421),(1, 1, -21679402410421),(0, 1, -21681176935534)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,6,[]⟩,⟨63,3,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09238

namespace NOTTKernel.R09238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09238

namespace NOTTKernel.R09238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09238

namespace NOTTKernel.R09238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09238

namespace NOTTKernel.R09238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09238

namespace NOTTKernel.R09238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09238

namespace NOTTKernel.R09238
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09238
