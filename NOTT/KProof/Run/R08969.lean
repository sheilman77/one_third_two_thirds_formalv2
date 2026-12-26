import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,127,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨75600000000000,756099465620511600,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,9,25,25,25],[[26315076390896160000000,0,5,6],[15714326895356880000000,15],[214194292303320000000000,32,8,100,997,9970,5],[110517356124000000000,1,0],[110517356124000000000,1,1],[110517356124000000000,1,2],[110517356124000000000,1,3],[110517356124000000000,1,4],[110517356124000000000,1,5],[110517356124000000000,1,6],[110517356124000000000,1,7],[110517356124000000000,1,8],[1,33,5,0,471429806860706400000000000],[1,34,5,1,471429806860706400000000000],[1,33,7,0,471429806860706400000000000],[1,34,7,1,157143268953568800000000000],[1,33,15,0,471429806860706400000000000],[1,34,15,1,94285961372141280000000000],[1,33,21,0,471429806860706400000000000],[1,34,21,1,471429806860706400000000000],[1,33,23,0,942859613721412800000000000],[1,34,23,1,235714903430353200000000000],[1,33,31,0,1414289420582119200000000000],[1,34,31,1,157143268953568800000000000],[1,33,47,0,471429806860706400000000000],[1,34,47,1,67347115265815200000000000],[1,33,63,0,1885719227442825600000000000],[1,34,63,1,117857451715176600000000000],[1,33,95,0,1414289420582119200000000000],[1,34,95,1,157143268953568800000000000],[1,33,127,0,3300008648024944800000000000],[1,34,127,1,132000345920997792000000000],[1,33,255,0,3300008648024944800000000000],[1,34,255,1,132000345920997792000000000],[1,33,511,0,3300008648024944800000000000],[1,34,511,1,132000345920997792000000000]]⟩
def wire : List Int := (([9,7,-1920637138671,18,0,0,0,284641466281,0,0,1,1,0,284495279302,0,1,0,146186979,2,1,0,284495279302,0,1,0,146186979,3,2,1,284349092323,0,2,2,292373958,1,292373958,5,2,1,284349092323,-6235844006094,1,1,292373958,7,3,1,284202905344] ++ [-2078614668698,2,5,438560937,3,438560937,11,3,1,284202905344,0,1,3,438560937,15,4,1,284056718365,-1247168801219,2,11,584747916,7,584747916,21,3,1,284202905344,-6235844006094,1,5,438560937,23,4,1,284056718365,-3117922003047,2,21,584747916,7,584747916,31,5,1,283910531386,-2078614668698,2]) ++ ([23,730934895,15,730934895,43,4,1,284056718365,0,1,11,584747916,47,5,1,283910531386,-890834858014,2,43,730934895,15,730934895,63,6,1,283764344407,-1558961001524,2,47,877121874,31,877121874,95,6,1,283764344407,-2078614668698,1,31,3481707332310,127,7,1,283618157428,-1746036321707,2,95,1023308853] ++ [63,1023308853,255,8,1,283471970449,-1746036321707,1,127,1169495832,511,9,1,0,-1746036321707,1,255,2551247734041]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,255,511],18,511,-1920637138671,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,284641466281,0,2556510465285,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,255,511]⟩] [⟨1,284495279302,0,2556364278306,[(0, 146186979)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,255,511]⟩]) (HAppend.hAppend [⟨2,284495279302,0,2556364278306,[(0, 146186979)],[2,3,7,11,15,23,31,43,47,63,95,127,255,511]⟩] [⟨3,284349092323,0,2556071904348,[(2, 292373958),(1, 292373958)],[3,7,11,15,23,31,43,47,63,95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,284349092323,-6235844006094,2556071904348,[(1, 292373958)],[5,7,15,21,23,31,47,63,95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,284202905344,-2078614668698,2555633343411,[(5, 438560937),(3, 438560937)],[7,15,23,31,47,63,95,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,284202905344,0,2555633343411,[(3, 438560937)],[11,15,31,43,47,63,95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,284056718365,-1247168801219,2555048595495,[(11, 584747916),(7, 584747916)],[15,31,47,63,95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,284202905344,-6235844006094,2555633343411,[(5, 438560937)],[21,23,31,63,95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,284056718365,-3117922003047,2555048595495,[(21, 584747916),(7, 584747916)],[23,31,63,95,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,283910531386,-2078614668698,2554317660600,[(23, 730934895),(15, 730934895)],[31,63,95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,284056718365,0,2555048595495,[(11, 584747916)],[43,47,63,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,283910531386,-890834858014,2554317660600,[(43, 730934895),(15, 730934895)],[47,63,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,283764344407,-1558961001524,2553440538726,[(47, 877121874),(31, 877121874)],[63,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,283764344407,-2078614668698,2553440538726,[(31, 3481707332310)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,283618157428,-1746036321707,2552417229873,[(95, 1023308853),(63, 1023308853)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,283471970449,-1746036321707,2551247734041,[(127, 1169495832)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨17,0,-1746036321707,0,[(255, 2551247734041)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,255]⟩
def initial : Sparse.Cells := [(17, 25, 3573397016599),(16, 25, -60207796334426),(15, 25, -60237033730226),(14, 9, -4638165033366),(13, 16, -55624451418176),(12, 7, -19664954344000),(11, 2, -3838350537762),(10, 9, -35973531024156),(9, 4, -20148389087712),(8, 1, -8155604022891),(7, 5, -15831720350500),(6, 2, -3839520033594),(5, 3, -11995124056485),(4, 1, -8156042583828),(3, 2, -3840397155468),(2, 1, -1920490951692),(1, 1, -1920490951692),(0, 1, -1920637138671)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩]
def batchB001 : List Choice := [⟨5,167,[]⟩]
def batchB002 : List Choice := [⟨7,21,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,29,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08969

namespace NOTTKernel.R08969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08969

namespace NOTTKernel.R08969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08969

namespace NOTTKernel.R08969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08969

namespace NOTTKernel.R08969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08969

namespace NOTTKernel.R08969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 12, 1310848833868158351597207670073713112060940684559312008780701463649184029642438628300470544179530897437299284693710252690327066115396440285259808700269671515136713546683876696428268329642625375971533940489513336518053526416613255408166995199682864556486397200967412379598492274458303868470384725300014927010645022730139639317279884322134157417579801931858107816607916880753743186505390226633984229393)] 8 9523759934648570464974853)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 5, 426341201900479869137899944646288363556069752435687400738860704764963550873561726890834528210983904600773034384802642781310969558527189203639229062954432072796991193105)] 3 532805679),(Sparse.frame 126 [(2251799813685248, 12, 397215496700224189482771525257468639527356961150159050431754173573091865392349863671945261902415299095292457552094226381343466728811503108076489011799959099408609605220057625038637862824481771086193953280916548802048569187720759168386440328583162987111625448312784791758978877681461117336270346956271506469783245554997066940736200373269273348526883668927205202947074965917407103492519287542068786591973393)] 1 63),(Sparse.frame 127 [(1125899906842624, 12, 1310848833868158351597207670073713112060940684559312008780701463649184029642438628300470544179530897437299284693710252690327066115396440285259808700269671515136713546683876696428268329642625375971533940489513336518053526416613255408166995199682864556486397200967412379598492274458303868470384725300014927010645022730139639317279884322134157417579801931858107816607916880753743186505390226633984229393)] 7 4650273405590122297351)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 167 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 71 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08969

namespace NOTTKernel.R08969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08969

namespace NOTTKernel.R08969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08969

namespace NOTTKernel.R08969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08969

namespace NOTTKernel.R08969
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,127,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08969
