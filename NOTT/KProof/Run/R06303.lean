import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,9],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005961781162,[],[[128978357142800000,0,1,2],[603751960117000000,0,2,3],[72954484534500000,4,1,2],[7295448453450000,7,2,3],[7303965283680000000,1,6],[4840622913680000,7,5,6],[8516830230000000,1,0],[8516830230000000,1,1],[8516830230000000,1,2],[8516830230000000,1,3],[8516830230000000,1,4],[8516830230000000,1,5]]⟩
def wire : List Int := (([7,6,-7888037924859,23,0,0,0,788617491244,0,0,1,1,0,1022205044274,0,1,0,-233587553030,2,1,1,5110098135,0,1,0,783507393109,3,2,1,238697651165,0,2,2,-467175106060,1,1567014786218,5,2,1,786914125200,0,1,1,1760365409576,7,3,1,3406732091] ++ [0,2,5,2350522179327,3,705872757222,9,2,1,1871211889116,0,1,1,4339505911486,11,3,1,1087704496007,0,2,9,2350522179327,3,3490499066644,13,3,1,1635920970042,0,2,9,1995656328650,5,-2547020534526,15,4,1,852413576933,0,3,13,3134029572436,11,941163676296,7,-3396027379368,23,4]) ++ ([1,2555049068,0,1,7,3406732092,31,5,1,851561893910,0,2,23,-4245034224210,15,4258415115,45,4,1,1030693313132,0,1,13,2420910627640,47,5,1,247185920023,0,2,45,3917536965545,15,3026138284550,63,6,1,246334237000,0,2,47,5110098138,31,3631365941460,73,3,1,1624877652116] ++ ([0,1,9,739002711000,75,4,1,841370259007,0,2,73,3134029572436,11,985336948000,77,4,1,1389586733042,0,2,73,2230947247724,13,985336948000,79,5,1,606079339933,0,3,77,3917536965545,75,1176454595370,15,1231671185000,95,6,1,605227656910,0,2,79,5110098138,31,1478005422000,109,5] ++ [1,784359076132,0,2,77,3026138284550,45,1231671185000,111,6,1,851683023,0,3,109,4701044358654,79,3631365941460,47,1478005422000,127,7,1,0,0,3,111,5961781161,95,4236593598370,63,1724339659000])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,73,75,77,79,95,109,111,127],23,127,-7888037924859,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,788617491244,0,2136283152613,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,73,75,77,79,95,109,111,127]⟩] [⟨1,1022205044274,0,3386965651782,[(0, -233587553030)],[1,3,5,7,9,11,13,15,23,31,45,47,63,73,75,77,79,95,109,111,127]⟩]) (HAppend.hAppend [⟨2,5110098135,0,1352775759504,[(0, 783507393109)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127]⟩] (HAppend.hAppend [⟨3,238697651165,0,1819950865564,[(2, -467175106060),(1, 1567014786218)],[3,7,11,15,23,31,47,63,75,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,786914125200,0,3464600287669,[(1, 1760365409576)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3406732091,0,1114078108342,[(5, 2350522179327),(3, 705872757222)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1871211889116,0,7801791343334,[(1, 4339505911486)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1087704496007,0,5451269164007,[(9, 2350522179327),(3, 3490499066644)],[11,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1635920970042,0,7644135060147,[(9, 1995656328650),(5, -2547020534526)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,852413576933,0,4510105487711,[(13, 3134029572436),(11, 941163676296),(7, -3396027379368)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2555049068,0,1110671376250,[(7, 3406732092)],[23,31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,851561893910,0,5355705600460,[(23, -4245034224210),(15, 4258415115)],[31,63,95,127]⟩] (List.replicate 13 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1030693313132,0,5401504168706,[(13, 2420910627640)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,247185920023,0,1483967203161,[(45, 3917536965545),(15, 3026138284550)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,246334237000,0,1724339659000,[(47, 5110098138),(31, 3631365941460)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨15,1624877652116,0,7947811890427,[(9, 739002711000)],[73,75,77,79,95,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,841370259007,0,4813782317991,[(73, 3134029572436),(11, 985336948000)],[75,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1389586733042,0,7554864688166,[(73, 2230947247724),(13, 985336948000)],[77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,606079339933,0,3637327722621,[(77, 3917536965545),(75, 1176454595370),(15, 1231671185000)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,605227656910,0,4236593598370,[(79, 5110098138),(31, 1478005422000)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨20,784359076132,0,4707006139815,[(77, 3026138284550),(45, 1231671185000)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,851683023,0,5961781161,[(109, 4701044358654),(79, 3631365941460),(47, 1478005422000)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 5961781161),(95, 4236593598370),(63, 1724339659000)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,73,75,77,79,95,109,111]⟩
def initial : Sparse.Cells := [(22, 77, 85261018843487),(21, 30, 52158184842567),(20, 5, -3847404913933),(19, 26, -76022845746235),(18, 15, -25847932908620),(17, 3, -9536239552271),(16, 4, -5529992022236),(15, 1, -3043116855403),(14, 21, -37415740084295),(13, 10, -10902242470050),(12, 2, -5852922585312),(11, 11, -66509623951685),(10, 3, -16715088507747),(9, 8, -37093500092228),(8, 2, -10694743840592),(7, 3, -8576915583269),(6, 1, -3782119566403),(5, 3, -16725308704023),(4, 1, -6361260068313),(3, 2, -14126316329481),(2, 1, -7104530531750),(1, 1, -8121625477889),(0, 1, -7888037924859)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,85,[50,51,61,71,75,81]⟩]
def batchB001 : List Choice := [⟨3,28,[]⟩,⟨5,20,[]⟩,⟨7,23,[1,2,17]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[1]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06303

namespace NOTTKernel.R06303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06303

namespace NOTTKernel.R06303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06303

namespace NOTTKernel.R06303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06303

namespace NOTTKernel.R06303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06303

namespace NOTTKernel.R06303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06303

namespace NOTTKernel.R06303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06303

namespace NOTTKernel.R06303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,9],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06303
