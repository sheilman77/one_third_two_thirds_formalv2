import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042663598443,[],[[50000000000000000,7,6,7],[1321528571429000000000,5,7,8],[18392357142855000000,32,8,200,1849,9245,3],[47403998270000000,1,0],[47403998270000000,1,1],[47403998270000000,1,2],[47403998270000000,1,3],[47403998270000000,1,4],[47403998270000000,1,5],[47403998270000000,1,6],[47403998270000000,1,7],[47403998270000000,1,8]]⟩
def wire : List Int := ([9,7,-32613058853280,16,0,0,0,3721135027014,0,0,1,1,0,3716394627187,0,1,0,4740399827,2,1,0,3716394627187,0,1,0,4740399827,3,2,1,3711654227360,0,2,2,9480799654,1,9480799654,5,2,1,3711654227360,0,1,1,9480799654,7,3,1,3706913827533] ++ ([0,2,5,14221199481,3,14221199481,15,4,1,3702173427706,0,1,7,18961599308,23,4,1,3702173427706,0,1,7,18961599308,31,5,1,3697433027879,0,2,23,23701999135,15,23701999135,47,5,1,6261711599308,0,1,15,-12797690858010,63,6,1,6256971199481,0,2,47,28442398962] ++ [31,-15357229029612,127,7,1,9480799654,0,1,63,43732432798789,175,6,1,8613914056623,0,1,47,-14113214743890,191,7,1,8609173656796,0,2,175,33182798789,63,-16465417201205,255,8,1,2361683256969,0,2,191,49979923198616,127,-18817619658520,511,9,1,0,0,1,255,21255149312721]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,511],16,511,-32613058853280,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3721135027014,0,30883839420783,[],[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,511]⟩] (HAppend.hAppend [⟨1,3716394627187,0,30879099020956,[(0, 4740399827)],[1,3,5,7,15,23,31,47,63,127,175,191,255,511]⟩] [⟨2,3716394627187,0,30879099020956,[(0, 4740399827)],[2,3,7,15,23,31,47,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3711654227360,0,30869618221302,[(2, 9480799654),(1, 9480799654)],[3,7,15,23,31,47,63,127,175,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3711654227360,0,30869618221302,[(1, 9480799654)],[5,7,15,23,31,47,63,127,175,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3706913827533,0,30855397021821,[(5, 14221199481),(3, 14221199481)],[7,15,23,31,47,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3702173427706,0,30836435422513,[(7, 18961599308)],[15,31,47,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3702173427706,0,30836435422513,[(7, 18961599308)],[23,31,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3697433027879,0,30812733423378,[(23, 23701999135),(15, 23701999135)],[31,63,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6261711599308,0,46198404851952,[(15, -12797690858010)],[47,63,127,175,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6256971199481,0,46169962452990,[(47, 28442398962),(31, -15357229029612)],[63,127,191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,9480799654,0,2437529654201,[(63, 43732432798789)],[127,255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,8613914056623,0,71268255310126,[(47, -14113214743890)],[175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,8609173656796,0,71235072511337,[(175, 33182798789),(63, -16465417201205)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,2361683256969,0,21255149312721,[(191, 49979923198616),(127, -18817619658520)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨15,0,0,0,[(255, 21255149312721)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,175,191,255]⟩
def initial : Sparse.Cells := [(15, 21, 97032041917554),(14, 21, -349326093649587),(13, 12, -749918689040304),(12, 3, -178429681370730),(11, 9, -29807906065995),(10, 9, -423399801255096),(9, 3, -136090037139060),(8, 6, -195251717135250),(7, 3, -97696964565030),(6, 3, -97696964565030),(5, 3, -97753849362954),(4, 1, -32598837653799),(3, 2, -65197675307598),(2, 1, -32608318453453),(1, 1, -32608318453453),(0, 1, -32613058853280)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10480

namespace NOTTKernel.R10480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10480

namespace NOTTKernel.R10480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10480

namespace NOTTKernel.R10480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10480

namespace NOTTKernel.R10480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10480

namespace NOTTKernel.R10480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10480

namespace NOTTKernel.R10480
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10480
