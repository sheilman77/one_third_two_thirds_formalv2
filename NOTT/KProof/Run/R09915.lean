import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009058744159,[],[[6581384937100000,0,4,5],[377020298695600000,4,1,2],[1746546533707000000000,5,2,3],[22087183149830000,7,5,6],[17476788767270000000,1,7],[462171781275000000000,5,6,7],[11323430200000000,1,0],[11323430200000000,1,1],[11323430200000000,1,2],[11323430200000000,1,3],[11323430200000000,1,4],[11323430200000000,1,5],[11323430200000000,1,6]]⟩
def wire : List Int := (([8,7,-14220655439556,19,0,0,0,2030076055315,0,0,1,1,0,4049961023453,0,1,0,-2019884968138,2,1,0,-2015730052111,0,1,0,4045806107426,3,2,1,4154916027,0,2,2,-4039769936276,1,8091612214852,5,2,1,4051467822525,0,1,1,-3013598144,7,3,1,5661715099] ++ [0,2,5,12137418322278,3,-4520397216,13,3,1,5796882013212,0,1,5,-5236242572061,15,4,1,2762224624251,0,2,13,12138629555844,7,-11026251636608,19,3,1,3022573007,0,1,3,3397029060,23,4,1,4529372079,0,2,19,-6027196288,7,4529372080,31,5,1,2761092281231,0,2]) ++ ([23,-13782814545760,15,5661715100,47,5,1,3397029059,0,1,15,13859951825331,63,6,1,2264686039,0,2,47,6794058120,31,16552965571152,79,5,1,4045467033664,0,1,15,-6416212047065,95,6,1,4044334690644,0,2,79,6794058120,31,-7699454456478,111,6,1,1286639438472,0,2,79,16618779420523] ++ [47,-7699454456478,127,7,1,1285507095452,0,3,111,7926401140,95,19311793166344,63,-8982696865891,223,7,1,2758827595192,0,1,95,8998549668164,255,8,1,0,0,2,223,22070620761536,127,10284056763616]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,223,255],19,255,-14220655439556,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2030076055315,0,4074916927039,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,223,255]⟩] [⟨1,4049961023453,0,12160492970741,[(0, -2019884968138)],[1,3,5,7,13,15,19,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,-2015730052111,0,29110819613,[(0, 4045806107426)],[2,3,7,15,19,23,31,47,63,79,95,111,127,223,255]⟩] [⟨3,4154916027,0,4068880755889,[(2, -4039769936276),(1, 8091612214852)],[3,7,15,19,23,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4051467822525,0,16213458617475,[(1, -3013598144)],[5,7,13,15,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5661715099,0,4076040295197,[(5, 12137418322278),(3, -4520397216)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,5796882013212,0,27306735337020,[(5, -5236242572061)],[13,15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2762224624251,0,15168105781176,[(13, 12138629555844),(7, -11026251636608)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,3022573007,0,4065483726829,[(3, 3397029060)],[19,23,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,4529372079,0,4071510923117,[(19, -6027196288),(7, 4529372080)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2761092281231,0,17854325468877,[(23, -13782814545760),(15, 5661715100)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,3397029059,0,1308153955845,[(15, 13859951825331)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2264686039,0,1301359897725,[(47, 6794058120),(31, 16552965571152)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4045467033664,0,26910762585279,[(15, -6416212047065)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4044334690644,0,29595849929960,[(79, 6794058120),(31, -7699454456478)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1286639438472,0,10291983164756,[(79, 16618779420523),(47, -7699454456478)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1285507095452,0,10284056763616,[(111, 7926401140),(95, 19311793166344),(63, -8982696865891)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,2758827595192,0,22070620761536,[(95, 8998549668164)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 22070620761536),(127, 10284056763616)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(18, 47, 63563941749041),(17, 13, -233474277607292),(16, 34, -339537780506579),(15, 8, -72345032772994),(14, 13, -350455423293424),(13, 4, -94563494059379),(12, 13, -51078987555170),(11, 4, -13458838569795),(10, 9, -186624015358223),(9, 5, -48833943618704),(8, 2, -22356753403128),(7, 4, -68898645871119),(6, 1, -21479796577899),(5, 3, -26478723939240),(4, 1, -16243554005838),(3, 2, -22363547461248),(2, 1, -10174849332130),(1, 1, -16240540407694),(0, 1, -14220655439556)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,73,[]⟩,⟨5,13,[]⟩]
def batchB002 : List Choice := [⟨7,19,[]⟩,⟨13,5,[]⟩,⟨15,6,[]⟩,⟨19,18,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R09915

namespace NOTTKernel.R09915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09915

namespace NOTTKernel.R09915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09915

namespace NOTTKernel.R09915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09915

namespace NOTTKernel.R09915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09915

namespace NOTTKernel.R09915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09915

namespace NOTTKernel.R09915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R09915

namespace NOTTKernel.R09915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09915
