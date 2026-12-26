import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,5,21],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026780531471,[],[[209274705278100000,4,2,3],[39536264736100000,7,3,4],[22471877475130000000,1,6],[1710264516307000000000,5,4,6],[38257902100000000,1,0],[38257902100000000,1,1],[38257902100000000,1,2],[38257902100000000,1,3],[38257902100000000,1,4],[38257902100000000,1,5]]⟩
def wire : List Int := (([7,3,-16767029633250,26,0,0,0,2270142488771,0,0,1,1,1,5111607060327,0,1,0,-2841464571556,2,1,1,2266316698561,0,1,0,3825790210,3,2,1,5260133255560,0,2,2,-5987633113998,1,-297052390466,5,2,1,2862682231894,0,1,1,4497849656866,7,3,1,3011208427127] ++ ([0,2,5,-445578585699,3,6746774485299,11,3,1,2260402199063,0,1,3,8999193169491,15,4,1,11477370630,0,2,11,8995699313732,7,11998924225988,17,2,1,5640878711113,0,1,1,-1058543301572,19,3,1,5789404906346,0,2,17,-445578585699,3,-1587814952358,21,3,1,3391953882680,0,2] ++ [17,6746774485299,5,-1587814952358,23,4,1,3540480077913,0,3,21,-594104780932,19,8995699313732,7,-2117086603144,27,4,1,2789673849849,0,2,19,11998924225988,11,-2117086603144,31,5,1,540749021416,0,3,27,11244624142165,23,14998655282485,15,-2646358253930,37,3,1,2858856441684,0,1,5,11477370630,39,4])) ++ ([1,3007382636917,0,2,37,-594104780932,7,15303160840,47,5,1,7651580420,0,2,39,14998655282485,15,19128951050,53,4,1,3388128092470,0,2,37,-2117086603144,21,15303160840,55,5,1,3536654287703,0,3,53,-742630976165,39,-2646358253930,23,19128951050,63,6,1,536923231206,0,3,55,17998386338982] ++ ([47,-3175629904716,31,22954741260,85,4,1,2855030651474,0,1,21,2147692924824,87,5,1,3003556846707,0,2,85,-742630976165,23,2684616156030,95,6,1,3825790210,0,2,87,17998386338982,31,3221539387236,117,5,1,2851204861264,0,2,85,19128951050,53,2684616156030,119,6,1,2999731056497,0,3] ++ [117,-891157171398,87,22954741260,55,3221539387236,127,7,1,0,0,3,119,20998117395479,95,26780531470,63,3758462618442])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,85,87,95,117,119,127],26,127,-16767029633250,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2270142488771,0,12613046824211,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,85,87,95,117,119,127]⟩] (HAppend.hAppend [⟨1,5111607060327,0,16653156961931,[(0, -2841464571556)],[1,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,85,87,95,117,119,127]⟩] [⟨2,2266316698561,0,12609221034001,[(0, 3825790210)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,5260133255560,0,18596854147999,[(2, -5987633113998),(1, -297052390466)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2862682231894,0,12155307305065,[(1, 4497849656866)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3011208427127,0,12600885890764,[(5, -445578585699),(3, 6746774485299)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2260402199063,0,9597660978508,[(3, 8999193169491)],[11,15,27,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,11477370630,0,601961664776,[(11, 8995699313732),(7, 11998924225988)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5640878711113,0,24399644905558,[(1, -1058543301572)],[17,19,21,23,27,31,53,55,63,85,87,95,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5789404906346,0,26491868286859,[(17, -445578585699),(3, -1587814952358)],[19,23,27,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,3391953882680,0,17652870420259,[(17, 6746774485299),(5, -1587814952358)],[21,23,31,53,55,63,85,87,95,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,3540480077913,0,18246975201191,[(21, -594104780932),(19, 8995699313732),(7, -2117086603144)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2789673849849,0,14492944060871,[(19, 11998924225988),(11, -2117086603144)],[27,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,540749021416,0,3248319918706,[(27, 11244624142165),(23, 14998655282485),(15, -2646358253930)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,2858856441684,0,14987383215279,[(5, 11477370630)],[37,39,47,53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,3007382636917,0,15581487996211,[(37, -594104780932),(7, 15303160840)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,7651580420,0,582832713726,[(39, 14998655282485),(15, 19128951050)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,3388128092470,0,21014217981259,[(37, -2117086603144),(21, 15303160840)],[53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,3536654287703,0,21756848957424,[(53, -742630976165),(39, -2646358253930),(23, 19128951050)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,536923231206,0,3758462618442,[(55, 17998386338982),(47, -3175629904716),(31, 22954741260)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨20,2855030651474,0,17282535894287,[(21, 2147692924824)],[85,87,95,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,3003556846707,0,18025166870452,[(85, -742630976165),(23, 2684616156030)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3825790210,0,26780531470,[(87, 17998386338982),(31, 3221539387236)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨23,2851204861264,0,20106960224081,[(85, 19128951050),(53, 2684616156030)],[117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,2999731056497,0,20998117395479,[(117, -891157171398),(87, 22954741260),(55, 3221539387236)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 20998117395479),(95, 26780531470),(63, 3758462618442)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,85,87,95,117,119]⟩
def initial : Sparse.Cells := [(25, 100, 414894031031250),(24, 30, -394771064232260),(23, 5, -66035600281690),(22, 28, 73722001339436),(21, 10, -129166450591750),(20, 2, -26323336671729),(19, 42, -52605712796020),(18, 15, -243665865722970),(17, 3, -47804369980151),(16, 9, -15665037929134),(15, 4, -60366420191073),(14, 1, -15099167177310),(13, 18, -35083120428882),(12, 5, -59840027290755),(11, 8, -122834781215931),(10, 2, -30618722521377),(9, 3, -66944629549103),(8, 1, -20667037506378),(7, 5, -15388883623251),(6, 2, -24657997213328),(5, 3, -44719057715351),(4, 1, -15110644547940),(3, 2, -42656383552310),(2, 1, -16763203843040),(1, 1, -19608494204806),(0, 1, -16767029633250)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,7,[]⟩,⟨3,0,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨11,8,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06704

namespace NOTTKernel.R06704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06704

namespace NOTTKernel.R06704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06704

namespace NOTTKernel.R06704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06704

namespace NOTTKernel.R06704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06704

namespace NOTTKernel.R06704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06704

namespace NOTTKernel.R06704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,5,21],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06704
