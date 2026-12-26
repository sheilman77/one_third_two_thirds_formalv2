import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019622027593,[],[[30611045348790000,7,6,7],[34694477325610000,7,7,8],[17347238662805000000,32,8,200,1849,9245,3],[21802252880000000,1,0],[21802252880000000,1,1],[21802252880000000,1,2],[21802252880000000,1,3],[21802252880000000,1,4],[21802252880000000,1,5],[21802252880000000,1,6],[21802252880000000,1,7],[21802252880000000,1,8]]⟩
def wire : List Int := (([9,7,-29301500942442,17,0,0,0,3489069760151,0,0,1,1,0,3486889534863,0,1,0,2180225288,2,1,0,3486889534863,0,1,0,2180225288,3,2,1,3484709309575,0,2,2,4360450576,1,4360450576,5,2,1,3484709309575,0,1,1,4360450576,7,3,1,3482529084287] ++ [0,2,5,6540675864,3,6540675864,15,4,1,3480348858999,0,1,7,8720901152,31,5,1,4340499867640,0,1,15,-4300755043205,63,6,1,5099157174497,0,1,31,-4551943841142,127,7,1,1275034882186,0,1,63,26768856046177,191,7,1,3826302517599,0,1,63,8909982598286,255,8]) ++ ([1,2180225288,0,2,191,30592978338488,127,10182837255184,287,6,1,4338319642352,0,1,31,13081351728,319,7,1,5096976949209,0,2,287,-5310601147999,63,15261577016,383,8,1,1272854656898,0,2,319,30592978338488,127,17441802304,447,8,1,3824122292311,0,2,319,10182837255184,191,17441802304,511,9] ++ [1,0,0,3,447,34417100630799,383,11455691912082,255,19622027592]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,287,319,383,447,511],17,511,-29301500942442,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3489069760151,0,28140418697486,[],[0,1,2,3,5,7,15,31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend [⟨1,3486889534863,0,28138238472198,[(0, 2180225288)],[1,3,5,7,15,31,63,127,191,255,287,319,383,447,511]⟩] [⟨2,3486889534863,0,28138238472198,[(0, 2180225288)],[2,3,7,15,31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3484709309575,0,28133878021622,[(2, 4360450576),(1, 4360450576)],[3,7,15,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3484709309575,0,28133878021622,[(1, 4360450576)],[5,7,15,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3482529084287,0,28127337345758,[(5, 6540675864),(3, 6540675864)],[7,15,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,3480348858999,0,28118616444606,[(7, 8720901152)],[15,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4340499867640,0,32419371487811,[(15, -4300755043205)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,5099157174497,0,36971315328953,[(31, -4551943841142)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1275034882186,0,10202459282776,[(63, 26768856046177)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,3826302517599,0,30612600366080,[(63, 8909982598286)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,2180225288,0,19622027592,[(191, 30592978338488),(127, 10182837255184)],[255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,4338319642352,0,36738069102571,[(31, 13081351728)],[287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5096976949209,0,42048670250570,[(287, -5310601147999),(63, 15261577016)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,1272854656898,0,11455691912082,[(319, 30592978338488),(127, 17441802304)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,3824122292311,0,34417100630799,[(319, 10182837255184),(191, 17441802304)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(447, 34417100630799),(383, 11455691912082),(255, 19622027592)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,191,255,287,319,383,447]⟩
def initial : Sparse.Cells := [(16, 24, 74573460032637),(15, 9, -257503224566646),(14, 9, -81465757723149),(13, 6, -230985328577793),(12, 3, -100702117143117),(11, 6, 569577270951),(10, 3, -87667244926869),(9, 3, -34090624583196),(8, 3, -114397192721727),(7, 3, -100741361198301),(6, 3, -87839096068686),(5, 3, -87865258772142),(4, 1, -29294960266578),(3, 2, -58589920533156),(2, 1, -29299320717154),(1, 1, -29299320717154),(0, 1, -29301500942442)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10769

namespace NOTTKernel.R10769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10769

namespace NOTTKernel.R10769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10769

namespace NOTTKernel.R10769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10769

namespace NOTTKernel.R10769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10769

namespace NOTTKernel.R10769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10769

namespace NOTTKernel.R10769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10769
