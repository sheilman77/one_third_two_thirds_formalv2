import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040273726440,[],[[50000000000000000,7,5,6],[2314994697650000000000,5,6,7],[134250265117500000000,25,7,20,173],[50342158050000000,1,0],[50342158050000000,1,1],[50342158050000000,1,2],[50342158050000000,1,3],[50342158050000000,1,4],[50342158050000000,1,5],[50342158050000000,1,6],[50342158050000000,1,7]]⟩
def wire : List Int := (([8,1,-21795549912307,19,0,0,0,2725279028790,0,0,1,1,1,2720244812985,0,1,0,5034215805,2,1,1,2720244812985,0,1,0,5034215805,3,2,1,2715210597180,0,2,2,10068431610,1,10068431610,5,2,1,2715210597180,0,1,1,10068431610,7,3,1,2710176381375] ++ [0,2,5,15102647415,3,15102647415,11,3,1,6267921079025,0,1,3,-10658131445535,15,4,1,6262886863220,0,2,11,20136863220,7,-14210841927380,21,3,1,2710176381375,0,1,5,15102647415,23,4,1,2705142165570,0,2,21,20136863220,7,20136863220,31,5,1,6257852647415,0,2]) ++ ([23,-17763552409225,15,25171079025,47,5,1,15102647415,0,1,15,31238921079025,63,6,1,10068431610,0,2,47,30205294830,31,37486705294830,75,4,1,6632897467920,0,1,11,-1459905555580,79,5,1,6627863252115,0,2,75,25171079025,15,-1824881944475,95,6,1,6622829036310,0,2,79,30205294830] ++ [31,-2189858333370,111,6,1,380079036310,0,2,79,37486705294830,47,-2189858333370,127,7,1,375044820505,0,3,111,35239510635,95,43734489510635,63,-2554834722265,255,8,1,0,0,1,127,3000358564040]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,255],19,255,-21795549912307,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2725279028790,0,17534013583080,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,255]⟩] [⟨1,2720244812985,0,17528979367275,[(0, 5034215805)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2720244812985,0,17528979367275,[(0, 5034215805)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,255]⟩] [⟨3,2715210597180,0,17518910935665,[(2, 10068431610),(1, 10068431610)],[3,7,11,15,23,31,47,63,75,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2715210597180,0,17518910935665,[(1, 10068431610)],[5,7,15,21,23,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2710176381375,0,17503808288250,[(5, 15102647415),(3, 15102647415)],[7,15,23,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6267921079025,0,31734787078850,[(3, -10658131445535)],[11,15,31,47,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6262886863220,0,31714650215630,[(11, 20136863220),(7, -14210841927380)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2710176381375,0,20188813590600,[(5, 15102647415)],[21,23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2705142165570,0,20168676727380,[(21, 20136863220),(7, 20136863220)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6257852647415,0,37932229136605,[(23, -17763552409225),(15, 25171079025)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,15102647415,0,475729136605,[(15, 31238921079025)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,10068431610,0,445523841775,[(47, 30205294830),(31, 37486705294830)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨13,6632897467920,0,40547474448530,[(11, -1459905555580)],[75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6627863252115,0,40522303369505,[(75, 25171079025),(15, -1824881944475)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6622829036310,0,46734848074675,[(79, 30205294830),(31, -2189858333370)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,380079036310,0,3035598074675,[(79, 37486705294830),(47, -2189858333370)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,375044820505,0,3000358564040,[(111, 35239510635),(95, 43734489510635),(63, -2554834722265)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 3000358564040)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127]⟩
def initial : Sparse.Cells := [(18, 42, 166149919569866),(17, 42, 40134859880186),(16, 12, -14749671962224),(15, 16, -599808395949632),(14, 7, -249636479425324),(13, 2, -67796968532014),(12, 14, -9714092394028),(11, 5, -16570837933860),(10, 9, -330674628587788),(9, 4, -86980831017028),(8, 1, -21765344617477),(7, 5, -172765443328985),(6, 2, -64877157420854),(5, 3, -65296033852431),(4, 1, -21780447264892),(3, 2, -43560894529784),(2, 1, -21790515696502),(1, 1, -21790515696502),(0, 1, -21795549912307)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,9,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07137

namespace NOTTKernel.R07137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07137

namespace NOTTKernel.R07137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07137

namespace NOTTKernel.R07137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07137

namespace NOTTKernel.R07137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07137

namespace NOTTKernel.R07137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07137

namespace NOTTKernel.R07137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07137
