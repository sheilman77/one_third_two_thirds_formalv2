import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000669012723,[],[[473329435797700000,0,2,3],[428704720061600000,0,3,4],[57018096223400000,0,5,6],[4095730524200000000,1,6],[955732460000000,1,0],[955732460000000,1,1],[955732460000000,1,2],[955732460000000,1,3],[955732460000000,1,4],[955732460000000,1,5]]⟩
def wire : List Int := (([7,2,-6627175009286,24,0,0,0,410146491896,0,0,1,1,0,410050918650,0,1,0,95573246,2,1,1,410050918650,0,1,0,95573246,3,2,1,409955345404,0,2,2,191146492,1,191146492,5,2,1,409955345404,0,1,1,191146492,7,3,1,409859772158] ++ [0,2,5,286719738,3,286719738,9,2,1,409955345404,0,1,1,4733485504469,11,3,1,409859772158,0,2,9,286719738,3,4733581077715,13,3,1,409859772158,0,2,9,286719738,5,286719738,15,4,1,409764198912,0,3,13,382292984,11,382292984,7,382292984,19,3]) ++ ([1,409859772158,0,1,3,4287333920354,23,4,1,409764198912,0,2,19,382292984,7,4287429493600,27,4,1,409764198912,0,2,19,4733676650961,11,382292984,31,5,1,409668625666,0,3,27,477866230,23,477866230,15,477866230,35,3,1,409859772158,0,1,3,286719738,39,4] ++ ([1,409764198912,0,2,35,382292984,7,382292984,43,4,1,409764198912,0,2,35,4733676650961,11,382292984,47,5,1,409668625666,0,3,43,477866230,39,477866230,15,477866230,51,4,1,409764198912,0,2,35,4287429493600,19,382292984,55,5,1,409668625666,0,3,51,477866230] ++ [39,4287525066846,23,477866230,59,5,1,409668625666,0,3,51,4733772224207,43,477866230,27,477866230,63,6,1,409573052420,0,4,59,573439476,55,573439476,47,573439476,31,573439476,95,6,1,95573246,0,1,31,3027619276754,127,7,1,0,0,2,95,669012722,63,2867011366940])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127],24,127,-6627175009286,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,410146491896,0,2869018405106,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] [⟨1,410050918650,0,2868922831860,[(0, 95573246)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩]) (HAppend.hAppend [⟨2,410050918650,0,2868922831860,[(0, 95573246)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (HAppend.hAppend [⟨3,409955345404,0,2868731685368,[(2, 191146492),(1, 191146492)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,409955345404,0,2868731685368,[(1, 191146492)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,409859772158,0,2868444965630,[(5, 286719738),(3, 286719738)],[7,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,409955345404,0,2868731685368,[(1, 4733485504469)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,409859772158,0,2868444965630,[(9, 286719738),(3, 4733581077715)],[11,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,409859772158,0,2868444965630,[(9, 286719738),(5, 286719738)],[13,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,409764198912,0,2868062672646,[(13, 382292984),(11, 382292984),(7, 382292984)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,409859772158,0,2868444965630,[(3, 4287333920354)],[19,23,27,31,51,55,59,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,409764198912,0,2868062672646,[(19, 382292984),(7, 4287429493600)],[23,31,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,409764198912,0,2868062672646,[(19, 4733676650961),(11, 382292984)],[27,31,59,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,409668625666,0,2867584806416,[(27, 477866230),(23, 477866230),(15, 477866230)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,409859772158,0,2868444965630,[(3, 286719738)],[35,39,43,47,51,55,59,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,409764198912,0,2868062672646,[(35, 382292984),(7, 382292984)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,409764198912,0,2868062672646,[(35, 4733676650961),(11, 382292984)],[43,47,59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,409668625666,0,2867584806416,[(43, 477866230),(39, 477866230),(15, 477866230)],[47,63,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,409764198912,0,2868062672646,[(35, 4287429493600),(19, 382292984)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,409668625666,0,2867584806416,[(51, 477866230),(39, 4287525066846),(23, 477866230)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,409668625666,0,2867584806416,[(51, 4733772224207),(43, 477866230),(27, 477866230)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,409573052420,0,2867011366940,[(59, 573439476),(55, 573439476),(47, 573439476),(31, 573439476)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,95573246,0,669012722,[(31, 3027619276754)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(95, 669012722),(63, 2867011366940)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95]⟩
def initial : Sparse.Cells := [(23, 82, 34548494650321),(22, 18, 7842781216949),(21, 64, -156795056279784),(20, 14, -771975532970),(19, 14, -32741718939720),(18, 4, -9356688304840),(17, 18, -76663696168935),(16, 5, -9464624594245),(15, 5, -33131096384130),(14, 2, -13253203139620),(13, 18, -46654365764623),(12, 5, -890530193013),(11, 5, -11695860381050),(10, 2, -4679108738388),(9, 8, -34076576782700),(8, 2, -8519908781643),(7, 3, -5679921635499),(6, 1, -1893593931571),(5, 3, -19879804709430),(4, 1, -6626888289548),(3, 2, -13253776579096),(2, 1, -6627079436040),(1, 1, -6627079436040),(0, 1, -6627175009286)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,53,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,41,[25,31]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩]
def batchB017 : List Choice := [⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB017))⟩
end NOTTKernel.R02219

namespace NOTTKernel.R02219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02219

namespace NOTTKernel.R02219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02219

namespace NOTTKernel.R02219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02219

namespace NOTTKernel.R02219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02219

namespace NOTTKernel.R02219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02219

namespace NOTTKernel.R02219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02219

namespace NOTTKernel.R02219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB017))
end NOTTKernel.R02219

namespace NOTTKernel.R02219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02219
