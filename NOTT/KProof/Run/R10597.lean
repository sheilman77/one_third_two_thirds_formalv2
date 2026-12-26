import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023402020815,[],[[47409922410810000,7,4,5],[25900775891900000,3,6,7,6],[2370496120540000000000,5,5,7],[13147519397300000000,32,8,200,1849,9245,3],[26002245350000000,1,0],[26002245350000000,1,1],[26002245350000000,1,2],[26002245350000000,1,3],[26002245350000000,1,4],[26002245350000000,1,5],[26002245350000000,1,6],[26002245350000000,1,7],[26002245350000000,1,8]]⟩
def wire : List Int := (([9,7,-22764760836560,18,0,0,0,2652905900273,0,0,1,1,0,2650305675738,0,1,0,2600224535,2,1,0,2650305675738,0,1,0,2600224535,3,2,1,2647705451203,0,2,2,5200449070,1,5200449070,5,2,1,2647705451203,0,1,1,5200449070,7,3,1,2645105226668] ++ [0,2,5,7800673605,3,7800673605,15,4,1,6215462465774,0,1,7,-14281428956424,31,5,1,293496378638,0,1,15,29609830435680,47,5,1,6212862241240,0,1,15,13001122670,63,6,1,290896154104,0,2,47,35531796522816,31,15601347204,79,5,1,5929766760741,0,1,15,1428478525165]) ++ ([95,6,1,7800673605,0,2,79,35531796522816,31,1714174230198,111,6,1,5927166536207,0,2,79,15601347204,47,1714174230198,127,7,1,5200449071,0,3,111,41453762609952,95,18201571738,63,1999869935231,191,7,1,2917799809028,0,1,63,-18388325584468,255,8,1,2632104103995,0,2,191,2285565640264] ++ [127,-21015229239392,447,8,1,285695705033,0,1,191,21056832831960,511,9,1,0,0,2,447,2571261345297,255,23688936935955]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,447,511],18,511,-22764760836560,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2652905900273,0,19750086324965,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨1,2650305675738,0,19747486100430,[(0, 2600224535)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,2650305675738,0,19747486100430,[(0, 2600224535)],[2,3,7,15,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨3,2647705451203,0,19742285651360,[(2, 5200449070),(1, 5200449070)],[3,7,15,31,47,63,79,95,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2647705451203,0,19742285651360,[(1, 5200449070)],[5,7,15,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2645105226668,0,19734484977755,[(5, 7800673605),(3, 7800673605)],[7,15,31,47,63,79,95,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6215462465774,0,34015913934179,[(7, -14281428956424)],[15,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,293496378638,0,4406083498499,[(15, 29609830435680)],[31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,6212862241240,0,40205374154610,[(15, 13001122670)],[47,63,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,290896154104,0,4673577631794,[(47, 35531796522816),(31, 15601347204)],[63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5929766760741,0,38223705791117,[(15, 1428478525165)],[79,95,111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7800673605,0,2691909268301,[(79, 35531796522816),(31, 1714174230198)],[95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5927166536207,0,44127470306515,[(79, 15601347204),(47, 1714174230198)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5200449071,0,2673707696563,[(111, 41453762609952),(95, 18201571738),(63, 1999869935231)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,2917799809028,0,23628094177257,[(63, -18388325584468)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,2632104103995,0,23688936935955,[(191, 2285565640264),(127, -21015229239392)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨16,285695705033,0,2571261345297,[(191, 21056832831960)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 2571261345297),(255, 23688936935955)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,447]⟩
def initial : Sparse.Cells := [(17, 30, 75894433046298),(16, 6, -10661798904582),(15, 24, -497405822583822),(14, 6, -137002795896342),(13, 18, 4157705779992),(12, 6, -212669764998933),(11, 6, -17330691533067),(10, 3, -106806329761827),(9, 6, -26672842389534),(8, 3, -111052761969312),(7, 3, -22262274030282),(6, 3, -111091765337322),(5, 3, -68247478468050),(4, 1, -22756960162955),(3, 2, -45513920325910),(2, 1, -22762160612025),(1, 1, -22762160612025),(0, 1, -22764760836560)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,1,[]⟩,⟨15,0,[]⟩,⟨31,19,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,3,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10597

namespace NOTTKernel.R10597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10597

namespace NOTTKernel.R10597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10597

namespace NOTTKernel.R10597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10597

namespace NOTTKernel.R10597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10597

namespace NOTTKernel.R10597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10597

namespace NOTTKernel.R10597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10597
