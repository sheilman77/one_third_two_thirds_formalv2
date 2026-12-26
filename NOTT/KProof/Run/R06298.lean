import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006892743101,[],[[335889785520000000,0,2,3],[15344770643900000,0,4,5],[129753088767200000,4,1,2],[25950617753440000,7,2,3],[1297530887672000000000,5,3,5],[11847612643830000000,1,6],[113754300875000000,27,7958],[9846775860000000,1,0],[9846775860000000,1,1],[9846775860000000,1,2],[9846775860000000,1,3],[9846775860000000,1,4],[9846775860000000,1,5]]⟩
def wire : List Int := (([7,6,-10641489226268,16,0,0,0,1398883879395,-682525805250,0,1,1,0,3434892942366,-682525805250,1,0,-2036009062971,2,1,1,5908065515,0,1,0,1392975813880,3,2,1,2041917128486,0,2,2,-4072018125942,1,2785951627760,5,2,1,1396914524224,-682525805250,1,1,4075956836284,7,3,1,3938710344] ++ [0,2,5,4178927441640,3,6113935254426,9,2,1,3433908264780,-682525805250,1,1,3360867210372,11,3,1,2040932450900,0,2,9,4178927441640,3,3361851887958,13,3,1,1395929846638,-682525805250,2,9,6113935254426,5,2954032758,15,4,1,2954032758,0,3,13,5571903255520,11,8151913672568,7,3938710344,23,4]) ++ ([1,2954032758,0,1,7,3938710344,31,5,1,1969355172,0,2,23,4923387930,15,4923387930,43,4,1,3337478660986,0,1,11,-5032737133905,47,5,1,1299500242844,0,2,43,10189892090710,15,-6329283343991,63,6,1,1298515565258,0,2,47,5908065516,31,-7779277260516,127,7,1,0] ++ [0,1,63,9089608956806]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,127],16,127,-10641489226268,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1398883879395,-682525805250,4754086736928,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,127]⟩] (HAppend.hAppend [⟨1,3434892942366,-682525805250,9574078072488,[(0, -2036009062971)],[1,3,5,7,9,11,13,15,23,31,43,47,63,127]⟩] [⟨2,5908065515,0,3361110923048,[(0, 1392975813880)],[2,3,7,11,15,23,31,43,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2041917128486,0,7433129048990,[(2, -4072018125942),(1, 2785951627760)],[3,7,11,15,23,31,43,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1396914524224,-682525805250,5498121236204,[(1, 4075956836284)],[5,7,13,15,23,31,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3938710344,0,1319193794564,[(5, 4178927441640),(3, 6113935254426)],[7,15,23,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3433908264780,-682525805250,13001093594166,[(1, 3360867210372)],[9,11,13,15,31,43,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2040932450900,0,9467168756788,[(9, 4178927441640),(3, 3361851887958)],[11,15,31,43,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1395929846638,-682525805250,6887158339740,[(9, 6113935254426),(5, 2954032758)],[13,15,31,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2954032758,0,1315255084220,[(13, 5571903255520),(11, 8151913672568),(7, 3938710344)],[15,31,47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2954032758,0,1315255084220,[(7, 3938710344)],[23,31,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1969355172,0,1310331696290,[(23, 4923387930),(15, 4923387930)],[31,63,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3337478660986,0,19285409113032,[(11, -5032737133905)],[43,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1299500242844,0,9095517022322,[(43, 10189892090710),(15, -6329283343991)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1298515565258,0,9089608956806,[(47, 5908065516),(31, -7779277260516)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(63, 9089608956806)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,43,47,63]⟩
def initial : Sparse.Cells := [(15, 22, 15888968961581),(14, 22, -184082428088151),(13, 11, -70011699290887),(12, 3, -36724289462835),(11, 11, -28563667652264),(10, 3, -15395005571240),(9, 8, -13222819348254),(8, 2, -13166334855138),(7, 3, -21626078061120),(6, 1, -9999156884117),(5, 3, -15406821702272),(4, 1, -9284067258205),(3, 2, -23212078199809),(2, 1, -9248513412388),(1, 1, -13360024094489),(0, 1, -11324015031518)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,75,[]⟩]
def batchB001 : List Choice := [⟨3,39,[]⟩]
def batchB002 : List Choice := [⟨5,56,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨23,4,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R06298

namespace NOTTKernel.R06298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06298

namespace NOTTKernel.R06298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06298

namespace NOTTKernel.R06298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06298

namespace NOTTKernel.R06298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06298

namespace NOTTKernel.R06298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06298

namespace NOTTKernel.R06298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06298

namespace NOTTKernel.R06298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06298

namespace NOTTKernel.R06298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB008))
end NOTTKernel.R06298

namespace NOTTKernel.R06298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06298
