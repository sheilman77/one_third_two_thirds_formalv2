import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,151],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075318180912,[],[[5000000000000000,12,5,7],[250000000000000000000,26,8,20,177],[83686867680000000,1,0],[83686867680000000,1,1],[83686867680000000,1,2],[83686867680000000,1,3],[83686867680000000,1,4],[83686867680000000,1,5],[83686867680000000,1,6],[83686867680000000,1,7],[83686867680000000,1,8]]⟩
def wire : List Int := (([9,1,-37906023640676,25,0,0,0,5075318180912,0,0,1,1,1,5066949494144,0,1,0,8368686768,2,1,1,5066949494144,0,1,0,8368686768,3,2,1,5058580807376,0,2,2,16737373536,1,16737373536,5,2,1,5058580807376,0,1,1,16737373536,7,3,1,5050212120608] ++ [0,2,5,25106060304,3,25106060304,15,4,1,5041843433840,0,1,7,33474747072,23,4,1,5041843433840,0,1,7,33474747072,31,5,1,5033474747072,0,2,23,41843433840,15,41843433840,47,5,1,33474747072,0,1,15,25041843433840,63,6,1,25106060304,0,2,47,50212120608]) ++ ([31,30050212120608,79,5,1,5033474747072,0,1,15,41843433840,95,6,1,5025106060304,0,2,79,50212120608,31,50212120608,111,6,1,25106060304,0,2,79,30050212120608,47,50212120608,127,7,1,16737373536,0,3,111,58580807376,95,35058580807376,63,58580807376,151,5,1,10033474747072,0,1] ++ ([23,-24958156566160,159,6,1,10025106060304,0,2,151,50212120608,31,-29949787879392,191,7,1,5016737373536,0,2,159,35058580807376,63,-34941419192624,223,7,1,10016737373536,0,2,159,58580807376,95,-34941419192624,255,8,1,5008368686768,0,3,223,40066949494144,191,66949494144,127,-39933050505856,407,6,1,5025106060304] ++ [0,1,151,30050212120608,415,7,1,5016737373536,0,2,407,58580807376,159,35058580807376,447,8,1,8368686768,0,2,415,40066949494144,191,40066949494144,479,8,1,5008368686768,0,2,415,66949494144,223,40066949494144,511,9,1,0,0,3,479,45075318180912,447,75318180912,255,45075318180912])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511],25,511,-37906023640676,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5075318180912,0,30376590904560,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] [⟨1,5066949494144,0,30368222217792,[(0, 8368686768)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,5066949494144,0,30368222217792,[(0, 8368686768)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend [⟨3,5058580807376,0,30351484844256,[(2, 16737373536),(1, 16737373536)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5058580807376,0,30351484844256,[(1, 16737373536)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5050212120608,0,30326378783952,[(5, 25106060304),(3, 25106060304)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5041843433840,0,30292904036880,[(7, 33474747072)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5041843433840,0,35292904036880,[(7, 33474747072)],[23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5033474747072,0,35251060603040,[(23, 41843433840),(15, 41843433840)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,33474747072,0,5251060603040,[(15, 25041843433840)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,25106060304,0,5200848482432,[(47, 50212120608),(31, 30050212120608)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5033474747072,0,35251060603040,[(15, 41843433840)],[79,95,111,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5025106060304,0,40200848482432,[(79, 50212120608),(31, 50212120608)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,25106060304,0,5200848482432,[(79, 30050212120608),(47, 50212120608)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,16737373536,0,5142267675056,[(111, 58580807376),(95, 35058580807376),(63, 58580807376)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,10033474747072,0,70251060603040,[(23, -24958156566160)],[151,159,191,223,255,407,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,10025106060304,0,75200848482432,[(151, 50212120608),(31, -29949787879392)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,5016737373536,0,40142267675056,[(159, 35058580807376),(63, -34941419192624)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,10016737373536,0,85142267675056,[(159, 58580807376),(95, -34941419192624)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,5008368686768,0,45075318180912,[(223, 40066949494144),(191, 66949494144),(127, -39933050505856)],[255,511]⟩] (List.replicate 151 (default : Site)))) (HAppend.hAppend [⟨20,5025106060304,0,40200848482432,[(151, 30050212120608)],[407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5016737373536,0,40142267675056,[(407, 58580807376),(159, 35058580807376)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,8368686768,0,75318180912,[(415, 40066949494144),(191, 40066949494144)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,5008368686768,0,45075318180912,[(415, 66949494144),(223, 40066949494144)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 45075318180912),(447, 75318180912),(255, 45075318180912)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479]⟩
def initial : Sparse.Cells := [(24, 120, 971468071666080),(23, 30, -903142527510840),(22, 30, 146857472489160),(21, 12, -377060404934064),(20, 3, -98190843655644),(19, 60, -2331285055021680),(18, 18, -1248090607401096),(17, 18, -678090607401096),(16, 9, -594572530966932),(15, 3, -188341480017468),(14, 24, -169120809868128),(13, 6, -61381687311288),(12, 9, -339572530966932),(11, 3, -113341480017468),(10, 9, -84572530966932),(9, 3, -38341480017468),(8, 6, -226682960034936),(7, 3, -113467010318988),(6, 3, -113467010318988),(5, 3, -113567434560204),(4, 1, -37880917580372),(3, 2, -75761835160744),(2, 1, -37897654953908),(1, 1, -37897654953908),(0, 1, -37906023640676)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,26,[]⟩,⟨3,25,[]⟩]
def batchB003 : List Choice := [⟨5,25,[]⟩,⟨7,24,[]⟩,⟨15,22,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,20,[]⟩,⟨63,4,[]⟩,⟨79,4,[]⟩,⟨95,0,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R07717

namespace NOTTKernel.R07717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07717

namespace NOTTKernel.R07717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07717

namespace NOTTKernel.R07717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07717

namespace NOTTKernel.R07717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07717

namespace NOTTKernel.R07717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07717

namespace NOTTKernel.R07717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07717

namespace NOTTKernel.R07717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R07717

namespace NOTTKernel.R07717
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,151],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07717
