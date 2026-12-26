import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,223],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078377621472,[],[[5000000000000000,12,5,7],[250000000000000000000,26,8,20,177],[87086246080000000,1,0],[87086246080000000,1,1],[87086246080000000,1,2],[87086246080000000,1,3],[87086246080000000,1,4],[87086246080000000,1,5],[87086246080000000,1,6],[87086246080000000,1,7],[87086246080000000,1,8]]⟩
def wire : List Int := (([9,1,-37925481682641,22,0,0,0,5078377621472,0,0,1,1,1,5069668996864,0,1,0,8708624608,2,1,1,5069668996864,0,1,0,8708624608,3,2,1,5060960372256,0,2,2,17417249216,1,17417249216,5,2,1,5060960372256,0,1,1,17417249216,7,3,1,5052251747648] ++ [0,2,5,26125873824,3,26125873824,15,4,1,5043543123040,0,1,7,34834498432,23,4,1,5043543123040,0,1,7,34834498432,31,5,1,5034834498432,0,2,23,43543123040,15,43543123040,47,5,1,34834498432,0,1,15,25043543123040,63,6,1,26125873824,0,2,47,52251747648]) ++ ([31,30052251747648,79,5,1,5034834498432,0,1,15,43543123040,95,6,1,5026125873824,0,2,79,52251747648,31,52251747648,111,6,1,26125873824,0,2,79,30052251747648,47,52251747648,127,7,1,17417249216,0,3,111,60960372256,95,35060960372256,63,60960372256,151,5,1,10034834498432,0,1] ++ ([23,-24956456876960,159,6,1,10026125873824,0,2,151,52251747648,31,-29947748252352,191,7,1,5017417249216,0,2,159,35060960372256,63,-34939039627744,223,7,1,10017417249216,0,2,159,60960372256,95,-34939039627744,255,8,1,5008708624608,0,3,223,40069668996864,191,69668996864,127,-39930331003136,479,8,1,5008708624608] ++ [0,1,223,40069668996864,511,9,1,0,0,2,479,45078377621472,255,45078377621472])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511],22,511,-37925481682641,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5078377621472,0,30391888107360,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] [⟨1,5069668996864,0,30383179482752,[(0, 8708624608)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,5069668996864,0,30383179482752,[(0, 8708624608)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,5060960372256,0,30365762233536,[(2, 17417249216),(1, 17417249216)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5060960372256,0,30365762233536,[(1, 17417249216)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5052251747648,0,30339636359712,[(5, 26125873824),(3, 26125873824)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5043543123040,0,30304801861280,[(7, 34834498432)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5043543123040,0,35304801861280,[(7, 34834498432)],[23,31,63,95,127,151,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5034834498432,0,35261258738240,[(23, 43543123040),(15, 43543123040)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,34834498432,0,5261258738240,[(15, 25043543123040)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,26125873824,0,5209006990592,[(47, 52251747648),(31, 30052251747648)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5034834498432,0,35261258738240,[(15, 43543123040)],[79,95,111,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5026125873824,0,40209006990592,[(79, 52251747648),(31, 52251747648)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,26125873824,0,5209006990592,[(79, 30052251747648),(47, 52251747648)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,17417249216,0,5148046618336,[(111, 60960372256),(95, 35060960372256),(63, 60960372256)],[127,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,10034834498432,0,80261258738240,[(23, -24956456876960)],[151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,10026125873824,0,80209006990592,[(151, 52251747648),(31, -29947748252352)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,5017417249216,0,45148046618336,[(159, 35060960372256),(63, -34939039627744)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,10017417249216,0,85148046618336,[(159, 60960372256),(95, -34939039627744)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5008708624608,0,45078377621472,[(223, 40069668996864),(191, 69668996864),(127, -39930331003136)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨20,5008708624608,0,45078377621472,[(223, 40069668996864)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(479, 45078377621472),(255, 45078377621472)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(21, 78, 657379701128082),(20, 18, -527015481541554),(19, 60, -2331718271805180),(18, 18, -1248269523485106),(17, 18, -678269523485106),(16, 9, -594683405092857),(15, 3, -188384556940563),(14, 24, -169359364646808),(13, 6, -61455603395238),(12, 9, -339683405092857),(11, 3, -113384556940563),(10, 9, -84683405092857),(9, 3, -38384556940563),(8, 6, -226769113881126),(7, 3, -113515186309683),(6, 3, -113515186309683),(5, 3, -113619689804979),(4, 1, -37899355808817),(3, 2, -75798711617634),(2, 1, -37916773058033),(1, 1, -37916773058033),(0, 1, -37925481682641)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,26,[]⟩,⟨3,25,[]⟩]
def batchB003 : List Choice := [⟨5,25,[]⟩,⟨7,24,[]⟩,⟨15,22,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,4,[]⟩,⟨95,0,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R07720

namespace NOTTKernel.R07720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07720

namespace NOTTKernel.R07720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07720

namespace NOTTKernel.R07720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07720

namespace NOTTKernel.R07720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07720

namespace NOTTKernel.R07720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07720

namespace NOTTKernel.R07720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07720

namespace NOTTKernel.R07720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R07720

namespace NOTTKernel.R07720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,223],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07720
