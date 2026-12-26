import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,13,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076447300833,[],[[50000000000000000,7,6,7],[2500000000000000000000,5,7,8],[2500000000000000000,27,9418],[84941445370000000,1,0],[84941445370000000,1,1],[84941445370000000,1,2],[84941445370000000,1,3],[84941445370000000,1,4],[84941445370000000,1,5],[84941445370000000,1,6],[84941445370000000,1,7],[84941445370000000,1,8]]⟩
def wire : List Int := (([9,6,-22365454843375,26,0,0,0,2576447300833,-15000000000000,0,1,1,0,2567953156296,-15000000000000,1,0,8494144537,2,1,1,2567953156296,0,1,0,8494144537,3,2,1,2559459011759,0,2,2,16988289074,1,16988289074,5,2,1,2559459011759,-15000000000000,1,1,16988289074,7,3,1,2550964867222] ++ ([0,2,5,25482433611,3,25482433611,9,2,1,2559459011759,-15000000000000,1,1,16988289074,11,3,1,2550964867222,0,2,9,25482433611,3,25482433611,13,3,1,6293714867222,-15000000000000,2,9,-11202767566389,5,-11202767566389,15,4,1,6285220722685,0,3,13,33976578148,11,-14937023421852,7,-14937023421852,23,4] ++ [1,2542470722685,0,1,7,33976578148,31,5,1,6276726578148,0,2,23,-18671279277315,15,42470722685,39,4,1,2542470722685,0,1,7,33976578148,47,5,1,6276726578148,0,2,39,-18671279277315,15,42470722685,55,5,1,2533976578148,0,2,39,42470722685,23,42470722685,63,6,1,6268232433611])) ++ ([0,3,55,-22405535132778,47,50964867222,31,50964867222,95,6,1,25482433611,0,1,31,37507464867222,127,7,1,16988289074,0,2,95,59459011759,63,43758709011759,141,4,1,6285220722685,-15000000000000,1,13,33976578148,143,5,1,6276726578148,0,2,141,42470722685,15,42470722685,159,6,1,6268232433611] ++ ([0,2,143,50964867222,31,50964867222,175,6,1,6268232433611,0,2,143,50964867222,47,50964867222,191,7,1,6259738289074,0,3,175,59459011759,159,59459011759,63,59459011759,223,7,1,16988289074,0,2,159,43758709011759,95,59459011759,255,8,1,8494144537,0,3,223,67953156296,191,50009953156296] ++ [127,67953156296,511,9,1,0,0,1,255,76447300833])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,511],26,511,-22365454843375,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2576447300833,-15000000000000,19124986504165,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨1,2567953156296,-15000000000000,19116492359628,[(0, 8494144537)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,511]⟩] [⟨2,2567953156296,0,19116492359628,[(0, 8494144537)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,2559459011759,0,19099504070554,[(2, 16988289074),(1, 16988289074)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2559459011759,-15000000000000,19099504070554,[(1, 16988289074)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2550964867222,0,19074021636943,[(5, 25482433611),(3, 25482433611)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2559459011759,-15000000000000,22842254070554,[(1, 16988289074)],[9,11,13,15,31,47,63,95,127,141,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2550964867222,0,22816771636943,[(9, 25482433611),(3, 25482433611)],[11,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6293714867222,-15000000000000,37787771636943,[(9, -11202767566389),(5, -11202767566389)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6285220722685,0,37753795058795,[(13, 33976578148),(11, -14937023421852),(7, -14937023421852)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2542470722685,0,19040045058795,[(7, 33976578148)],[23,31,55,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6276726578148,0,37711324336110,[(23, -18671279277315),(15, 42470722685)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,2542470722685,0,21540045058795,[(7, 33976578148)],[39,47,55,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6276726578148,0,43954074336110,[(39, -18671279277315),(15, 42470722685)],[47,63,127,175,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2533976578148,0,21497574336110,[(39, 42470722685),(23, 42470722685)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,6268232433611,0,43903109468888,[(55, -22405535132778),(47, 50964867222),(31, 50964867222)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,25482433611,0,203859468888,[(31, 37507464867222)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,16988289074,0,144400457129,[(95, 59459011759),(63, 43758709011759)],[127,255,511]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨18,6285220722685,-15000000000000,43996545058795,[(13, 33976578148)],[141,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,6276726578148,0,43954074336110,[(141, 42470722685),(15, 42470722685)],[143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6268232433611,0,43903109468888,[(143, 50964867222),(31, 50964867222)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6268232433611,0,50145859468888,[(143, 50964867222),(47, 50964867222)],[175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6259738289074,0,50086400457129,[(175, 59459011759),(159, 59459011759),(63, 59459011759)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,16988289074,0,144400457129,[(159, 43758709011759),(95, 59459011759)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,8494144537,0,76447300833,[(223, 67953156296),(191, 50009953156296),(127, 67953156296)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨25,0,0,0,[(255, 76447300833)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(25, 141, 1172103714171390),(24, 141, 1161324644753937),(23, 32, 150035448517152),(22, 70, -2626845315743730),(21, 21, -769091383970058),(20, 21, -769091383970058),(19, 10, -357119426753200),(18, 2, -97017526796010),(17, 39, 132613116942779),(16, 11, -460105889078),(15, 28, -1092824678626744),(14, 6, -133428256051920),(13, 11, -413042219428520),(12, 3, -66841540194015),(11, 11, -413042219428520),(10, 3, -66841540194015),(9, 8, -290526607184040),(8, 2, -97085479952306),(7, 3, -66943469928459),(6, 1, -37339972409764),(5, 3, -66943469928459),(4, 1, -37339972409764),(3, 2, -44679944819528),(2, 1, -22356960698838),(1, 1, -37356960698838),(0, 1, -37365454843375)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06108

namespace NOTTKernel.R06108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06108

namespace NOTTKernel.R06108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06108

namespace NOTTKernel.R06108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06108

namespace NOTTKernel.R06108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06108

namespace NOTTKernel.R06108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06108

namespace NOTTKernel.R06108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,13,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06108
