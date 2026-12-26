import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,13,255],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051080965866,[],[[50000000000000000,7,6,7],[26175005841640000000,1,8],[2388175078710000000000,5,7,8],[56756628740000000,1,0],[56756628740000000,1,1],[56756628740000000,1,2],[56756628740000000,1,3],[56756628740000000,1,4],[56756628740000000,1,5],[56756628740000000,1,6],[56756628740000000,1,7]]⟩
def wire : List Int := (([9,2,-25717631137524,29,0,0,0,2662905887156,0,0,1,1,0,2657230224282,0,1,0,5675662874,2,1,1,2657230224282,0,1,0,5675662874,3,2,1,2651554561408,0,2,2,11351325748,1,11351325748,5,2,1,2651554561408,0,1,1,11351325748,7,3,1,2645878898534] ++ ([0,2,5,17026988622,3,17026988622,9,2,1,2651554561408,0,1,1,11351325748,11,3,1,2645878898534,0,2,9,17026988622,3,17026988622,13,3,1,6276803977244,0,2,9,-10875748247508,5,-10875748247508,15,4,1,6271128314370,0,3,13,22702651496,11,-14500997663344,7,-14500997663344,23,4] ++ [1,2640203235660,0,1,7,22702651496,31,5,1,6265452651496,0,2,23,-18126247079180,15,28378314370,34,2,1,2651554561408,0,1,2,11351325748,35,3,1,2645878898534,0,2,34,17026988622,3,17026988622,39,4,1,2640203235660,0,2,35,22702651496,7,22702651496,43,4,1,2640203235660])) ++ ([0,2,35,22702651496,11,22702651496,47,5,1,6265452651496,0,3,43,-18126247079180,39,-18126247079180,15,28378314370,55,5,1,2634527572786,0,2,39,28378314370,23,28378314370,63,6,1,6259776988622,0,3,55,-21751496495016,47,34053977244,31,34053977244,95,6,1,17026988622,0,1,31,37490553977244] ++ ([127,7,1,11351325748,0,2,95,39729640118,63,43738979640118,141,4,1,6494778156950,0,1,13,-871896718824,143,5,1,6489102494076,0,2,141,28378314370,15,-1089870898530,159,6,1,6483426831202,0,2,143,34053977244,31,-1307845078236,175,6,1,6483426831202,0,2,143,34053977244,47,-1307845078236] ++ [191,7,1,6477751168328,0,3,175,39729640118,159,39729640118,63,-1525819257942,223,7,1,235001168328,0,2,159,43738979640118,95,-1525819257942,255,8,1,229325505454,0,3,223,45405302992,191,49987405302992,127,-1743793437648,511,9,1,0,0,1,255,2063929549086])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,511],29,511,-25717631137524,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2662905887156,0,19780929278360,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨1,2657230224282,0,19775253615486,[(0, 5675662874)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,511]⟩] [⟨2,2657230224282,0,19775253615486,[(0, 5675662874)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,2651554561408,0,19763902289738,[(2, 11351325748),(1, 11351325748)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2651554561408,0,19763902289738,[(1, 11351325748)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2645878898534,0,19746875301116,[(5, 17026988622),(3, 17026988622)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2651554561408,0,23394827368448,[(1, 11351325748)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2645878898534,0,23377800379826,[(9, 17026988622),(3, 17026988622)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6276803977244,0,37901500694666,[(9, -10875748247508),(5, -10875748247508)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6271128314370,0,37878798043170,[(13, 22702651496),(11, -14500997663344),(7, -14500997663344)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2640203235660,0,19724172649620,[(7, 22702651496)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6265452651496,0,37850419728800,[(23, -18126247079180),(15, 28378314370)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2651554561408,0,22375727211028,[(2, 11351325748)],[34,35,39,43,47,55,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,2645878898534,0,22358700222406,[(34, 17026988622),(3, 17026988622)],[35,39,43,47,55,63,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2640203235660,0,22335997570910,[(35, 22702651496),(7, 22702651496)],[39,47,55,63,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2640203235660,0,25966922649620,[(35, 22702651496),(11, 22702651496)],[43,47,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6265452651496,0,44093169728800,[(43, -18126247079180),(39, -18126247079180),(15, 28378314370)],[47,63,127,175,191,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2634527572786,0,22307619256540,[(39, 28378314370),(23, 28378314370)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6259776988622,0,44059115751556,[(55, -21751496495016),(47, 34053977244),(31, 34053977244)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,17026988622,0,359865751556,[(31, 37490553977244)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,11351325748,0,320136111438,[(95, 39729640118),(63, 43738979640118)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨21,6494778156950,0,45910746783810,[(13, -871896718824)],[141,143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,6489102494076,0,45882368469440,[(141, 28378314370),(15, -1089870898530)],[143,159,175,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6483426831202,0,45848314492196,[(143, 34053977244),(31, -1307845078236)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,6483426831202,0,52091064492196,[(143, 34053977244),(47, -1307845078236)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6477751168328,0,52051334852078,[(175, 39729640118),(159, 39729640118),(63, -1525819257942)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,235001168328,0,2109334852078,[(159, 43738979640118),(95, -1525819257942)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,229325505454,0,2063929549086,[(223, 45405302992),(191, 49987405302992),(127, -1743793437648)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨28,0,0,0,[(255, 2063929549086)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(28, 174, 949590699114384),(27, 174, 590466957573420),(26, 32, 11613267684096),(25, 91, -3889380387210852),(24, 30, -1263022999986000),(23, 21, -857168299990200),(22, 10, -397773457221540),(21, 2, -74896498230468),(20, 51, 6860690152208),(19, 11, -32952992930820),(18, 40, -1710182528562990),(17, 9, -230692465749726),(16, 20, -839433180972180),(15, 6, -153965247052704),(14, 6, -153965247052704),(13, 3, -77050731480840),(12, 1, -25700604148902),(11, 11, -445349086680504),(10, 3, -76982623526352),(9, 8, -314214748431572),(8, 2, -73152704792820),(7, 3, -77050731480840),(6, 1, -25700604148902),(5, 3, -77050731480840),(4, 1, -25700604148902),(3, 2, -51401208297804),(2, 1, -25711955474650),(1, 1, -25711955474650),(0, 1, -25717631137524)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨34,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,11,[1]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03995

namespace NOTTKernel.R03995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03995

namespace NOTTKernel.R03995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03995

namespace NOTTKernel.R03995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03995

namespace NOTTKernel.R03995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03995

namespace NOTTKernel.R03995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03995

namespace NOTTKernel.R03995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,13,255],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03995
