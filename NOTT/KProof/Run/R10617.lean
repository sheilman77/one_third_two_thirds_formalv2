import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[33527577923340000,7,6,7],[1132481890417000000000,5,7,8],[735563467944000,28,4,7,3],[911678739722000,28,5,7,3],[19337590547915000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-31615042947229,21,0,0,0,3958427200491,0,0,1,1,0,3948326190390,0,1,0,10101010101,2,1,0,3948326190390,0,1,0,10101010101,3,2,1,3938225180289,0,2,2,20202020202,1,20202020202,5,2,1,3938225180289,0,1,1,20202020202,7,3,1,3928124170188] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5883832999789,0,1,7,-7822835318404,31,5,1,5138168521744,0,1,15,3728322390225,47,5,1,4962053249966,0,1,15,4608898749115,63,6,1,4216388771921,0,2,47,4473986868270,31,5530678498938,95,6,1,941981770025,0,1,31,25177120510314]) ++ ([127,7,1,20202020202,0,2,95,6452458248761,63,29373307262033,143,5,1,8608768208854,0,1,15,-13624676045325,159,6,1,7863103730809,0,2,143,4473986868270,31,-16349611254390,175,6,1,7686988459031,0,2,143,5530678498938,47,-16349611254390,191,7,1,6941323980986,0,3,175,5219651346315,159,6452458248761] ++ ([63,-19074546463455,223,7,1,3666916979090,0,2,159,29373307262033,95,-19074546463455,255,8,1,2745137229267,0,3,223,7374237998584,191,33569494013752,127,-21799481672520,431,7,1,4941851229764,0,1,175,19215960604869,447,8,1,4196186751719,0,2,431,5965315824360,191,21961097834136,511,9,1,0,0,2] ++ [447,37765680765471,255,24706235063403])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511],21,511,-31615042947229,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3958427200491,0,30502425282385,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] [⟨1,3948326190390,0,30492324272284,[(0, 10101010101)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,3948326190390,0,30492324272284,[(0, 10101010101)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] [⟨3,3938225180289,0,30472122252082,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3938225180289,0,30472122252082,[(1, 20202020202)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3928124170188,0,30441819221779,[(5, 30303030303),(3, 30303030303)],[7,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5883832999789,0,38264654540183,[(7, -7822835318404)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5138168521744,0,34536332149958,[(15, 3728322390225)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,4962053249966,0,36754047521186,[(15, 4608898749115)],[47,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4216388771921,0,32280060652916,[(47, 4473986868270),(31, 5530678498938)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,941981770025,0,9359211639644,[(31, 25177120510314)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,20202020202,0,2906753390883,[(95, 6452458248761),(63, 29373307262033)],[127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,8608768208854,0,65927767192290,[(15, -13624676045325)],[143,159,175,191,223,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7863103730809,0,61453780324020,[(143, 4473986868270),(31, -16349611254390)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,7686988459031,0,62946957194700,[(143, 5530678498938),(47, -16349611254390)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6941323980986,0,58275729077155,[(175, 5219651346315),(159, 6452458248761),(63, -19074546463455)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,3666916979090,0,32080473061987,[(159, 29373307262033),(95, -19074546463455)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,2745137229267,0,24706235063403,[(223, 7374237998584),(191, 33569494013752),(127, -21799481672520)],[255,511]⟩] (List.replicate 175 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4941851229764,0,43730996589831,[(175, 19215960604869)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,4196186751719,0,37765680765471,[(431, 5965315824360),(191, 21961097834136)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 37765680765471),(255, 24706235063403)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(20, 60, 643809210330120),(19, 24, -572380269455088),(18, 6, -180471999755934),(17, 36, -579611320868604),(16, 9, -213978851085453),(15, 18, -822999925659762),(14, 6, -295767763385148),(13, 6, -301579567353822),(12, 3, -159005844751056),(11, 9, -17056243305501),(10, 3, -31415487913464),(9, 6, -181237973710518),(8, 3, -104305120367736),(7, 3, -106946849444406),(6, 3, -118131816615081),(5, 3, -94663310659869),(4, 1, -31584739916926),(3, 2, -63169479833852),(2, 1, -31604941937128),(1, 1, -31604941937128),(0, 1, -31615042947229)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10617

namespace NOTTKernel.R10617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10617

namespace NOTTKernel.R10617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10617

namespace NOTTKernel.R10617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10617

namespace NOTTKernel.R10617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10617

namespace NOTTKernel.R10617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10617

namespace NOTTKernel.R10617
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10617
