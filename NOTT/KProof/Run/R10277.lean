import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009890975124,[],[[150175021029300000,4,4,5],[42491248948530000,7,5,6],[1339462233649000000000,5,6,8],[14548313306025000000,32,8,200,1849,9245,3],[10989972360000000,1,0],[10989972360000000,1,1],[10989972360000000,1,2],[10989972360000000,1,3],[10989972360000000,1,4],[10989972360000000,1,5],[10989972360000000,1,6],[10989972360000000,1,7],[10989972360000000,1,8]]⟩
def wire : List Int := (([9,7,-24963111299136,23,0,0,0,2919553636327,0,0,1,1,0,2918454639091,0,1,0,1098997236,2,1,0,2918454639091,0,1,0,1098997236,3,2,1,2917355641855,0,2,2,2197994472,1,2197994472,5,2,1,2917355641855,0,1,1,2197994472,7,3,1,3025584059929] ++ [0,2,5,-324685254222,3,-324685254222,15,4,1,5529394704268,0,1,7,-10015242577356,23,4,1,1413407437091,0,1,7,6448706491352,31,5,1,3917218081430,0,2,23,-12519053221695,15,8060883114190,47,5,1,1615473614547,0,1,15,19569605448605,63,6,1,3296991709,0,2,47,9673059737028]) ++ ([31,23483526538326,79,5,1,7098496134587,0,1,15,-7845507151595,95,6,1,5486319511749,0,2,79,9673059737028,31,-9414608581914,111,6,1,3184575044866,0,2,79,23483526538326,47,-9414608581914,127,7,1,1572398422028,0,3,111,11285236359866,95,27397447628047,63,-10983710012233,151,5,1,1412308439855,0,1] ++ ([23,5494986180,159,6,1,3916119084194,0,2,151,-15022863866034,31,6593983416,191,7,1,2197994473,0,2,159,27397447628047,63,7692980652,223,7,1,5485220514513,0,2,159,-10983710012233,95,7692980652,255,8,1,1571299424792,0,3,223,31311368717768,191,-12552811442552,127,8791977888,367,7,1,1613275620074] ++ [0,1,111,10999095973544,383,8,1,1098997236,0,2,367,12897412982704,127,12570395398336,511,9,1,0,0,2,383,9890975124,255,14141694823128])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511],23,511,-24963111299136,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2919553636327,0,18688367906696,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩] [⟨1,2918454639091,0,18687268909460,[(0, 1098997236)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,2918454639091,0,18687268909460,[(0, 1098997236)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩] (HAppend.hAppend [⟨3,2917355641855,0,18685070914988,[(2, 2197994472),(1, 2197994472)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2917355641855,0,18685070914988,[(1, 2197994472)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3025584059929,0,19009756169210,[(5, -324685254222),(3, -324685254222)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5529394704268,0,30839241546860,[(7, -10015242577356)],[15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1413407437091,0,12561049677858,[(7, 6448706491352)],[23,31,63,95,127,151,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3917218081430,0,25080102899553,[(23, -12519053221695),(15, 8060883114190)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1615473614547,0,11269636098255,[(15, 19569605448605)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3296991709,0,1596576361227,[(47, 9673059737028),(31, 23483526538326)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,7098496134587,0,47349049271652,[(15, -7845507151595)],[79,95,111,127,223,255,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5486319511749,0,39977734001507,[(79, 9673059737028),(31, -9414608581914)],[95,127,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3184575044866,0,23865522733326,[(79, 23483526538326),(47, -9414608581914)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1572398422028,0,12580286373460,[(111, 11285236359866),(95, 27397447628047),(63, -10983710012233)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,1412308439855,0,13963467142589,[(23, 5494986180)],[151,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3916119084194,0,28986331008623,[(151, -15022863866034),(31, 6593983416)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2197994473,0,1588883380576,[(159, 27397447628047),(63, 7692980652)],[191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,5485220514513,0,45453063540896,[(159, -10983710012233),(95, 7692980652)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1571299424792,0,14141694823128,[(223, 31311368717768),(191, -12552811442552),(127, 8791977888)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) (HAppend.hAppend [⟨20,1613275620074,0,12907303957828,[(111, 10999095973544)],[367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1098997236,0,9890975124,[(367, 12897412982704),(127, 12570395398336)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 9890975124),(255, 14141694823128)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,367,383]⟩
def initial : Sparse.Cells := [(22, 90, 95394366887514),(21, 30, 5928268168314),(20, 6, -68424828232506),(19, 60, -759332319922200),(18, 18, -708770527287246),(17, 18, -83705960002686),(16, 9, -277301037900387),(15, 3, -56490894252354),(14, 24, -304720871055468),(13, 6, -134419404073770),(12, 9, -332685336102630),(11, 3, -129435747871803),(10, 9, -53051187580590),(9, 3, -47190410071203),(8, 6, -175781115950427),(7, 3, -56507379210894),(6, 3, -105899226417018),(5, 3, -75853498684950),(4, 1, -24959814307428),(3, 2, -49919628614856),(2, 1, -24962012301900),(1, 1, -24962012301900),(0, 1, -24963111299136)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,15,[]⟩,⟨5,15,[]⟩,⟨7,14,[]⟩,⟨15,11,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,10,[]⟩,⟨63,5,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def batchB012 : List Choice := [⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R10277

namespace NOTTKernel.R10277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10277

namespace NOTTKernel.R10277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10277

namespace NOTTKernel.R10277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10277

namespace NOTTKernel.R10277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10277

namespace NOTTKernel.R10277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10277

namespace NOTTKernel.R10277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R10277

namespace NOTTKernel.R10277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10277
