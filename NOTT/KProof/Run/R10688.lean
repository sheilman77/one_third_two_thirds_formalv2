import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,7,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[50000000000000000,8,5,6],[45661633009900000000,1,7],[446336699010000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,7,-34901538507367,17,0,0,0,4653663300990,0,0,1,1,0,4641163300990,0,1,0,12500000000,2,1,0,4641163300990,0,1,0,12500000000,3,2,1,4628663300990,0,2,2,25000000000,1,25000000000,5,2,1,4628663300990,0,1,1,25000000000,7,3,1,5062500000000] ++ [0,2,5,-1301510097030,3,-1301510097030,15,4,1,5050000000000,0,1,7,50000000000,31,5,1,5037500000000,0,1,15,62500000000,63,6,1,25000000000,0,1,31,30075000000000,71,4,1,9157326601980,0,1,7,-16379306407920,79,5,1,9144826601980,0,2,71,62500000000,15,-20474133009900]) ++ ([95,6,1,9132326601980,0,2,79,75000000000,31,-24568959611880,127,7,1,4119826601980,0,2,95,35087500000000,63,-28663786213860,199,5,1,5037500000000,0,1,71,20599133009900,207,6,1,5025000000000,0,2,199,75000000000,79,24718959611880,223,7,1,5012500000000,0,2,207,87500000000,95,28838786213860] ++ [255,8,1,0,0,2,223,40100000000000,127,32958612815840]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,71,79,95,127,199,207,223,255],17,255,-34901538507367,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4653663300990,0,33218316504950,[],[0,1,2,3,5,7,15,31,63,71,79,95,127,199,207,223,255]⟩] (HAppend.hAppend [⟨1,4641163300990,0,33205816504950,[(0, 12500000000)],[1,3,5,7,15,31,63,71,79,95,127,199,207,223,255]⟩] [⟨2,4641163300990,0,33205816504950,[(0, 12500000000)],[2,3,7,15,31,63,71,79,95,127,199,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4628663300990,0,33180816504950,[(2, 25000000000),(1, 25000000000)],[3,7,15,31,63,71,79,95,127,199,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4628663300990,0,33180816504950,[(1, 25000000000)],[5,7,15,31,63,71,79,95,127,199,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5062500000000,0,34482326601980,[(5, -1301510097030),(3, -1301510097030)],[7,15,31,63,71,79,95,127,199,207,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5050000000000,0,34432326601980,[(7, 50000000000)],[15,31,63,79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5037500000000,0,34369826601980,[(15, 62500000000)],[31,63,95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,25000000000,0,4294826601980,[(31, 30075000000000)],[63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,9157326601980,0,60861633009900,[(7, -16379306407920)],[71,79,95,127,199,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,9144826601980,0,64906459611880,[(71, 62500000000),(15, -20474133009900)],[79,95,127,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,9132326601980,0,68046112815840,[(79, 75000000000),(31, -24568959611880)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,4119826601980,0,32958612815840,[(95, 35087500000000),(63, -28663786213860)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨13,5037500000000,0,40262500000000,[(71, 20599133009900)],[199,207,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5025000000000,0,40187500000000,[(199, 75000000000),(79, 24718959611880)],[207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5012500000000,0,40100000000000,[(207, 87500000000),(95, 28838786213860)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(223, 40100000000000),(127, 32958612815840)],[255]⟩])))))).toArray,[3,5,7,15,31,63,71,79,95,127,199,207,223]⟩
def initial : Sparse.Cells := [(16, 30, 297723137986890),(15, 18, -522810076819746),(14, 9, -274514518215813),(13, 3, -95837166007251),(12, 12, -296770138983444),(11, 9, -508632134528673),(10, 6, -327216109879842),(9, 3, -157634565036951),(8, 3, -17934145813191),(7, 3, -108159145813191),(6, 3, -108346645813191),(5, 3, -108496645813191),(4, 1, -34864038507367),(3, 2, -69728077014734),(2, 1, -34889038507367),(1, 1, -34889038507367),(0, 1, -34901538507367)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10688

namespace NOTTKernel.R10688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10688

namespace NOTTKernel.R10688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10688

namespace NOTTKernel.R10688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10688

namespace NOTTKernel.R10688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10688

namespace NOTTKernel.R10688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10688

namespace NOTTKernel.R10688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,7,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10688
