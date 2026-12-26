import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,95,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036878000660,[],[[232667376685300000,4,5,6],[38366631165730000,7,7,8],[19183315582865000000,32,8,200,1849,9245,3],[40975556290000000,1,0],[40975556290000000,1,1],[40975556290000000,1,2],[40975556290000000,1,3],[40975556290000000,1,4],[40975556290000000,1,5],[40975556290000000,1,6],[40975556290000000,1,7],[40975556290000000,1,8]]⟩
def wire : List Int := (([9,7,-32722289934561,20,0,0,0,3873541117231,0,0,1,1,0,3869443561602,0,1,0,4097555629,2,1,0,3869443561602,0,1,0,4097555629,3,2,1,3865346005973,0,2,2,8195111258,1,8195111258,5,2,1,3865346005973,0,1,1,8195111258,7,3,1,3861248450344] ++ [0,2,5,12292666887,3,12292666887,15,4,1,4026532744942,0,1,7,-661137178392,31,5,1,5145419657165,0,1,15,-5594434561115,47,5,1,1526379572234,0,1,15,12500765863540,63,6,1,2645266484457,0,2,47,-6713321473338,31,15000919036248,95,6,1,7298614018163,0,1,31,-12919166165988]) ++ ([127,7,1,4798460845455,0,2,95,17501072208956,63,-15072360526986,223,7,1,2504250728337,0,1,95,33560543028782,255,8,1,4097555629,0,2,223,20001225381664,127,38354906318608,287,6,1,5141322101536,0,1,31,24585333774,319,7,1,2641168928828,0,2,287,17501072208956,63,28682889403,351,7] ++ [1,7294516462534,0,2,287,-15072360526986,95,28682889403,383,8,1,4794363289826,0,3,351,20001225381664,319,-17225554887984,127,32780445032,479,8,1,2500153172708,0,2,351,38354906318608,223,32780445032,511,9,1,0,0,3,479,22501378554372,383,43149269608434,255,36878000661]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,223,255,287,319,351,383,479,511],20,511,-32722289934561,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3873541117231,0,28470316337867,[],[0,1,2,3,5,7,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩] [⟨1,3869443561602,0,28466218782238,[(0, 4097555629)],[1,3,5,7,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,3869443561602,0,28466218782238,[(0, 4097555629)],[2,3,7,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩] [⟨3,3865346005973,0,28458023670980,[(2, 8195111258),(1, 8195111258)],[3,7,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3865346005973,0,28458023670980,[(1, 8195111258)],[5,7,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3861248450344,0,28445731004093,[(5, 12292666887),(3, 12292666887)],[7,15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4026532744942,0,29106868182485,[(7, -661137178392)],[15,31,47,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5145419657165,0,38320342828531,[(15, -5594434561115)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1526379572234,0,16606102318945,[(15, 12500765863540)],[47,63,127,255,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,2645266484457,0,23319423792283,[(47, -6713321473338),(31, 15000919036248)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,7298614018163,0,53598646411107,[(31, -12919166165988)],[95,127,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,4798460845455,0,38391784319269,[(95, 17501072208956),(63, -15072360526986)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨12,2504250728337,0,20038103382325,[(95, 33560543028782)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,4097555629,0,36878000661,[(223, 20001225381664),(127, 38354906318608)],[255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,5141322101536,0,43424786929406,[(31, 24585333774)],[287,319,351,383,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2641168928828,0,25923714720450,[(287, 17501072208956),(63, 28682889403)],[319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,7294516462534,0,60856284872980,[(287, -15072360526986),(95, 28682889403)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4794363289826,0,43149269608434,[(351, 20001225381664),(319, -17225554887984),(127, 32780445032)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,2500153172708,0,22501378554372,[(351, 38354906318608),(223, 32780445032)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(479, 22501378554372),(383, 43149269608434),(255, 36878000661)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,223,255,287,319,351,383,479]⟩
def initial : Sparse.Cells := [(19, 45, 179374044993741),(18, 9, -142242352636911),(17, 24, -919063612416045),(16, 6, -317534433451155),(15, 9, -218682023135343),(14, 3, -116786073019560),(13, 12, 2142596447001),(12, 3, -54935698432500),(11, 9, -348119538132963),(10, 3, -155617327518846),(9, 6, -154571264079069),(8, 3, -62574227746917),(7, 3, -116859829020882),(6, 3, -100076525337537),(5, 3, -98093113802361),(4, 1, -32709997267674),(3, 2, -65419994535348),(2, 1, -32718192378932),(1, 1, -32718192378932),(0, 1, -32722289934561)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,2,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10661

namespace NOTTKernel.R10661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10661

namespace NOTTKernel.R10661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10661

namespace NOTTKernel.R10661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10661

namespace NOTTKernel.R10661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10661

namespace NOTTKernel.R10661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10661

namespace NOTTKernel.R10661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,95,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10661
