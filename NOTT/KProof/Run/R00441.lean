import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087238975516,[],[[25000000000000000,7,4,5],[2500000000000000000000,5,5,6],[1033359637629000,12,2,5],[1466640362371000,12,3,5],[125000000000000000000,25,6,20,157],[124627107880000000,1,0],[124627107880000000,1,1],[124627107880000000,1,2],[124627107880000000,1,3],[124627107880000000,1,4],[124627107880000000,1,5],[124627107880000000,1,6]]⟩
def wire : List Int := ((([7,4,-14927812489617,33,0,0,0,2587238975516,0,0,1,1,1,2574776264728,0,1,0,12462710788,2,1,1,5696151264728,0,1,0,-3108912289212,3,2,1,5683688553940,0,2,2,24925421576,1,-6217824578424,5,2,1,1528953916311,0,1,1,2091644696834,7,3,1,4637866205523] ++ [0,2,5,-9326736867636,3,3137467045251,9,2,1,1095673191569,0,1,1,2958206146318,11,3,1,4204585480781,0,2,9,-9326736867636,3,4437309219477,13,3,1,49850843152,0,2,9,3137467045251,5,4437309219477,15,4,1,3158763132364,0,3,13,-12435649156848,11,4183289393668,7,5916412292636,18,2]) ++ ([1,2562313553940,0,1,2,6267675421576,19,3,1,2549850843152,0,2,18,37388132364,3,9401513132364,23,4,1,1504028494735,0,2,19,4183289393668,7,12535350843152,27,4,1,1070747769993,0,2,19,5916412292636,11,12535350843152,31,5,1,24925421576,0,3,27,5229111742085,23,7395515365795,15,15669188553940] ++ [34,2,1,5683688553940,0,1,2,24925421576,35,3,1,5671225843152,0,2,34,37388132364,3,37388132364,39,4,1,4625403494735,0,2,35,4183289393668,7,49850843152,43,4,1,4192122769993,0,2,35,5916412292636,11,49850843152,47,5,1,3146300421576,0,3,43,5229111742085,39,7395515365795])) ++ (([15,62313553940,50,3,1,2549850843152,0,2,34,9401513132364,18,37388132364,51,4,1,2537388132364,0,3,50,49850843152,35,12535350843152,19,49850843152,55,5,1,1491565783947,0,3,51,5229111742085,39,15669188553940,23,62313553940,59,5,1,1058285059205,0,3,51,7395515365795,43,15669188553940,27,62313553940] ++ [63,6,1,12462710788,0,4,59,6274934090502,55,8874618438954,47,18803026264728,31,74776264728,99,4,1,5658763132364,0,1,35,49850843152,103,5,1,4612940783947,0,2,99,5229111742085,39,62313553940,107,5,1,4179660059205,0,2,99,7395515365795,43,62313553940,111,6,1,3133837710788,0,3]) ++ ([107,6274934090502,103,8874618438954,47,74776264728,115,5,1,2524925421576,0,2,99,15669188553940,51,62313553940,119,6,1,1479103073159,0,3,115,6274934090502,103,18803026264728,55,74776264728,123,6,1,1045822348417,0,3,115,8874618438954,107,18803026264728,59,74776264728,127,7,1,0,0,4,123,7320756438919] ++ [119,10353721512113,111,21936863975516,63,87238975516])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123,127],33,127,-14927812489617,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2587238975516,0,9503690539693,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2574776264728,0,9491227828905,[(0, 12462710788)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] [⟨2,5696151264728,0,17612602828905,[(0, -3108912289212)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5683688553940,0,20709052407329,[(2, 24925421576),(1, -6217824578424)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1528953916311,0,7832863856813,[(1, 2091644696834)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4637866205523,0,20092881449191,[(5, -9326736867636),(3, 3137467045251)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1095673191569,0,6533021682587,[(1, 2958206146318)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4204585480781,0,17926477825481,[(9, -9326736867636),(3, 4437309219477)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,49850843152,0,3395554637336,[(9, 3137467045251),(5, 4437309219477)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3158763132364,0,15831203794184,[(13, -12435649156848),(11, 4183289393668),(7, 5916412292636)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2562313553940,0,11344927407329,[(2, 6267675421576)],[18,19,23,27,31,50,51,55,59,63,115,119,123,127]⟩] [⟨11,2549850843152,0,11307539274965,[(18, 37388132364),(3, 9401513132364)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1504028494735,0,7557530606039,[(19, 4183289393668),(7, 12535350843152)],[23,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1070747769993,0,5391126982329,[(19, 5916412292636),(11, 12535350843152)],[27,31,59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,24925421576,0,162015240244,[(27, 5229111742085),(23, 7395515365795),(15, 15669188553940)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨15,5683688553940,0,23209052407329,[(2, 24925421576)],[34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123,127]⟩]) (HAppend.hAppend [⟨16,5671225843152,0,26293039274965,[(34, 37388132364),(3, 37388132364)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4625403494735,0,24631045968410,[(35, 4183289393668),(7, 49850843152)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4192122769993,0,22031361619958,[(35, 5916412292636),(11, 49850843152)],[43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3146300421576,0,18890265240244,[(43, 5229111742085),(39, 7395515365795),(15, 62313553940)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,2549850843152,0,13807539274965,[(34, 9401513132364),(18, 37388132364)],[50,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2537388132364,0,13757688431813,[(50, 49850843152),(35, 12535350843152),(19, 49850843152)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,1491565783947,0,8961857414470,[(51, 5229111742085),(39, 15669188553940),(23, 62313553940)],[55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1058285059205,0,6362173066018,[(51, 7395515365795),(43, 15669188553940),(27, 62313553940)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,12462710788,0,87238975516,[(59, 6274934090502),(55, 8874618438954),(47, 18803026264728),(31, 74776264728)],[63,127]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,5658763132364,0,31864563431813,[(35, 49850843152)],[99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,4612940783947,0,29156747776841,[(99, 5229111742085),(39, 62313553940)],[103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,4179660059205,0,26123782703647,[(99, 7395515365795),(43, 62313553940)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,3133837710788,0,21936863975516,[(107, 6274934090502),(103, 8874618438954),(47, 74776264728)],[111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,2524925421576,0,16195374877873,[(99, 15669188553940),(51, 62313553940)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,1479103073159,0,10353721512113,[(115, 6274934090502),(103, 18803026264728),(55, 74776264728)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,1045822348417,0,7320756438919,[(115, 8874618438954),(107, 18803026264728),(59, 74776264728)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨32,0,0,0,[(123, 7320756438919),(119, 10353721512113),(111, 21936863975516),(63, 87238975516)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(32, 198, 1517352645664506),(31, 40, 25290708066391),(30, 40, -53133103111911),(29, 11, -80993840105767),(28, 38, -359565131396622),(27, 9, -125034683767188),(26, 9, -140199509133158),(25, 3, -56895056145211),(24, 80, 357201104954480),(23, 20, -37024332566260),(22, 20, -71686790545620),(21, 8, -71604858053896),(20, 2, -20341947449778),(19, 20, -232172436555940),(18, 6, -90700055043002),(17, 6, -99365669537842),(16, 3, -57044608674667),(15, 1, -18011799357253),(14, 20, 17537563444060),(13, 6, -28272555043002),(12, 6, -36938169537842),(11, 3, -32073608674667),(10, 1, -11769049357253),(9, 8, -118352983053896),(8, 2, -17206072449778),(7, 3, -51554235775699),(6, 1, -11957143632511),(5, 3, -55020481573635),(4, 1, -12823705081995),(3, 2, -39144973714506),(2, 1, -18036724778829),(1, 1, -14915349778829),(0, 1, -14927812489617)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00441

namespace NOTTKernel.R00441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00441

namespace NOTTKernel.R00441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00441

namespace NOTTKernel.R00441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00441

namespace NOTTKernel.R00441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00441

namespace NOTTKernel.R00441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00441

namespace NOTTKernel.R00441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00441
