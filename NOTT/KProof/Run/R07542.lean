import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,1,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000619995840,[],[[251802194774800000,0,1,2],[413976766610000000,0,3,4],[308049038064200000,0,4,5],[2618233381500000000,1,5],[1033326400000000,1,0],[1033326400000000,1,1],[1033326400000000,1,2],[1033326400000000,1,3],[1033326400000000,1,4]]⟩
def wire : List Int := ([6,3,-5178936464498,14,0,0,0,262340001350,0,0,1,1,1,262236668710,0,1,0,103332640,2,1,1,262236668710,0,1,0,103332640,3,2,1,262133336070,0,2,2,206665280,1,206665280,5,2,1,262133336070,0,1,1,2518228613028,7,3,1,262030003430] ++ ([0,2,5,309997920,3,309997920,15,4,1,261926670790,0,1,7,413330560,17,2,1,262133336070,0,1,1,4139974331380,19,3,1,262030003430,0,2,17,309997920,3,4140077664020,21,3,1,262030003430,0,2,17,2518331945668,5,4140077664020,23,4,1,261926670790,0,3] ++ [21,413330560,19,413330560,7,4140180996660,31,5,1,261823338150,0,2,23,516663200,15,516663200,47,5,1,103332640,0,1,15,4389607071392,63,6,1,0,0,2,47,619995840,31,1570940028900]))
def view : Image := ⟨[0,1,2,3,5,7,15,17,19,21,23,31,47,63],14,63,-5178936464498,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,262340001350,0,1572490018500,[],[0,1,2,3,5,7,15,17,19,21,23,31,47,63]⟩] (HAppend.hAppend [⟨1,262236668710,0,1572386685860,[(0, 103332640)],[1,3,5,7,15,17,19,21,23,31,47,63]⟩] [⟨2,262236668710,0,1572386685860,[(0, 103332640)],[2,3,7,15,19,23,31,47,63]⟩])) (HAppend.hAppend [⟨3,262133336070,0,1572180020580,[(2, 206665280),(1, 206665280)],[3,7,15,19,23,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,262133336070,0,1572180020580,[(1, 2518228613028)],[5,7,15,21,23,31,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,262030003430,0,1571870022660,[(5, 309997920),(3, 309997920)],[7,15,23,31,47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,261926670790,0,1571456692100,[(7, 413330560)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,262133336070,0,1572180020580,[(1, 4139974331380)],[17,19,21,23,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,262030003430,0,1571870022660,[(17, 309997920),(3, 4140077664020)],[19,23,31,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,262030003430,0,1571870022660,[(17, 2518331945668),(5, 4140077664020)],[21,23,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,261926670790,0,1571456692100,[(21, 413330560),(19, 413330560),(7, 4140180996660)],[23,31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,261823338150,0,1570940028900,[(23, 516663200),(15, 516663200)],[31,63]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,103332640,0,619995840,[(15, 4389607071392)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,0,0,0,[(47, 619995840),(31, 1570940028900)],[63]⟩])))))).toArray,[1,2,3,5,7,15,17,19,21,23,31,47]⟩
def initial : Sparse.Cells := [(13, 14, 3674311948964),(12, 3, 153133747630),(11, 11, -13761022104086),(10, 8, -751017932740),(9, 2, 2958946290380),(8, 3, -3115646407674),(7, 1, -1038858800478),(6, 3, -13015687466546),(5, 3, -13016927458226),(4, 1, -2660604518830),(3, 2, -10357252933156),(2, 1, -5178833131858),(1, 1, -5178833131858),(0, 1, -5178936464498)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,40,[38,39]⟩]
def batchB001 : List Choice := [⟨2,66,[1,32,33,38,51,52,60,61,62]⟩,⟨3,28,[1,14,15,22,23]⟩]
def batchB003 : List Choice := [⟨5,11,[8]⟩,⟨7,6,[4,5]⟩,⟨15,7,[1,2,4]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R07542

namespace NOTTKernel.R07542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07542

namespace NOTTKernel.R07542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07542

namespace NOTTKernel.R07542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07542

namespace NOTTKernel.R07542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07542

namespace NOTTKernel.R07542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07542

namespace NOTTKernel.R07542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07542

namespace NOTTKernel.R07542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R07542

namespace NOTTKernel.R07542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,1,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07542
