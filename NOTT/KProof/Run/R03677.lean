import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10077205792561,[],[[45483042757750000,7,4,5],[9130421725210000000,1,6],[27117254509110000000,1,7],[1846229548934000000000,5,5,7],[96507240700000000,1,0],[96507240700000000,1,1],[96507240700000000,1,2],[96507240700000000,1,3],[96507240700000000,1,4],[96507240700000000,1,5]]⟩
def wire : List Int := (([8,2,-31780930337287,31,0,0,0,3682671967851,0,0,1,1,0,3673021243781,0,1,0,9650724070,2,1,1,6649731820459,0,1,0,-2967059852608,3,2,1,6640081096389,0,2,2,19301448140,1,-5934119705216,5,2,1,3663370519711,0,1,1,19301448140,7,3,1,6630430372319] ++ ([0,2,5,-8901179557824,3,28952172210,9,2,1,3663370519711,0,1,1,19301448140,11,3,1,6630430372319,0,2,9,-8901179557824,3,28952172210,13,3,1,3653719795641,0,2,9,28952172210,5,28952172210,15,4,1,6620779648249,0,3,13,-11868239410432,11,38602896280,7,38602896280,23,4] ++ [1,941994344731,0,1,7,22753744110352,31,5,1,932343620661,0,2,23,48253620350,15,28442180137940,34,2,1,7495926274296,0,1,2,-1692388907674,35,3,1,7486275550226,0,2,34,28952172210,3,-2538583361511,39,4,1,7476624826156,0,2,35,38602896280,7,-3384777815348,43,4,1,7476624826156])) ++ (([0,2,35,38602896280,11,-3384777815348,47,5,1,7466974102086,0,3,43,48253620350,39,48253620350,15,-4230972269185,55,5,1,1788188798568,0,2,39,28442180137940,23,-4230972269185,63,6,1,1778538074498,0,3,55,57904344420,47,34130616165528,31,-5077166723022,75,4,1,5717388199798,0,1,11,3652168690084] ++ [79,5,1,5707737475728,0,2,75,48253620350,15,4565210862605,95,6,1,19301448140,0,2,79,34130616165528,31,5478253035126,107,5,1,6563582653635,0,2,75,-4230972269185,43,4565210862605,111,6,1,6553931929565,0,3,107,57904344420,79,-5077166723022,47,5478253035126,127,7,1,865495901977,0,3]) ++ ([111,39819052193116,95,-5923361176859,63,6391295207647,167,5,1,6611128924179,0,1,39,4327479509885,175,6,1,6601478200109,0,2,167,57904344420,47,5192975411862,183,6,1,922692896591,0,2,167,34130616165528,55,5192975411862,191,7,1,913042172521,0,3,183,67555068490,175,39819052193116,63,6058471313839,239,7] ++ [1,5688436027588,0,2,175,6391295207647,111,6058471313839,255,8,1,0,0,3,239,45507488220704,191,7304337380168,127,6923967215816])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255],31,255,-31780930337287,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3682671967851,0,20408629419171,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,3673021243781,0,20398978695101,[(0, 9650724070)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255]⟩] [⟨2,6649731820459,0,29329110425135,[(0, -2967059852608)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6640081096389,0,29309808976995,[(2, 19301448140),(1, -5934119705216)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3663370519711,0,20379677246961,[(1, 19301448140)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6630430372319,0,29280856804785,[(5, -8901179557824),(3, 28952172210)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3663370519711,0,23081751973801,[(1, 19301448140)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6630430372319,0,34959642108303,[(9, -8901179557824),(3, 28952172210)],[11,15,31,43,47,63,75,79,95,107,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3653719795641,0,23052799801591,[(9, 28952172210),(5, 28952172210)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6620779648249,0,34921039212023,[(13, -11868239410432),(11, 38602896280),(7, 38602896280)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,941994344731,0,6527112694433,[(7, 22753744110352)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,932343620661,0,6478859074083,[(23, 48253620350),(15, 28442180137940)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,7495926274296,0,41074603066950,[(2, -1692388907674)],[34,35,39,43,47,55,63,107,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨13,7486275550226,0,41045650894740,[(34, 28952172210),(3, -2538583361511)],[35,39,43,47,55,63,107,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,7476624826156,0,41007047998460,[(35, 38602896280),(7, -3384777815348)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,7476624826156,0,47494132209341,[(35, 38602896280),(11, -3384777815348)],[43,47,63,107,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7466974102086,0,47445878588991,[(43, 48253620350),(39, 48253620350),(15, -4230972269185)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1788188798568,0,12564867860520,[(39, 28442180137940),(23, -4230972269185)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1778538074498,0,13315262423463,[(55, 57904344420),(47, 34130616165528),(31, -5077166723022)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,5717388199798,0,35179475824835,[(11, 3652168690084)],[75,79,95,107,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,5707737475728,0,35131222204485,[(75, 48253620350),(15, 4565210862605)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,19301448140,0,1000606038957,[(79, 34130616165528),(31, 5478253035126)],[95,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨22,6563582653635,0,46800923753352,[(75, -4230972269185),(43, 4565210862605)],[107,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6553931929565,0,46743019408932,[(107, 57904344420),(79, -5077166723022),(47, 5478253035126)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,865495901977,0,6923967215816,[(111, 39819052193116),(95, -5923361176859),(63, 6391295207647)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨25,6611128924179,0,41502508614186,[(39, 4327479509885)],[167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,6601478200109,0,47123389573284,[(167, 57904344420),(47, 5192975411862)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,922692896591,0,7371892448658,[(167, 34130616165528),(55, 5192975411862)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,913042172521,0,7304337380168,[(183, 67555068490),(175, 39819052193116),(63, 6058471313839)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨29,5688436027588,0,45507488220704,[(175, 6391295207647),(111, 6058471313839)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 45507488220704),(191, 7304337380168),(127, 6923967215816)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(30, 249, 1865032529840546),(29, 66, -1987368715206339),(28, 81, -178603110709633),(27, 15, -83303688137176),(26, 26, -927078163365792),(25, 6, -211025670845132),(24, 102, -270385850616786),(23, 40, -1468803079792929),(22, 9, -324365034904784),(21, 22, -72813926154888),(20, 11, -378415983912783),(19, 3, -102072835368417),(18, 40, -446868794808591),(17, 9, -123798492991970),(16, 20, -820259426824420),(15, 6, -236990547904442),(14, 6, -236990547904442),(13, 3, -113922681708569),(12, 1, -36440379097569),(11, 11, -130095503449299),(10, 3, -44768109107613),(9, 8, -313009596306256),(8, 2, -63446051985734),(7, 3, -113029341438669),(6, 1, -31751978165077),(5, 3, -113029341438669),(4, 1, -31751978165077),(3, 2, -72434088060188),(2, 1, -34747990189895),(1, 1, -31771279613217),(0, 1, -31780930337287)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,6,[]⟩,⟨5,11,[]⟩,⟨7,9,[]⟩,⟨9,7,[]⟩,⟨11,3,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03677

namespace NOTTKernel.R03677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03677

namespace NOTTKernel.R03677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03677

namespace NOTTKernel.R03677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03677

namespace NOTTKernel.R03677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03677

namespace NOTTKernel.R03677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03677

namespace NOTTKernel.R03677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03677
