import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[29812613766990000,7,6,7],[5829016953840000,8,6,7],[346244608125000000000,5,7,8],[1435836927917000,28,5,7,3],[23268776959375000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-39350688710176,18,0,0,0,4744664482783,0,0,1,1,0,4734563472682,0,1,0,10101010101,2,1,0,4734563472682,0,1,0,10101010101,3,2,1,4724462462581,0,2,2,20202020202,1,20202020202,5,2,1,4724462462581,0,1,1,20202020202,7,3,1,4714361452480] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5791497565683,0,1,7,-4308544452812,31,5,1,5781396555582,0,1,15,50505050505,63,6,1,4335458617564,0,1,31,8675627628108,95,6,1,1466139958220,0,1,31,25891539584172,127,7,1,20202020202,0,2,95,10121565566126,63,30206796181534]) ++ ([143,5,1,10088907339332,0,1,15,-21487048868245,159,6,1,10078806329231,0,2,143,60606060606,31,-25784458641894,191,7,1,8632868391213,0,2,159,10121565566126,63,-30081868415543,223,7,1,5763549731869,0,2,159,30206796181534,95,-30081868415543,255,8,1,4317611793851,0,3,223,11567503504144,191,34522052778896] ++ [127,-34379278189192,447,8,1,4315256597362,0,1,191,34540894350808,511,9,1,0,0,2,447,38837309376258,255,38858506144659]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,447,511],18,511,-39350688710176,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4744664482783,0,36294899764064,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,447,511]⟩] [⟨1,4734563472682,0,36284798753963,[(0, 10101010101)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,4734563472682,0,36284798753963,[(0, 10101010101)],[2,3,7,15,31,63,95,127,143,159,191,223,255,447,511]⟩] [⟨3,4724462462581,0,36264596733761,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,63,95,127,143,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4724462462581,0,36264596733761,[(1, 20202020202)],[5,7,15,31,63,95,127,143,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4714361452480,0,36234293703458,[(5, 30303030303),(3, 30303030303)],[7,15,31,63,95,127,143,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5791497565683,0,40542838156270,[(7, -4308544452812)],[15,31,63,95,127,143,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5781396555582,0,40492333105765,[(15, 50505050505)],[31,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,4335458617564,0,34686024137001,[(31, 8675627628108)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,1466139958220,0,14600793521593,[(31, 25891539584172)],[95,127,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,20202020202,0,4479227955467,[(95, 10121565566126),(63, 30206796181534)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,10088907339332,0,80693411890943,[(15, -21487048868245)],[143,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,10078806329231,0,80632805830337,[(143, 60606060606),(31, -25784458641894)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,8632868391213,0,73378203727066,[(159, 10121565566126),(63, -30081868415543)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,5763549731869,0,50426009648803,[(159, 30206796181534),(95, -30081868415543)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,4317611793851,0,38858506144659,[(223, 11567503504144),(191, 34522052778896),(127, -34379278189192)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨16,4315256597362,0,38837309376258,[(191, 34540894350808)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 38837309376258),(255, 38858506144659)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(17, 33, 325475351759148),(16, 9, -226338597775284),(15, 24, -730325982323706),(14, 9, -365047527371916),(13, 9, -537206646932556),(12, 6, -403072951811376),(11, 3, -195257027911881),(10, 6, -36602145431442),(9, 3, -52969747403115),(8, 3, -104617483271307),(7, 3, -130644366155631),(6, 3, -130795881307146),(5, 3, -117870247948710),(4, 1, -39320385679873),(3, 2, -78640771359746),(2, 1, -39340587700075),(1, 1, -39340587700075),(0, 1, -39350688710176)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10724

namespace NOTTKernel.R10724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10724

namespace NOTTKernel.R10724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10724

namespace NOTTKernel.R10724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10724

namespace NOTTKernel.R10724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10724

namespace NOTTKernel.R10724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10724

namespace NOTTKernel.R10724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10724
