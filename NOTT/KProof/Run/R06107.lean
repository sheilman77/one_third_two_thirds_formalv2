import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,13,223],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070590485169,[],[[50000000000000000,7,6,7],[2500000000000000000000,5,7,8],[2500000000000000000,27,9418],[78433872410000000,1,0],[78433872410000000,1,1],[78433872410000000,1,2],[78433872410000000,1,3],[78433872410000000,1,4],[78433872410000000,1,5],[78433872410000000,1,6],[78433872410000000,1,7],[78433872410000000,1,8]]⟩
def wire : List Int := (([9,6,-22328205495746,27,0,0,0,2570590485169,-15000000000000,0,1,1,0,2562747097928,-15000000000000,1,0,7843387241,2,1,1,2562747097928,0,1,0,7843387241,3,2,1,2554903710687,0,2,2,15686774482,1,15686774482,5,2,1,2554903710687,-15000000000000,1,1,15686774482,7,3,1,2547060323446] ++ ([0,2,5,23530161723,3,23530161723,9,2,1,2554903710687,-15000000000000,1,1,15686774482,11,3,1,2547060323446,0,2,9,23530161723,3,23530161723,13,3,1,6289810323446,-15000000000000,2,9,-11204719838277,5,-11204719838277,15,4,1,6281966936205,0,3,13,31373548964,11,-14939626451036,7,-14939626451036,23,4] ++ [1,2539216936205,0,1,7,31373548964,31,5,1,6274123548964,0,2,23,-18674533063795,15,39216936205,39,4,1,2539216936205,0,1,7,31373548964,47,5,1,6274123548964,0,2,39,-18674533063795,15,39216936205,55,5,1,2531373548964,0,2,39,39216936205,23,39216936205,63,6,1,6266280161723])) ++ ([0,3,55,-22409439676554,47,47060323446,31,47060323446,95,6,1,23530161723,0,1,31,37503560323446,127,7,1,15686774482,0,2,95,54903710687,63,43754153710687,141,4,1,6281966936205,-15000000000000,1,13,31373548964,143,5,1,6274123548964,0,2,141,39216936205,15,39216936205,159,6,1,6266280161723] ++ ([0,2,143,47060323446,31,47060323446,175,6,1,6266280161723,0,2,143,47060323446,47,47060323446,191,7,1,6258436774482,0,3,175,54903710687,159,54903710687,63,54903710687,223,7,1,15686774482,0,2,159,43754153710687,95,54903710687,255,8,1,7843387241,0,3,223,62747097928,191,50004747097928] ++ [127,62747097928,479,8,1,7843387241,0,1,223,62747097928,511,9,1,0,0,2,479,70590485169,255,70590485169])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,479,511],27,511,-22328205495746,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2570590485169,-15000000000000,19095702425845,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2562747097928,-15000000000000,19087859038604,[(0, 7843387241)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,479,511]⟩] [⟨2,2562747097928,0,19087859038604,[(0, 7843387241)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2554903710687,0,19072172264122,[(2, 15686774482),(1, 15686774482)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2554903710687,-15000000000000,19072172264122,[(1, 15686774482)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2547060323446,0,19048642102399,[(5, 23530161723),(3, 23530161723)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2554903710687,-15000000000000,22814922264122,[(1, 15686774482)],[9,11,13,15,31,47,63,95,127,141,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2547060323446,0,22791392102399,[(9, 23530161723),(3, 23530161723)],[11,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6289810323446,-15000000000000,37762392102399,[(9, -11204719838277),(5, -11204719838277)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6281966936205,0,37731018553435,[(13, 31373548964),(11, -14939626451036),(7, -14939626451036)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2539216936205,0,19017268553435,[(7, 31373548964)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6274123548964,0,37691801617230,[(23, -18674533063795),(15, 39216936205)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2539216936205,0,21517268553435,[(7, 31373548964)],[39,47,55,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,6274123548964,0,43934551617230,[(39, -18674533063795),(15, 39216936205)],[47,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2531373548964,0,21478051617230,[(39, 39216936205),(23, 39216936205)],[55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6266280161723,0,43887491293784,[(55, -22409439676554),(47, 47060323446),(31, 47060323446)],[63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,23530161723,0,188241293784,[(31, 37503560323446)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,15686774482,0,133337583097,[(95, 54903710687),(63, 43754153710687)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,6281966936205,-15000000000000,43973768553435,[(13, 31373548964)],[141,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,6274123548964,0,43934551617230,[(141, 39216936205),(15, 39216936205)],[143,159,175,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6266280161723,0,43887491293784,[(143, 47060323446),(31, 47060323446)],[159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6266280161723,0,50130241293784,[(143, 47060323446),(47, 47060323446)],[175,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6258436774482,0,50075337583097,[(175, 54903710687),(159, 54903710687),(63, 54903710687)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,15686774482,0,133337583097,[(159, 43754153710687),(95, 54903710687)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,7843387241,0,70590485169,[(223, 62747097928),(191, 50004747097928),(127, 62747097928)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨25,7843387241,0,70590485169,[(223, 62747097928)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 70590485169),(255, 70590485169)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(26, 173, 1328137968907127),(25, 32, 152652256237760),(24, 141, 1163273558735130),(23, 32, 150644349104064),(22, 70, -2625513345709860),(21, 21, -768596131637385),(20, 21, -768596131637385),(19, 10, -356844546871310),(18, 2, -96956043246672),(17, 39, 133355214533078),(16, 11, -200688000535),(15, 28, -1092164342183180),(14, 6, -133263328122786),(13, 11, -412739851558441),(12, 3, -66749314870008),(11, 11, -412739851558441),(10, 3, -66749314870008),(9, 8, -290280672986688),(8, 2, -97018790344600),(7, 3, -66843435516900),(6, 1, -37304675334023),(5, 3, -66843435516900),(4, 1, -37304675334023),(3, 2, -44609350668046),(2, 1, -22320362108505),(1, 1, -37320362108505),(0, 1, -37328205495746)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06107

namespace NOTTKernel.R06107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06107

namespace NOTTKernel.R06107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06107

namespace NOTTKernel.R06107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06107

namespace NOTTKernel.R06107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06107

namespace NOTTKernel.R06107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06107

namespace NOTTKernel.R06107
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,13,223],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06107
