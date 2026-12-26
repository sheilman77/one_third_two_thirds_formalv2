import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018286976511,[],[[48668934499680000,7,7,8],[25665532750160000000,32,8,200,1849,9245,3],[20318862790000000,1,0],[20318862790000000,1,1],[20318862790000000,1,2],[20318862790000000,1,3],[20318862790000000,1,4],[20318862790000000,1,5],[20318862790000000,1,6],[20318862790000000,1,7],[20318862790000000,1,8]]⟩
def wire : List Int := (([9,7,-44936695777189,17,0,0,0,5151393526542,0,0,1,1,0,5149361640263,0,1,0,2031886279,2,1,0,5149361640263,0,1,0,2031886279,3,2,1,5147329753984,0,2,2,4063772558,1,4063772558,5,2,1,5147329753984,0,1,1,4063772558,7,3,1,5145297867705] ++ [0,2,5,6095658837,3,6095658837,15,4,1,5143265981426,0,1,7,8127545116,23,4,1,5143265981426,0,1,7,8127545116,31,5,1,5141234095147,0,2,23,10159431395,15,10159431395,47,5,1,6350900462137,0,1,15,-6038172403555,63,6,1,6348868575858,0,2,47,12191317674]) ++ ([31,-7245806884266,127,7,1,6346836689579,0,1,63,14223203953,255,8,1,268244986343,0,1,127,48628733625888,303,6,1,6082655475794,0,1,47,1609469918058,319,7,1,6080623589515,0,2,303,14223203953,63,1877714904401,383,8,1,6078591703236,0,2,319,16255090232,127,2145959890744,511,9] ++ [1,0,0,2,383,54707325329124,255,2414204877087]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,303,319,383,511],17,511,-44936695777189,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5151393526542,0,43841833116847,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,303,319,383,511]⟩] (HAppend.hAppend [⟨1,5149361640263,0,43839801230568,[(0, 2031886279)],[1,3,5,7,15,23,31,47,63,127,255,303,319,383,511]⟩] [⟨2,5149361640263,0,43839801230568,[(0, 2031886279)],[2,3,7,15,23,31,47,63,127,255,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5147329753984,0,43835737458010,[(2, 4063772558),(1, 4063772558)],[3,7,15,23,31,47,63,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5147329753984,0,43835737458010,[(1, 4063772558)],[5,7,15,23,31,47,63,127,255,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5145297867705,0,43829641799173,[(5, 6095658837),(3, 6095658837)],[7,15,23,31,47,63,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5143265981426,0,43821514254057,[(7, 8127545116)],[15,31,47,63,127,255,303,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5143265981426,0,43821514254057,[(7, 8127545116)],[23,31,63,127,255,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5141234095147,0,43811354822662,[(23, 10159431395),(15, 10159431395)],[31,63,127,255,319,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6350900462137,0,51069353024602,[(15, -6038172403555)],[47,63,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6348868575858,0,51057161706928,[(47, 12191317674),(31, -7245806884266)],[63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,6346836689579,0,51042938502975,[(63, 14223203953)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,268244986343,0,2414204877087,[(127, 48628733625888)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,6082655475794,0,54737803623309,[(47, 1609469918058)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,6080623589515,0,54723580419356,[(303, 14223203953),(63, 1877714904401)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,6078591703236,0,54707325329124,[(319, 16255090232),(127, 2145959890744)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 54707325329124),(255, 2414204877087)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,255,303,319,383]⟩
def initial : Sparse.Cells := [(16, 30, 99694201147413),(15, 21, -1042934865922083),(14, 12, -596832354652680),(13, 3, -148035238199688),(12, 9, -27952608735891),(11, 9, -465611211368883),(10, 9, -465739220204460),(9, 3, -152863647953862),(8, 6, -269437304898024),(7, 3, -134749130743197),(6, 3, -134749130743197),(5, 3, -134773513378545),(4, 1, -44930600118352),(3, 2, -89861200236704),(2, 1, -44934663890910),(1, 1, -44934663890910),(0, 1, -44936695777189)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,2,[1]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10498

namespace NOTTKernel.R10498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10498

namespace NOTTKernel.R10498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10498

namespace NOTTKernel.R10498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10498

namespace NOTTKernel.R10498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10498

namespace NOTTKernel.R10498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10498

namespace NOTTKernel.R10498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10498
