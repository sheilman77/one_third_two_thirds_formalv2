import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,3,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002250867507,[],[[315103067066400000,0,3,4],[376905193596100000,0,4,5],[247382422325900000,0,5,6],[3030465850580000,7,0,1],[15152329252900000000,25,6,20,157],[3215525010000000,1,0],[3215525010000000,1,1],[3215525010000000,1,2],[3215525010000000,1,3],[3215525010000000,1,4],[3215525010000000,1,5],[3215525010000000,1,6]]⟩
def wire : List Int := (([7,1,-5424767091866,16,0,0,0,380619681281,0,0,1,1,1,1929315006,0,1,0,378690366275,2,1,1,683344713838,0,1,0,-302725032557,3,2,1,304654347563,0,2,2,757380732550,1,-605450065114,5,2,1,1607762505,0,1,1,643105002,7,3,1,304332795062] ++ [0,2,5,-908175097671,3,964657503,15,4,1,304011242561,0,1,7,1286210004,23,4,1,304011242561,0,1,7,3152316880668,31,5,1,303689690060,0,2,23,1607762505,15,1607762505,35,3,1,304332795062,0,1,3,3770016593464,39,4,1,304011242561,0,2,35,1286210004]) ++ ([7,3770338145965,47,5,1,303689690060,0,2,39,1607762505,15,3770659698466,55,5,1,303689690060,0,2,39,3152638433169,23,1607762505,63,6,1,303368137559,0,3,55,1929315006,47,1929315006,31,1929315006,95,6,1,321552501,0,1,31,4294033048613,127,7,1,0,0,2] ++ [95,2250867507,63,2123576962913]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,35,39,47,55,63,95,127],16,127,-5424767091866,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,380619681281,0,1599558624034,[],[0,1,2,3,5,7,15,23,31,35,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨1,1929315006,0,1220868257759,[(0, 378690366275)],[1,3,5,7,15,23,31,35,39,47,55,63,95,127]⟩] [⟨2,683344713838,0,2886745640481,[(0, -302725032557)],[2,3,7,15,23,31,35,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,304654347563,0,2129364907931,[(2, 757380732550),(1, -605450065114)],[3,7,15,23,31,35,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1607762505,0,1220225152757,[(1, 643105002)],[5,7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,304332795062,0,2128400250428,[(5, -908175097671),(3, 964657503)],[7,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,304011242561,0,2127114040424,[(7, 1286210004)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,304011242561,0,2127114040424,[(7, 3152316880668)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,303689690060,0,2125506277919,[(23, 1607762505),(15, 1607762505)],[31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,304332795062,0,2128400250428,[(3, 3770016593464)],[35,39,47,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,304011242561,0,2127114040424,[(35, 1286210004),(7, 3770338145965)],[39,47,55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,303689690060,0,2125506277919,[(39, 1607762505),(15, 3770659698466)],[47,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,303689690060,0,2125506277919,[(39, 3152638433169),(23, 1607762505)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,303368137559,0,2123576962913,[(55, 1929315006),(47, 1929315006),(31, 1929315006)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,321552501,0,2250867507,[(31, 4294033048613)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(95, 2250867507),(63, 2123576962913)],[127]⟩])))))).toArray,[1,2,3,5,7,15,23,31,35,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(15, 28, 11906018976179),(14, 6, 2088018967060),(13, 22, -36914198380009),(12, 8, 310312785953),(11, 8, -13590776771476),(10, 5, -8341335723579),(9, 2, -3081604995650),(8, 6, -23676179324618),(7, 3, -7116366943828),(6, 3, -16569458955820),(5, 3, -16573317585832),(4, 1, -5045433620589),(3, 2, -10621638182578),(2, 1, -5727492124423),(1, 1, -5046076725591),(0, 1, -5424767091866)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,96,[]⟩]
def batchB001 : List Choice := [⟨2,43,[]⟩,⟨3,25,[]⟩]
def batchB003 : List Choice := [⟨5,29,[]⟩,⟨7,12,[]⟩,⟨15,5,[4]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R07646

namespace NOTTKernel.R07646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07646

namespace NOTTKernel.R07646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07646

namespace NOTTKernel.R07646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07646

namespace NOTTKernel.R07646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07646

namespace NOTTKernel.R07646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07646

namespace NOTTKernel.R07646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07646

namespace NOTTKernel.R07646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R07646

namespace NOTTKernel.R07646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,3,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07646
