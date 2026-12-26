import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,191],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023243012927,[],[[27268325605300000,3,5,6,5],[48636583719730000,7,6,7],[43156511254460000000,1,8],[550589803519000000000,5,7,8],[25825569920000000,1,0],[25825569920000000,1,1],[25825569920000000,1,2],[25825569920000000,1,3],[25825569920000000,1,4],[25825569920000000,1,5],[25825569920000000,1,6],[25825569920000000,1,7]]⟩
def wire : List Int := (([9,5,-43090471228933,26,0,0,0,4336311581380,0,0,1,1,0,4333729024388,0,1,0,2582556992,2,1,0,4333729024388,0,1,0,2582556992,3,2,0,4331146467396,0,2,2,5165113984,1,5165113984,5,2,1,4331146467396,0,1,1,5165113984,7,3,1,4353923453217] ++ ([0,2,5,-68330957463,3,-68330957463,9,2,1,4331146467396,0,1,1,5165113984,11,3,1,4328563910404,0,2,9,7747670976,3,7747670976,13,3,1,4328563910404,0,2,9,7747670976,5,7747670976,15,4,1,4351340896225,0,3,13,-91107943284,11,-91107943284,7,10330227968,23,4] ++ [1,6110792988098,0,1,7,-7027478139524,31,5,1,6108210431106,0,2,23,12912784960,15,-8784347674405,39,4,1,4053298097360,0,1,7,1202501423428,47,5,1,4050715540368,0,2,39,12912784960,15,1503126779285,55,5,1,5810167632241,0,2,39,-8784347674405,23,1503126779285,63,6,1,5807585075249])) ++ ([0,3,55,15495341952,47,-10541217209286,31,1803752135142,95,6,1,305790469841,0,1,31,34814519767590,127,7,1,5165113984,0,2,95,2104377490999,63,40616939728855,151,5,1,9870689196041,0,1,23,-18799481039715,159,6,1,9868106639049,0,2,151,15495341952,31,-22559377247658,183,6,1,9570063840184] ++ ([0,2,151,1803752135142,55,-22559377247658,191,7,1,9567481283192,0,3,183,18077898944,159,2104377490999,63,-26319273455601,223,7,1,4065686677784,0,2,159,40616939728855,95,-26319273455601,255,8,1,3765061321927,0,3,223,2405002846856,191,46419359690120,127,-30079169663544,447,8,1,5802419961265,0,1,191,30120490575416] ++ [511,9,1,0,0,2,447,52221779651385,255,33885551897343])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511],26,511,-43090471228933,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4336311581380,0,31865319216651,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,4333729024388,0,31862736659659,[(0, 2582556992)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] [⟨2,4333729024388,0,31862736659659,[(0, 2582556992)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,4331146467396,0,31857571545675,[(2, 5165113984),(1, 5165113984)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4331146467396,0,31857571545675,[(1, 5165113984)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4353923453217,0,31951262045951,[(5, -68330957463),(3, -68330957463)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4331146467396,0,31857571545675,[(1, 5165113984)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4328563910404,0,31849823874699,[(9, 7747670976),(3, 7747670976)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4328563910404,0,31849823874699,[(9, 7747670976),(5, 7747670976)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4351340896225,0,31940931817983,[(13, -91107943284),(11, -91107943284),(7, 10330227968)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6110792988098,0,40738192277348,[(7, -7027478139524)],[23,31,55,63,95,127,151,159,183,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6108210431106,0,40725279492388,[(23, 12912784960),(15, -8784347674405)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,4053298097360,0,33895017538328,[(7, 1202501423428)],[39,47,55,63,127,183,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4050715540368,0,33882104753368,[(39, 12912784960),(15, 1503126779285)],[47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5810167632241,0,44438817304606,[(39, -8784347674405),(23, 1503126779285)],[55,63,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,5807585075249,0,44423321962654,[(55, 15495341952),(47, -10541217209286),(31, 1803752135142)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,305790469841,0,5910759724798,[(31, 34814519767590)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,5165113984,0,3806382233799,[(95, 2104377490999),(63, 40616939728855)],[127,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,9870689196041,0,76922989815006,[(23, -18799481039715)],[151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,9868106639049,0,76907494473054,[(151, 15495341952),(31, -22559377247658)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,9570063840184,0,80322989486407,[(151, 1803752135142),(55, -22559377247658)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,9567481283192,0,80304911587463,[(183, 18077898944),(159, 2104377490999),(63, -26319273455601)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4065686677784,0,36290554744199,[(159, 40616939728855),(95, -26319273455601)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3765061321927,0,33885551897343,[(223, 2405002846856),(191, 46419359690120),(127, -30079169663544)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨24,5802419961265,0,52221779651385,[(191, 30120490575416)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 52221779651385),(255, 33885551897343)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447]⟩
def initial : Sparse.Cells := [(25, 166, 418195152703170),(24, 51, -2246642352747439),(23, 115, -3895311724964471),(22, 25, -925004305184256),(21, 51, -3782787372093655),(20, 9, -635103968090667),(19, 14, -1021064937801232),(18, 3, -206934041083977),(17, 39, -441944846175864),(16, 11, -183064515575383),(15, 28, -1419302795409410),(14, 6, -298224919926168),(13, 11, -459034498700497),(12, 3, -125845659275976),(11, 11, -566024233018873),(10, 3, -150535597964832),(9, 8, -345252592013681),(8, 2, -86149951773962),(7, 3, -129224927660943),(6, 1, -43082723557957),(5, 3, -129453163546260),(4, 1, -43082723557957),(3, 2, -86165447115914),(2, 1, -43087888671941),(1, 1, -43087888671941),(0, 1, -43090471228933)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,33,[]⟩,⟨7,12,[]⟩,⟨9,36,[]⟩]
def batchB003 : List Choice := [⟨11,18,[]⟩,⟨13,18,[]⟩,⟨15,11,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨39,5,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def batchB020 : List Choice := [⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB020))⟩
end NOTTKernel.R01792

namespace NOTTKernel.R01792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01792

namespace NOTTKernel.R01792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01792

namespace NOTTKernel.R01792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01792

namespace NOTTKernel.R01792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01792

namespace NOTTKernel.R01792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01792

namespace NOTTKernel.R01792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01792

namespace NOTTKernel.R01792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB020))
end NOTTKernel.R01792

namespace NOTTKernel.R01792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,191],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01792
