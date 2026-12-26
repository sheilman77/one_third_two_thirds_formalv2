import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,95,511],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003746959040,[],[[828334008917700000,0,5,6],[1716659910823000000,27,10450],[3746959040000000,1,0],[3746959040000000,1,1],[3746959040000000,1,2],[3746959040000000,1,3],[3746959040000000,1,4],[3746959040000000,1,5],[3746959040000000,1,6],[3746959040000000,1,7],[3746959040000000,1,8],[3746959040000000,1,9]]⟩
def wire : List Int := (([10,6,-20728950804877,27,0,0,0,1720406869863,-10299959464938,0,1,1,0,1720032173959,-10299959464938,1,0,374695904,2,1,1,1720032173959,0,1,0,374695904,3,2,1,1719657478055,0,2,2,749391808,1,749391808,5,2,1,1719657478055,-10299959464938,1,1,749391808,7,3,1,1719282782151] ++ ([0,2,5,1124087712,3,1124087712,9,2,1,1719657478055,-10299959464938,1,1,749391808,11,3,1,1719282782151,0,2,9,1124087712,3,1124087712,13,3,1,1719282782151,-10299959464938,2,9,1124087712,5,1124087712,15,4,1,1718908086247,0,3,13,1498783616,11,1498783616,7,1498783616,23,4] ++ [1,1718908086247,0,1,7,1498783616,31,5,1,1718533390343,0,2,23,1873479520,15,1873479520,39,4,1,1718908086247,0,1,7,1498783616,47,5,1,1718533390343,0,2,39,1873479520,15,1873479520,55,5,1,1718533390343,0,2,39,1873479520,23,1873479520,63,6,1,1718158694439])) ++ ([0,3,55,2248175424,47,2248175424,31,2248175424,95,6,1,1718158694439,0,1,31,8285588264601,127,7,1,1717783998535,0,2,95,2622871328,63,2622871328,159,6,1,1718158694439,0,1,31,2248175424,191,7,1,1717783998535,0,2,159,2622871328,63,2622871328,223,7,1,1717783998535] ++ ([0,2,159,8285962960505,95,2622871328,255,8,1,1717409302631,0,3,223,2997567232,191,2997567232,127,2997567232,351,7,1,1717783998535,0,1,95,2622871328,383,8,1,1717409302631,0,2,351,2997567232,127,2997567232,479,8,1,1717409302631,0,2,351,2997567232,223,2997567232,511,9] ++ [1,1717034606727,0,3,479,3372263136,383,3372263136,255,3372263136,1023,10,1,0,0,1,511,17170346067270])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,1023],27,1023,-20728950804877,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1720406869863,-10299959464938,17187207382950,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,1023]⟩] (HAppend.hAppend [⟨1,1720032173959,-10299959464938,17186832687046,[(0, 374695904)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,1023]⟩] [⟨2,1720032173959,0,17186832687046,[(0, 374695904)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,1023]⟩])) (HAppend.hAppend [⟨3,1719657478055,0,17186083295238,[(2, 749391808),(1, 749391808)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1719657478055,-10299959464938,17186083295238,[(1, 749391808)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1719282782151,0,17184959207526,[(5, 1124087712),(3, 1124087712)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1719657478055,-10299959464938,17186083295238,[(1, 749391808)],[9,11,13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1719282782151,0,17184959207526,[(9, 1124087712),(3, 1124087712)],[11,15,31,47,63,95,127,159,191,223,255,351,383,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1719282782151,-10299959464938,17184959207526,[(9, 1124087712),(5, 1124087712)],[13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1718908086247,0,17183460423910,[(13, 1498783616),(11, 1498783616),(7, 1498783616)],[15,31,47,63,95,127,159,191,223,255,351,383,479,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1718908086247,0,17183460423910,[(7, 1498783616)],[23,31,55,63,95,127,159,191,223,255,351,383,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1718533390343,0,17181586944390,[(23, 1873479520),(15, 1873479520)],[31,63,95,127,159,191,223,255,351,383,479,511,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1718908086247,0,17183460423910,[(7, 1498783616)],[39,47,55,63,127,191,255,383,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1718533390343,0,17181586944390,[(39, 1873479520),(15, 1873479520)],[47,63,127,191,255,383,511,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1718533390343,0,17181586944390,[(39, 1873479520),(23, 1873479520)],[55,63,127,191,255,383,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1718158694439,0,17179338768966,[(55, 2248175424),(47, 2248175424),(31, 2248175424)],[63,127,191,255,383,511,1023]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,1718158694439,0,17179338768966,[(31, 8285588264601)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1717783998535,0,17176715897638,[(95, 2622871328),(63, 2622871328)],[127,255,383,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,1718158694439,0,17179338768966,[(31, 2248175424)],[159,191,223,255,479,511,1023]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,1717783998535,0,17176715897638,[(159, 2622871328),(63, 2622871328)],[191,255,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1717783998535,0,17176715897638,[(159, 8285962960505),(95, 2622871328)],[223,255,479,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1717409302631,0,17173718330406,[(223, 2997567232),(191, 2997567232),(127, 2997567232)],[255,511,1023]⟩])) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨22,1717783998535,0,17176715897638,[(95, 2622871328)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1717409302631,0,17173718330406,[(351, 2997567232),(127, 2997567232)],[383,511,1023]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨24,1717409302631,0,17173718330406,[(351, 2997567232),(223, 2997567232)],[479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1717034606727,0,17170346067270,[(479, 3372263136),(383, 3372263136),(255, 3372263136)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨26,0,0,0,[(511, 17170346067270)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511]⟩
def initial : Sparse.Cells := [(26, 183, 80794881634935),(25, 183, -3061378448675475),(24, 33, -410260014884148),(23, 50, -853539605654756),(22, 11, -136786311534268),(21, 100, -1798195952290459),(20, 22, -273572623068536),(19, 39, -808019913463035),(18, 11, -227931904099823),(17, 39, -716903172482088),(16, 11, -136815163118876),(15, 28, -580190301345004),(14, 6, -124339982197902),(13, 11, -227956634029487),(12, 3, -62175611537511),(11, 11, -227956634029487),(10, 3, -62175611537511),(9, 8, -165801630766696),(8, 2, -62053324188782),(7, 3, -62180107888359),(6, 1, -31027786182103),(5, 3, -62180107888359),(4, 1, -31027786182103),(3, 2, -41455653434330),(2, 1, -20728576108973),(1, 1, -31028535573911),(0, 1, -31028910269815)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,12,[]⟩,⟨5,55,[]⟩,⟨7,10,[]⟩]
def batchB004 : List Choice := [⟨9,40,[]⟩,⟨11,7,[]⟩,⟨13,14,[]⟩,⟨15,6,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨39,7,[]⟩]
def batchB011 : List Choice := [⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB011))⟩
end NOTTKernel.R06190

namespace NOTTKernel.R06190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06190

namespace NOTTKernel.R06190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06190

namespace NOTTKernel.R06190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06190

namespace NOTTKernel.R06190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06190

namespace NOTTKernel.R06190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06190

namespace NOTTKernel.R06190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06190

namespace NOTTKernel.R06190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB011))
end NOTTKernel.R06190

namespace NOTTKernel.R06190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,95,511],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06190
