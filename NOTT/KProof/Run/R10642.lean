import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004328081118,[],[[509646901110800000,0,4,5],[271076838768500000,0,7,8],[10963813006040000,7,4,5],[464382520350000,32,7,20000,171607,9245,3],[5435468250980000000,32,8,200,1849,9245,3],[4808979020000000,1,0],[4808979020000000,1,1],[4808979020000000,1,2],[4808979020000000,1,3],[4808979020000000,1,4],[4808979020000000,1,5],[4808979020000000,1,6],[4808979020000000,1,7],[4808979020000000,1,8]]⟩
def wire : List Int := (([9,7,-12397414382828,17,0,0,0,1100709381720,0,0,1,1,0,1100228483818,0,1,0,480897902,2,1,0,1100228483818,0,1,0,480897902,3,2,1,1099747585916,0,2,2,961795804,1,961795804,5,2,1,1099747585916,0,1,1,961795804,7,3,1,1099266688014] ++ [0,2,5,1442693706,3,1442693706,15,4,1,1371291362378,0,1,7,-1088098697456,31,5,1,1923591607,0,1,15,6846838853855,47,5,1,2467191765080,0,1,15,-383033002402,63,6,1,1097823994309,0,2,47,8216206624626,31,-6575402416212,95,6,1,1442693705,0,1,31,2885387412]) ++ ([127,7,1,1097343096407,0,2,95,-7671302818914,63,3366285314,175,6,1,2457423216771,0,1,47,58611289854,191,7,1,1088055446000,0,2,175,9585574395397,63,68379838163,255,8,1,1087574548098,0,2,191,3847183216,127,78148386472,383,8,1,9768548309,0,1,127,11411364772469,511,9] ++ [1,0,0,2,383,87916934781,255,9788170932882]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,383,511],17,511,-12397414382828,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1100709381720,0,7959527431663,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,383,511]⟩] (HAppend.hAppend [⟨1,1100228483818,0,7959046533761,[(0, 480897902)],[1,3,5,7,15,31,47,63,95,127,175,191,255,383,511]⟩] [⟨2,1100228483818,0,7959046533761,[(0, 480897902)],[2,3,7,15,31,47,63,95,127,175,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1099747585916,0,7958084737957,[(2, 961795804),(1, 961795804)],[3,7,15,31,47,63,95,127,175,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1099747585916,0,7958084737957,[(1, 961795804)],[5,7,15,31,47,63,95,127,175,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1099266688014,0,7956642044251,[(5, 1442693706),(3, 1442693706)],[7,15,31,47,63,95,127,175,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,1371291362378,0,9044740741707,[(7, -1088098697456)],[15,31,47,63,95,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1923591607,0,2197901887852,[(15, 6846838853855)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,2467191765080,0,18076604578887,[(15, -383033002402)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1097823994309,0,9860397954261,[(47, 8216206624626),(31, -6575402416212)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1442693705,0,2195016500440,[(31, 2885387412)],[95,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1097343096407,0,9866319319354,[(95, -7671302818914),(63, 3366285314)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨12,2457423216771,0,19377592511495,[(47, 58611289854)],[175,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1088055446000,0,9792018116098,[(175, 9585574395397),(63, 68379838163)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,1087574548098,0,9788170932882,[(191, 3847183216),(127, 78148386472)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,9768548309,0,87916934781,[(127, 11411364772469)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 87916934781),(255, 9788170932882)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255,383]⟩
def initial : Sparse.Cells := [(16, 27, 12633776150988),(15, 9, 3227925874917),(14, 18, -167572478928834),(13, 9, -68836081978722),(12, 3, -41421148216260),(11, 9, -99474357077304),(10, 3, -19898710354815),(9, 6, -56581935977631),(8, 3, -41596982085822),(7, 3, -19907366517051),(6, 3, -40447883078616),(5, 3, -37183586986248),(4, 1, -12395971689122),(3, 2, -24791943378244),(2, 1, -12396933484926),(1, 1, -12396933484926),(0, 1, -12397414382828)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,50,[]⟩]
def batchB001 : List Choice := [⟨5,50,[]⟩,⟨7,30,[]⟩]
def batchB003 : List Choice := [⟨15,16,[]⟩,⟨31,10,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10642

namespace NOTTKernel.R10642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10642

namespace NOTTKernel.R10642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10642

namespace NOTTKernel.R10642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10642

namespace NOTTKernel.R10642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10642

namespace NOTTKernel.R10642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10642

namespace NOTTKernel.R10642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10642

namespace NOTTKernel.R10642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10642

namespace NOTTKernel.R10642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10642
