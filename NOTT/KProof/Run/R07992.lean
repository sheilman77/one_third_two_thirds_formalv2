import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062904362750,[],[[19922456790800000,3,6,7,6],[47692322044210000,7,7,8],[50315432276700000000,25,8,100,943],[69893736390000000,1,0],[69893736390000000,1,1],[69893736390000000,1,2],[69893736390000000,1,3],[69893736390000000,1,4],[69893736390000000,1,5],[69893736390000000,1,6],[69893736390000000,1,7],[69893736390000000,1,8]]⟩
def wire : List Int := (([9,1,-43190383911454,23,0,0,0,5094447590419,0,0,1,1,1,5087458216780,0,1,0,6989373639,2,1,1,6272850881189,0,1,0,-1178403290770,3,2,1,6265861507550,0,2,2,13978747278,1,-2356806581540,5,2,1,5080468843141,0,1,1,13978747278,7,3,1,6258872133911] ++ [0,2,5,-3535209872310,3,20968120917,15,4,1,6251882760272,0,1,7,27957494556,31,5,1,6263421271449,0,1,15,-57692555885,63,6,1,6256431897810,0,1,31,41936241834,95,6,1,6038679445087,0,1,31,1348450958172,127,7,1,6031690071448,0,2,95,48925615473,63,1573192784534]) ++ ([191,7,1,494042223250,0,1,63,40336727721920,255,8,1,269300396888,0,2,191,1797934610896,127,46099117396480,258,2,1,6003550484301,0,1,2,538600793776,259,3,1,5996561110662,0,2,258,20968120917,3,807901190664,263,4,1,5989571737023,0,2,259,27957494556,7,1077201587552,271,5] ++ ([1,5982582363384,0,2,263,34946868195,15,1346501984440,287,6,1,5994120874561,0,2,271,-69231067062,31,1615802381328,319,7,1,5987131500922,0,2,287,48925615473,63,1885102778216,351,7,1,5769379048199,0,2,287,1573192784534,95,1885102778216,383,8,1,5762389674560,0,3,351,55914989112,319,1797934610896] ++ [127,2154403175104,447,8,1,224741826362,0,2,319,46099117396480,191,2154403175104,511,9,1,0,0,3,447,2022676437258,383,51861507071040,255,2423703571992])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,258,259,263,271,287,319,351,383,447,511],23,511,-43190383911454,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5094447590419,0,41011766763394,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,258,259,263,271,287,319,351,383,447,511]⟩] [⟨1,5087458216780,0,41004777389755,[(0, 6989373639)],[1,3,5,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,6272850881189,0,44560955382982,[(0, -1178403290770)],[2,3,7,15,31,63,95,127,191,255,258,259,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,6265861507550,0,44546976635704,[(2, 13978747278),(1, -2356806581540)],[3,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5080468843141,0,40990798642477,[(1, 13978747278)],[5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6258872133911,0,44526008514787,[(5, -3535209872310),(3, 20968120917)],[7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6251882760272,0,44498051020231,[(7, 27957494556)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6263421271449,0,44555743576116,[(15, -57692555885)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,6256431897810,0,44513807334282,[(31, 41936241834)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6038679445087,0,48571746583945,[(31, 1348450958172)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,6031690071448,0,48522820968472,[(95, 48925615473),(63, 1573192784534)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,494042223250,0,4177079612362,[(63, 40336727721920)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,269300396888,0,2423703571992,[(191, 1797934610896),(127, 46099117396480)],[255,511]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨13,6003550484301,0,48185360865817,[(2, 538600793776)],[258,259,263,271,287,319,351,383,447,511]⟩] [⟨14,5996561110662,0,48164392744900,[(258, 20968120917),(3, 807901190664)],[259,263,271,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5989571737023,0,48136435250344,[(259, 27957494556),(7, 1077201587552)],[263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5982582363384,0,48101488382149,[(263, 34946868195),(15, 1346501984440)],[271,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5994120874561,0,48170719449211,[(271, -69231067062),(31, 1615802381328)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,5987131500922,0,48121793833738,[(287, 48925615473),(63, 1885102778216)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,5769379048199,0,51917422060152,[(287, 1573192784534),(95, 1885102778216)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,5762389674560,0,51861507071040,[(351, 55914989112),(319, 1797934610896),(127, 2154403175104)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,224741826362,0,2022676437258,[(319, 46099117396480),(191, 2154403175104)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 2022676437258),(383, 51861507071040),(255, 2423703571992)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255,258,259,263,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(22, 63, 427815117942378),(21, 18, 22182515233473),(20, 36, -1521824464232073),(19, 15, -638045792773254),(18, 15, -660256542951000),(17, 12, -529977863217525),(16, 9, -397555286578650),(15, 6, -265330647229494),(14, 3, -132088425480504),(13, 1, -43830186408448),(12, 9, 2221304364966),(11, 3, -15510912288039),(10, 6, -264256291558563),(9, 3, -132601551304785),(8, 3, -136521095453799),(7, 3, -136646904179301),(6, 3, -136473826511646),(5, 3, -136557698995314),(4, 1, -43169415790537),(3, 2, -89895009574301),(2, 1, -44368787202224),(1, 1, -43183394537815),(0, 1, -43190383911454)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07992

namespace NOTTKernel.R07992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07992

namespace NOTTKernel.R07992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07992

namespace NOTTKernel.R07992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07992

namespace NOTTKernel.R07992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07992

namespace NOTTKernel.R07992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07992

namespace NOTTKernel.R07992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07992
