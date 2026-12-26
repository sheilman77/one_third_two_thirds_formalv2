import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002298770272,[],[[336327934828500000,0,3,4],[616597968258100000,0,4,5],[23537048456700000000,25,7,20,173],[2873462840000000,1,0],[2873462840000000,1,1],[2873462840000000,1,2],[2873462840000000,1,3],[2873462840000000,1,4],[2873462840000000,1,5],[2873462840000000,1,6],[2873462840000000,1,7]]⟩
def wire : List Int := (([8,1,-7265293925406,19,0,0,0,473039739406,0,0,1,1,1,472752393122,0,1,0,287346284,2,1,1,472752393122,0,1,0,287346284,3,2,1,472465046838,0,2,2,574692568,1,574692568,5,2,1,472465046838,0,1,1,574692568,7,3,1,472177700554] ++ [0,2,5,862038852,3,862038852,11,3,1,472177700554,0,1,3,862038852,15,4,1,471890354270,0,2,11,1149385136,7,1149385136,21,3,1,472177700554,0,1,5,3364141387137,23,4,1,471890354270,0,2,21,1149385136,7,3364428733421,31,5,1,471603007986,0,2]) ++ ([23,1436731420,15,1436731420,39,4,1,471890354270,0,1,7,6167129067717,47,5,1,471603007986,0,2,39,1436731420,15,6167416414001,55,5,1,471603007986,0,2,39,3364716079705,23,1436731420,63,6,1,471315661702,0,3,55,1724077704,47,1724077704,31,1724077704,95,6,1,471315661702] ++ [0,1,31,1724077704,127,7,1,471028315418,0,2,95,2011423988,63,2011423988,191,7,1,287346284,0,1,63,3297198207926,255,8,1,0,0,2,191,2298770272,127,3768226523344]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,191,255],19,255,-7265293925406,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,473039739406,0,3305531250162,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,191,255]⟩] [⟨1,472752393122,0,3305243903878,[(0, 287346284)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,472752393122,0,3305243903878,[(0, 287346284)],[2,3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] [⟨3,472465046838,0,3304669211310,[(2, 574692568),(1, 574692568)],[3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,472465046838,0,3304669211310,[(1, 574692568)],[5,7,15,21,23,31,39,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,472177700554,0,3303807172458,[(5, 862038852),(3, 862038852)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,472177700554,0,3303807172458,[(3, 862038852)],[11,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,471890354270,0,3302657787322,[(11, 1149385136),(7, 1149385136)],[15,31,47,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,472177700554,0,3303807172458,[(5, 3364141387137)],[21,23,31,55,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,471890354270,0,3302657787322,[(21, 1149385136),(7, 3364428733421)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,471603007986,0,3301221055902,[(23, 1436731420),(15, 1436731420)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,471890354270,0,3302657787322,[(7, 6167129067717)],[39,47,55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,471603007986,0,3301221055902,[(39, 1436731420),(15, 6167416414001)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,471603007986,0,3301221055902,[(39, 3364716079705),(23, 1436731420)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,471315661702,0,3299496978198,[(55, 1724077704),(47, 1724077704),(31, 1724077704)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,471315661702,0,3770237947332,[(31, 1724077704)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,471028315418,0,3768226523344,[(95, 2011423988),(63, 2011423988)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,287346284,0,2298770272,[(63, 3297198207926)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(191, 2298770272),(127, 3768226523344)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(18, 57, 12924795564706),(17, 24, 9732374647142),(16, 33, -121214224839316),(15, 9, -51880219487838),(14, 24, -69400382343082),(13, 7, -8785991632284),(12, 8, -8760032388520),(11, 3, -3289322339955),(10, 9, -51895736187174),(9, 4, -15596564457124),(8, 1, -3900290499417),(7, 5, -36312102312830),(6, 2, -14527139695404),(5, 3, -21790709543106),(4, 1, -7264431886554),(3, 2, -14528863773108),(2, 1, -7265006579122),(1, 1, -7265006579122),(0, 1, -7265293925406)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,86,[]⟩]
def batchB001 : List Choice := [⟨2,83,[]⟩]
def batchB002 : List Choice := [⟨3,42,[]⟩,⟨5,24,[]⟩,⟨7,18,[]⟩]
def batchB005 : List Choice := [⟨11,18,[13]⟩,⟨15,9,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R06963

namespace NOTTKernel.R06963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06963

namespace NOTTKernel.R06963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06963

namespace NOTTKernel.R06963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06963

namespace NOTTKernel.R06963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06963

namespace NOTTKernel.R06963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06963

namespace NOTTKernel.R06963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06963

namespace NOTTKernel.R06963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06963

namespace NOTTKernel.R06963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R06963

namespace NOTTKernel.R06963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06963
