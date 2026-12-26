import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,47,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057035345409,[],[[50000000000000000,7,6,7],[25000000000000000000,32,8,200,1849,9245,3],[63372606010000000,1,0],[63372606010000000,1,1],[63372606010000000,1,2],[63372606010000000,1,3],[63372606010000000,1,4],[63372606010000000,1,5],[63372606010000000,1,6],[63372606010000000,1,7],[63372606010000000,1,8]]⟩
def wire : List Int := (([9,7,-44921994806859,17,0,0,0,5057035345409,0,0,1,1,0,5050698084808,0,1,0,6337260601,2,1,0,5050698084808,0,1,0,6337260601,3,2,1,5044360824207,0,2,2,12674521202,1,12674521202,5,2,1,5044360824207,0,1,1,12674521202,7,3,1,5038023563606] ++ [0,2,5,19011781803,3,19011781803,15,4,1,5031686303005,0,1,7,25349042404,23,4,1,5031686303005,0,1,7,25349042404,31,5,1,5025349042404,0,2,23,31686303005,15,31686303005,47,5,1,6268099042404,0,1,15,-6182063696995,63,6,1,6261761781803,0,2,47,38023563606]) ++ ([31,-7418476436394,127,7,1,12674521202,0,1,63,43743610824207,175,6,1,11261761781803,0,1,47,-29961976436394,191,7,1,11255424521202,0,2,175,44360824207,63,-34955639175793,255,8,1,5006337260601,0,2,191,49992698084808,127,-39949301915192,447,8,1,6249087260601,0,1,191,40050698084808,511,9] ++ [1,0,0,2,447,56241785345409,255,45057035345409]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,447,511],17,511,-44921994806859,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5057035345409,0,41527926727045,[],[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,447,511]⟩] (HAppend.hAppend [⟨1,5050698084808,0,41521589466444,[(0, 6337260601)],[1,3,5,7,15,23,31,47,63,127,175,191,255,447,511]⟩] [⟨2,5050698084808,0,41521589466444,[(0, 6337260601)],[2,3,7,15,23,31,47,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5044360824207,0,41508914945242,[(2, 12674521202),(1, 12674521202)],[3,7,15,23,31,47,63,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5044360824207,0,41508914945242,[(1, 12674521202)],[5,7,15,23,31,47,63,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5038023563606,0,41489903163439,[(5, 19011781803),(3, 19011781803)],[7,15,23,31,47,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5031686303005,0,41464554121035,[(7, 25349042404)],[15,31,47,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5031686303005,0,41464554121035,[(7, 25349042404)],[23,31,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5025349042404,0,41432867818030,[(23, 31686303005),(15, 31686303005)],[31,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6268099042404,0,48889367818030,[(15, -6182063696995)],[47,63,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6261761781803,0,48851344254424,[(47, 38023563606),(31, -7418476436394)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,12674521202,0,5107733430217,[(63, 43743610824207)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨12,11261761781803,0,95094094254424,[(47, -29961976436394)],[175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,11255424521202,0,95049733430217,[(175, 44360824207),(63, -34955639175793)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,5006337260601,0,45057035345409,[(191, 49992698084808),(127, -39949301915192)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨15,6249087260601,0,56241785345409,[(191, 40050698084808)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(447, 56241785345409),(255, 45057035345409)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(16, 33, 221376003366138),(15, 12, -543347741102676),(14, 21, -856375421929683),(13, 12, -1023956118120372),(12, 3, -243007987002714),(11, 9, -72787963590279),(10, 9, -466480461008142),(9, 3, -153122057693532),(8, 6, -268961615387064),(7, 3, -134575866602547),(6, 3, -134575866602547),(5, 3, -134651913729759),(4, 1, -44902983025056),(3, 2, -89805966050112),(2, 1, -44915657546258),(1, 1, -44915657546258),(0, 1, -44921994806859)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10479

namespace NOTTKernel.R10479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10479

namespace NOTTKernel.R10479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10479

namespace NOTTKernel.R10479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10479

namespace NOTTKernel.R10479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10479

namespace NOTTKernel.R10479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10479

namespace NOTTKernel.R10479
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,47,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10479
