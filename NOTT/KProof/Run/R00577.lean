import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004339897905,[],[[459986404769100000,0,2,3],[255543147027900000,0,4,5],[230620126939200000,0,5,6],[1769703610800000,4,5,6],[26040308826500000000,25,6,20,157],[6199854150000000,1,0],[6199854150000000,1,1],[6199854150000000,1,2],[6199854150000000,1,3],[6199854150000000,1,4],[6199854150000000,1,5],[6199854150000000,1,6]]⟩
def wire : List Int := ((([7,4,-7262009449136,33,0,0,0,525146074433,0,0,1,1,1,524526089018,0,1,0,619985415,2,1,1,525814433247,0,1,0,-668358814,3,2,1,525194447832,0,2,2,1239970830,1,-1336717628,5,2,1,523906103603,0,1,1,1239970830,7,3,1,524574462417] ++ [0,2,5,-2005076442,3,1859956245,9,2,1,525194447832,0,1,1,4598527330063,11,3,1,525862806646,0,2,9,-2005076442,3,4597858971249,13,3,1,524574462417,0,2,9,1859956245,5,-2005076442,15,4,1,525242821231,0,3,13,-2673435256,11,2479941660,7,-2673435256,19,3]) ++ ([1,524574462417,0,1,3,1859956245,23,4,1,523954477002,0,2,19,2479941660,7,2479941660,27,4,1,525242821231,0,2,19,4597190612435,11,2479941660,31,5,1,524622835816,0,3,27,3099927075,23,-3341794070,15,3099927075,34,2,1,506209067496,0,1,2,2594642201781,35,3] ++ [1,505589082081,0,2,34,1859956245,3,2614247567532,39,4,1,504969096666,0,2,35,2479941660,7,2633852933283,43,4,1,506257440895,0,2,35,4597190612435,11,2633852933283,47,5,1,505637455480,0,3,43,3099927075,39,-3341794070,15,2653458299034,51,4,1,504969096666,0,2,35,2479941660])) ++ (([19,78421463004,55,5,1,504349111251,0,3,51,3099927075,39,3099927075,23,98026828755,59,5,1,505637455480,0,3,51,4596522253621,43,3099927075,27,98026828755,63,6,1,505017470065,0,4,59,3719912490,55,-4010152884,47,3719912490,31,117632194506,73,3,1,20176977767,0,1,9,3821253679587] ++ [75,4,1,20845336581,0,2,73,-2673435256,11,4326271149652,77,4,1,19556992352,0,2,73,2479941660,13,4326271149652,79,5,1,20225351166,0,3,77,-3341794070,75,3099927075,15,4831288619717,91,5,1,20225351166,0,2,75,3099927075,27,4831288619717,95,6,1,19605365751,0,3]) ++ ([91,3719912490,79,3719912490,31,5336306089782,107,5,1,1239970830,0,2,75,2653458299034,43,2525087350325,111,6,1,619985415,0,3,107,3719912490,79,2673063664785,47,3030104820390,123,6,1,619985415,0,3,107,3719912490,91,117632194506,59,3030104820390,127,7,1,0,0,4,123,4339897905] ++ [111,4339897905,95,137237560257,63,3535122290455])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,73,75,77,79,91,95,107,111,123,127],33,127,-7262009449136,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,525146074433,0,3613776751682,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,73,75,77,79,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨1,524526089018,0,3613156766267,[(0, 619985415)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,73,75,77,79,91,95,107,111,123,127]⟩] [⟨2,525814433247,0,3615733454725,[(0, -668358814)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,525194447832,0,3614493483895,[(2, 1239970830),(1, -1336717628)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,523906103603,0,3629613831544,[(1, 1239970830)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,524574462417,0,3631618907986,[(5, -2005076442),(3, 1859956245)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,525194447832,0,3132946412268,[(1, 4598527330063)],[9,11,13,15,27,31,43,47,59,63,73,75,77,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,525862806646,0,3134951488710,[(9, -2005076442),(3, 4597858971249)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,524574462417,0,3653180976780,[(9, 1859956245),(5, -2005076442)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,525242821231,0,3655854412036,[(13, -2673435256),(11, 2479941660),(7, -2673435256)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,524574462417,0,3612633527650,[(3, 1859956245)],[19,23,27,31,51,55,59,63,91,95,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,523954477002,0,3629138966326,[(19, 2479941660),(7, 2479941660)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,525242821231,0,3132471547050,[(19, 4597190612435),(11, 2479941660)],[27,31,59,63,91,95,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,524622835816,0,3652754484961,[(27, 3099927075),(23, -3341794070),(15, 3099927075)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨14,506209067496,0,3035442822130,[(2, 2594642201781)],[34,35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨15,505589082081,0,3033582865885,[(34, 1859956245),(3, 2614247567532)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨16,504969096666,0,3031102924225,[(35, 2479941660),(7, 2633852933283)],[39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,506257440895,0,2533147160720,[(35, 4597190612435),(11, 2633852933283)],[43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,505637455480,0,3034444718295,[(43, 3099927075),(39, -3341794070),(15, 2653458299034)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,504969096666,0,3534212064646,[(35, 2479941660),(19, 78421463004)],[51,55,59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,504349111251,0,3531112137571,[(51, 3099927075),(39, 3099927075),(23, 98026828755)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,505637455480,0,3034444718295,[(51, 4596522253621),(43, 3099927075),(27, 98026828755)],[59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,505017470065,0,3535122290455,[(59, 3719912490),(55, -4010152884),(47, 3719912490),(31, 117632194506)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨23,20176977767,0,122398584230,[(9, 3821253679587)],[73,75,77,79,91,95,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,20845336581,0,125072019486,[(73, -2673435256),(11, 4326271149652)],[75,79,91,95,107,111,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,19556992352,0,137615678677,[(73, 2479941660),(13, 4326271149652)],[77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,20225351166,0,140957472747,[(77, -3341794070),(75, 3099927075),(15, 4831288619717)],[79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,20225351166,0,121972092411,[(75, 3099927075),(27, 4831288619717)],[91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,19605365751,0,137237560257,[(91, 3719912490),(79, 3719912490),(31, 5336306089782)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨29,1239970830,0,8059810395,[(75, 2653458299034),(43, 2525087350325)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,619985415,0,4339897905,[(107, 3719912490),(79, 2673063664785),(47, 3030104820390)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨31,619985415,0,4339897905,[(107, 3719912490),(91, 117632194506),(59, 3030104820390)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨32,0,0,0,[(123, 4339897905),(111, 4339897905),(95, 137237560257),(63, 3535122290455)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,73,75,77,79,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(32, 192, 209012553816384),(31, 35, 79818614690899),(30, 45, 90781708796790),(29, 10, 31643548389398),(28, 42, 28836089399186),(27, 9, 16998124738243),(26, 15, 4979162538102),(25, 3, -109742959853),(24, 4, 6141218273558),(23, 1, 1158391545929),(22, 70, -243993588765535),(21, 16, -18400624438436),(20, 16, -91919860203523),(19, 5, -28318005888320),(18, 20, -46576252635185),(17, 6, -262027182246),(16, 6, -27835444583812),(15, 3, -13961844533329),(14, 1, -4668035606169),(13, 18, -89283985392995),(12, 5, -13311936342200),(11, 5, -36290643072991),(10, 2, -14520444105979),(9, 8, -39704996059429),(8, 2, -9923156746746),(7, 3, -7993313286071),(6, 1, -2662862133658),(5, 3, -21782598675312),(4, 1, -7260149492891),(3, 2, -14524164018469),(2, 1, -7262677807950),(1, 1, -7261389463721),(0, 1, -7262009449136)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,66,[]⟩]
def batchB001 : List Choice := [⟨2,55,[]⟩,⟨3,33,[]⟩]
def batchB003 : List Choice := [⟨5,61,[1,27,47]⟩,⟨7,18,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩]
def batchB007 : List Choice := [⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,14,[]⟩,⟨23,10,[7]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,5,[]⟩,⟨35,4,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,2,[]⟩,⟨55,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R00577

namespace NOTTKernel.R00577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00577

namespace NOTTKernel.R00577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00577

namespace NOTTKernel.R00577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00577

namespace NOTTKernel.R00577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00577

namespace NOTTKernel.R00577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00577

namespace NOTTKernel.R00577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00577

namespace NOTTKernel.R00577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00577

namespace NOTTKernel.R00577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R00577

namespace NOTTKernel.R00577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00577
