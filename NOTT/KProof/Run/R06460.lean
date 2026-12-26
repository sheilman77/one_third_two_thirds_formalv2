import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,143],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[176813518159500000,4,1,2],[20579662046010000,7,6,7],[2057966204601000000000,5,7,8],[2057966204601000,12,5,7],[2057966204601000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-15778567647221,27,0,0,0,2277595536728,-12347797227606,0,1,1,0,2396214767848,-12347797227606,1,0,-118619231120,2,1,1,370639103812,0,1,0,1906956432916,3,2,1,489258334932,0,2,2,-237238462240,1,3813912865832,5,2,1,4025528698122,-12347797227606,1,1,-3258627860548,7,3,1,2118572265206] ++ ([0,2,5,5720869298748,3,-4887941790822,9,2,1,2386113757747,-12347797227606,1,1,20202020202,11,3,1,479157324831,0,2,9,5720869298748,3,30303030303,13,3,1,6584901392776,-12347797227606,2,9,-12596362905087,5,-7678118083962,15,4,1,4677944959860,0,3,13,7627825731664,11,-16795150540116,7,-10237490778616,23,4] ++ [1,2108471255105,0,1,7,40404040404,31,5,1,4667843949759,0,2,23,-12796863473270,15,50505050505,55,5,1,40404040403,0,1,23,10340336073510,63,6,1,2599776735057,0,2,55,-15356236167924,31,12408403288212,95,6,1,2088269234904,0,1,31,15477448289130,127,7,1,20202020202,0,2])) ++ ([95,14476470502914,63,18057023003985,141,4,1,6574800382675,-12347797227606,1,13,40404040404,143,5,1,4667843949759,0,2,141,9534782164580,15,50505050505,159,6,1,4657742939658,0,2,143,60606060606,31,60606060606,191,7,1,2589675724956,0,2,159,14476470502914,63,70707070707,223,7,1,2078168224803,0,2] ++ ([159,18057023003985,95,70707070707,255,8,1,10101010101,0,3,223,16544537717616,191,20636597718840,127,80808080808,399,6,1,4657742939658,0,1,143,60606060606,415,7,1,4647641929557,0,2,399,70707070707,159,70707070707,447,8,1,2579574714855,0,2,415,16544537717616,191,80808080808,479,8,1,2068067214702] ++ [0,2,415,20636597718840,223,80808080808,511,9,1,0,0,3,479,18612604932318,447,23216172433695,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,399,415,447,479,511],27,511,-15778567647221,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2277595536728,-12347797227606,10035020301546,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,399,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2396214767848,-12347797227606,12179215196702,[(0, -118619231120)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,399,415,447,479,511]⟩] [⟨2,370639103812,0,8128063868630,[(0, 1906956432916)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,489258334932,0,8365302330870,[(2, -237238462240),(1, 3813912865832)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4025528698122,-12347797227606,18974113420440,[(1, -3258627860548)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2118572265206,0,13253244121692,[(5, 5720869298748),(3, -4887941790822)],[7,15,23,31,55,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2386113757747,-12347797227606,19101859772898,[(1, 20202020202)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,479157324831,0,13380990474150,[(9, 5720869298748),(3, 30303030303)],[11,15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6584901392776,-12347797227606,37803966745930,[(9, -12596362905087),(5, -7678118083962)],[13,15,31,63,95,127,141,143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4677944959860,0,30176141014266,[(13, 7627825731664),(11, -16795150540116),(7, -10237490778616)],[15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2108471255105,0,13212840081288,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4667843949759,0,30125635963761,[(23, -12796863473270),(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,40404040403,0,2872504007778,[(23, 10340336073510)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,2599776735057,0,18228740175702,[(55, -15356236167924),(31, 12408403288212)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2088269234904,0,14648187674631,[(31, 15477448289130)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,20202020202,0,171717171717,[(95, 14476470502914),(63, 18057023003985)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,6574800382675,-12347797227606,44287858037696,[(13, 40404040404)],[141,143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4667843949759,0,34753075873116,[(141, 9534782164580),(15, 50505050505)],[143,159,191,223,255,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4657742939658,0,34692469812510,[(143, 60606060606),(31, 60606060606)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,2589675724956,0,20727506809749,[(159, 14476470502914),(63, 70707070707)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2078168224803,0,16635446808525,[(159, 18057023003985),(95, 70707070707)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,10101010101,0,90909090909,[(223, 16544537717616),(191, 20636597718840),(127, 80808080808)],[255,511]⟩])) (HAppend.hAppend (List.replicate 143 (default : Site)) (HAppend.hAppend [⟨22,4657742939658,0,39319909721865,[(143, 60606060606)],[399,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4647641929557,0,39249202651158,[(399, 70707070707),(159, 70707070707)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,2579574714855,0,23216172433695,[(415, 16544537717616),(191, 80808080808)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2068067214702,0,18612604932318,[(415, 20636597718840),(223, 80808080808)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 18612604932318),(447, 23216172433695),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,399,415,447,479]⟩
def initial : Sparse.Cells := [(26, 221, 2177394268896281),(25, 63, -412213294742919),(24, 66, -711893147731776),(23, 31, -775223736011701),(22, 10, -241986946143632),(21, 92, 588275583647444),(20, 32, -279309946601114),(19, 35, -452378363794451),(18, 21, -535428709059986),(17, 10, -242593006749692),(16, 2, -79922066960481),(15, 25, 66237564899697),(14, 11, -123856498402590),(13, 14, -221945434285557),(12, 3, -18260732369097),(11, 11, -294108429583020),(10, 3, -49281740589627),(9, 8, -206840138977623),(8, 2, -80002875041289),(7, 3, -36287633187839),(6, 1, -28224782085745),(5, 3, -49402952710839),(4, 1, -31503611966495),(3, 2, -26192123689054),(2, 1, -13871611214305),(1, 1, -28244984105947),(0, 1, -28126364874827)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,8,[]⟩,⟨5,11,[]⟩,⟨7,3,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06460

namespace NOTTKernel.R06460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06460

namespace NOTTKernel.R06460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06460

namespace NOTTKernel.R06460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06460

namespace NOTTKernel.R06460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06460

namespace NOTTKernel.R06460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06460

namespace NOTTKernel.R06460
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,143],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06460
