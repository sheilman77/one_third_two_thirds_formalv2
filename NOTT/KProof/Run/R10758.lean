import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,31,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047193033806,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[15385088771960000000,32,8,200,1849,9245,3],[52436704230000000,1,0],[52436704230000000,1,1],[52436704230000000,1,2],[52436704230000000,1,3],[52436704230000000,1,4],[52436704230000000,1,5],[52436704230000000,1,6],[52436704230000000,1,7],[52436704230000000,1,8]]⟩
def wire : List Int := (([9,7,-24998728107530,20,0,0,0,3124210788197,0,0,1,1,0,3118967117774,0,1,0,5243670423,2,1,0,3118967117774,0,1,0,5243670423,3,2,1,3113723447351,0,2,2,10487340846,1,10487340846,5,2,1,3113723447351,0,1,1,10487340846,7,3,1,3108479776928] ++ [0,2,5,15731011269,3,15731011269,15,4,1,3868028869360,0,1,7,-3038196369728,31,5,1,4818699673229,0,1,15,-4753354019345,63,6,1,4813456002806,0,1,31,31462022538,127,7,1,6333366877,0,1,63,33649858451503,159,6,1,4817609976775,0,1,31,6538178724,191,7]) ++ ([1,4812366306352,0,2,159,36705692961,63,7627875178,255,8,1,5243670423,0,2,191,38456981087432,127,8717571632,271,5,1,3862785198937,0,1,15,26218352115,287,6,1,4813456002806,0,2,271,-5704024823214,31,31462022538,319,7,1,4808212332383,0,2,287,36705692961,63,36705692961,383,8] ++ [1,1089696454,0,2,319,38456981087432,127,41949363384,415,7,1,4812366306352,0,2,287,7627875178,159,36705692961,447,8,1,4807122635929,0,3,415,41949363384,319,8717571632,191,41949363384,511,9,1,0,0,3,447,43264103723361,383,9807268086,255,47193033807]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,159,191,255,271,287,319,383,415,447,511],20,511,-24998728107530,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3124210788197,0,25972988738976,[],[0,1,2,3,5,7,15,31,63,127,159,191,255,271,287,319,383,415,447,511]⟩] [⟨1,3118967117774,0,25967745068553,[(0, 5243670423)],[1,3,5,7,15,31,63,127,159,191,255,271,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,3118967117774,0,25967745068553,[(0, 5243670423)],[2,3,7,15,31,63,127,159,191,255,271,287,319,383,415,447,511]⟩] [⟨3,3113723447351,0,25957257727707,[(2, 10487340846),(1, 10487340846)],[3,7,15,31,63,127,159,191,255,271,287,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3113723447351,0,25957257727707,[(1, 10487340846)],[5,7,15,31,63,127,159,191,255,271,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3108479776928,0,25941526716438,[(5, 15731011269),(3, 15731011269)],[7,15,31,63,127,159,191,255,271,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3868028869360,0,28979723086166,[(7, -3038196369728)],[15,31,63,127,159,191,255,271,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4818699673229,0,33733077105511,[(15, -4753354019345)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4813456002806,0,33701615082973,[(31, 31462022538)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨9,6333366877,0,51756631470,[(63, 33649858451503)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,4817609976775,0,38540879814200,[(31, 6538178724)],[159,191,255,415,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,4812366306352,0,38504174121239,[(159, 36705692961),(63, 7627875178)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,5243670423,0,47193033807,[(191, 38456981087432),(127, 8717571632)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3862785198937,0,32799469225265,[(15, 26218352115)],[271,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,4813456002806,0,38503494048479,[(271, -5704024823214),(31, 31462022538)],[287,319,383,415,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4808212332383,0,38466788355518,[(287, 36705692961),(63, 36705692961)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,1089696454,0,9807268086,[(319, 38456981087432),(127, 41949363384)],[383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4812366306352,0,43306053086745,[(287, 7627875178),(159, 36705692961)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,4807122635929,0,43264103723361,[(415, 41949363384),(319, 8717571632),(191, 41949363384)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 43264103723361),(383, 9807268086),(255, 47193033807)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,127,159,191,255,271,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(19, 45, 338018573333367),(18, 24, -790014601878819),(17, 9, -297332820688110),(16, 12, 51922607626998),(15, 9, -297083582249970),(14, 6, -199231870132038),(13, 3, -83937732307815),(12, 9, 37229653703229),(11, 6, -196305897536187),(10, 3, -98256834886023),(9, 3, 2767511999928),(8, 3, -98182063354581),(7, 3, -98276449422195),(6, 3, -84016387364160),(5, 3, -74901798254976),(4, 1, -24982997096261),(3, 2, -49965994192522),(2, 1, -24993484437107),(1, 1, -24993484437107),(0, 1, -24998728107530)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10758

namespace NOTTKernel.R10758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10758

namespace NOTTKernel.R10758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10758

namespace NOTTKernel.R10758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10758

namespace NOTTKernel.R10758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10758

namespace NOTTKernel.R10758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10758

namespace NOTTKernel.R10758
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,31,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10758
