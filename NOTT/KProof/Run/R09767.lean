import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,15,31,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨556920000000000,5570276802855186240,[1,1,1,2,1,3,2,5,3,8,5,13,8,21,13,34],[[176755930070678868000000,15],[1626000627316010400000000,1,6],[1041912358618294800000000,1,7],[1346003568982800000000,1,0],[1346003568982800000000,1,1],[1346003568982800000000,1,2],[1346003568982800000000,1,3],[1346003568982800000000,1,4],[1346003568982800000000,1,5],[1,33,5,0,5302677902120366040000000000],[1,34,5,1,5302677902120366040000000000],[1,33,7,0,5302677902120366040000000000],[1,34,7,1,1767559300706788680000000000],[1,33,15,0,5302677902120366040000000000],[1,34,15,1,1060535580424073208000000000],[1,33,23,0,5302677902120366040000000000],[1,34,23,1,1767559300706788680000000000],[1,33,31,0,10605355804240732080000000000],[1,34,31,1,1325669475530091510000000000],[1,33,47,0,5302677902120366040000000000],[1,34,47,1,1060535580424073208000000000],[1,33,63,0,15908033706361098120000000000],[1,34,63,1,1223694900489315240000000000],[1,33,95,0,10605355804240732080000000000],[1,34,95,1,1325669475530091510000000000],[1,33,127,0,26513389510601830200000000000],[1,34,127,1,1262542357647706200000000000],[1,33,191,0,15908033706361098120000000000],[1,34,191,1,1223694900489315240000000000],[1,33,255,0,42421423216962928320000000000],[1,34,255,1,1247688918145968480000000000]]⟩
def wire : List Int := ([8,7,-1032142451044,16,0,0,0,480497918435,0,0,1,1,0,480256231376,0,1,0,241687059,2,1,0,480256231376,0,1,0,241687059,3,2,1,480014544317,0,2,2,483374118,1,483374118,5,2,1,480014544317,-9521435578037,1,1,483374118,7,3,1,479772857258] ++ ([-3173811859346,2,5,725061177,3,725061177,11,3,1,479772857258,0,1,3,725061177,15,4,1,479531170199,-1904287115608,2,11,966748236,7,966748236,23,4,1,479531170199,-3173811859346,1,7,966748236,31,5,1,479289483140,-2380358894510,2,23,1208435295,15,1208435295,47,5,1,479289483140,-1904287115608,1] ++ [15,1208435295,63,6,1,479047796081,-2197254364163,2,47,1450122354,31,1450122354,95,6,1,187326431478,-2380358894510,1,31,1751778309972,127,7,1,187084744419,-2267008470962,2,95,1691809413,63,2043741361634,191,7,1,291963051662,-2197254364163,1,63,1309593210933,255,8,1,0,-2240337783068,2,191,2335704413296,127,1496677955352]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,95,127,191,255],16,255,-1032142451044,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,480497918435,0,3253773380622,[],[0,1,2,3,5,7,11,15,23,31,47,63,95,127,191,255]⟩] (HAppend.hAppend [⟨1,480256231376,0,3253531693563,[(0, 241687059)],[1,3,5,7,11,15,23,31,47,63,95,127,191,255]⟩] [⟨2,480256231376,0,3253531693563,[(0, 241687059)],[2,3,7,11,15,23,31,47,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,480014544317,0,3253048319445,[(2, 483374118),(1, 483374118)],[3,7,11,15,23,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,480014544317,-9521435578037,3253048319445,[(1, 483374118)],[5,7,15,23,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,479772857258,-3173811859346,3252323258268,[(5, 725061177),(3, 725061177)],[7,15,23,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,479772857258,0,3252323258268,[(3, 725061177)],[11,15,31,47,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,479531170199,-1904287115608,3251356510032,[(11, 966748236),(7, 966748236)],[15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,479531170199,-3173811859346,3251356510032,[(7, 966748236)],[23,31,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,479289483140,-2380358894510,3250148074737,[(23, 1208435295),(15, 1208435295)],[31,63,95,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,479289483140,-1904287115608,3541869439340,[(15, 1208435295)],[47,63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,479047796081,-2197254364163,3540419316986,[(47, 1450122354),(31, 1450122354)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,187326431478,-2380358894510,1498369764765,[(31, 1751778309972)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,187084744419,-2267008470962,1496677955352,[(95, 1691809413),(63, 2043741361634)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,291963051662,-2197254364163,2335704413296,[(63, 1309593210933)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,-2240337783068,0,[(191, 2335704413296),(127, 1496677955352)],[255]⟩])))))).toArray,[3,5,7,11,15,23,31,47,63,95,127,191]⟩
def initial : Sparse.Cells := [(15, 34, 8312140455177),(14, 13, -24891466288455),(13, 21, -28590787691617),(12, 8, -13256781837576),(11, 13, -41916178030584),(10, 5, -14664021303835),(9, 8, -27271008317352),(8, 3, -12610612319400),(7, 5, -14670063480310),(6, 2, -2061384657380),(5, 3, -12613512564108),(4, 1, -10552852967904),(3, 2, -2062834779734),(2, 1, -1031900763985),(1, 1, -1031900763985),(0, 1, -1032142451044)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,40,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09767

namespace NOTTKernel.R09767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09767

namespace NOTTKernel.R09767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09767

namespace NOTTKernel.R09767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09767

namespace NOTTKernel.R09767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09767

namespace NOTTKernel.R09767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09767

namespace NOTTKernel.R09767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,15,31,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09767
