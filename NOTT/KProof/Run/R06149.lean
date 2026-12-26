import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,183],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072783238725,[],[[50000000000000000,7,6,7],[1306250349860000000000,5,7,8],[3693749650140000000,27,9418],[80870265250000000,1,0],[80870265250000000,1,1],[80870265250000000,1,2],[80870265250000000,1,3],[80870265250000000,1,4],[80870265250000000,1,5],[80870265250000000,1,6],[80870265250000000,1,7],[80870265250000000,1,8]]⟩
def wire : List Int := (([9,6,-33584885613383,27,0,0,0,3766532888865,-22162497900840,0,1,1,0,3758445862340,-22162497900840,1,0,8087026525,2,1,1,3758445862340,0,1,0,8087026525,3,2,1,3750358835815,0,2,2,16174053050,1,16174053050,5,2,1,3750358835815,-22162497900840,1,1,16174053050,7,3,1,3742271809290] ++ ([0,2,5,24261079575,3,24261079575,9,2,1,3750358835815,-22162497900840,1,1,16174053050,11,3,1,3742271809290,0,2,9,24261079575,3,24261079575,13,3,1,3742271809290,-22162497900840,2,9,24261079575,5,24261079575,15,4,1,3734184782765,0,3,13,32348106100,11,32348106100,7,32348106100,23,4] ++ [1,6283185132625,0,1,7,-10163653293340,31,5,1,6275098106100,0,2,23,40435132625,15,-12704566616675,39,4,1,3734184782765,0,1,7,32348106100,47,5,1,3726097756240,0,2,39,40435132625,15,40435132625,55,5,1,6275098106100,0,2,39,-12704566616675,23,40435132625,63,6,1,6267011079575])) ++ ([0,3,55,48522159150,47,-15245479940010,31,48522159150,95,6,1,24261079575,0,1,31,37505022159150,127,7,1,16174053050,0,2,95,56609185675,63,43755859185675,151,5,1,8662597406380,0,1,23,-11897061368775,159,6,1,8654510379855,0,2,151,48522159150,31,-14276473642530,183,6,1,8654510379855] ++ ([0,2,151,48522159150,55,-14276473642530,191,7,1,8646423353330,0,3,183,56609185675,159,56609185675,63,-16655885916285,223,7,1,2403673353330,0,2,159,43755859185675,95,-16655885916285,255,8,1,2395586326805,0,3,223,64696212200,191,50006696212200,127,-19035298190040,439,7,1,6258924053050,0,1,183,16769104287635] ++ [447,8,1,6250837026525,0,2,439,64696212200,191,19164690614440,511,9,1,0,0,2,447,56257533238725,255,21560276941245])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511],27,511,-33584885613383,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3766532888865,-22162497900840,27462913744605,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend [⟨1,3758445862340,-22162497900840,27454826718080,[(0, 8087026525)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] [⟨2,3758445862340,0,27454826718080,[(0, 8087026525)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩])) (HAppend.hAppend [⟨3,3750358835815,0,27438652665030,[(2, 16174053050),(1, 16174053050)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3750358835815,-22162497900840,27438652665030,[(1, 16174053050)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3742271809290,0,27414391585455,[(5, 24261079575),(3, 24261079575)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3750358835815,-22162497900840,27438652665030,[(1, 16174053050)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3742271809290,0,27414391585455,[(9, 24261079575),(3, 24261079575)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3742271809290,-22162497900840,27414391585455,[(9, 24261079575),(5, 24261079575)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3734184782765,0,27382043479355,[(13, 32348106100),(11, 32348106100),(7, 32348106100)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6283185132625,0,40127045228655,[(7, -10163653293340)],[23,31,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6275098106100,0,40086610096030,[(23, 40435132625),(15, -12704566616675)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3734184782765,0,31075793129495,[(7, 32348106100)],[39,47,55,63,127,183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3726097756240,0,31035357996870,[(39, 40435132625),(15, 40435132625)],[47,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6275098106100,0,46329360096030,[(39, -12704566616675),(23, 40435132625)],[55,63,127,183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6267011079575,0,46280837936880,[(55, 48522159150),(47, -15245479940010),(31, 48522159150)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,24261079575,0,2581587936880,[(31, 37505022159150)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,16174053050,0,2524978751205,[(95, 56609185675),(63, 43755859185675)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,8662597406380,0,65429354498270,[(23, -11897061368775)],[151,159,183,191,223,255,439,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,8654510379855,0,65380832339120,[(151, 48522159150),(31, -14276473642530)],[159,191,223,255,447,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,8654510379855,0,71623582339120,[(151, 48522159150),(55, -14276473642530)],[183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,8646423353330,0,71566973153445,[(183, 56609185675),(159, 56609185675),(63, -16655885916285)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,2403673353330,0,21624973153445,[(159, 43755859185675),(95, -16655885916285)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2395586326805,0,21560276941245,[(223, 64696212200),(191, 50006696212200),(127, -19035298190040)],[255,511]⟩] (HAppend.hAppend (List.replicate 183 (default : Site)) [⟨24,6258924053050,0,56322229450925,[(183, 16769104287635)],[439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6250837026525,0,56257533238725,[(439, 64696212200),(191, 19164690614440)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 56257533238725),(255, 21560276941245)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447]⟩
def initial : Sparse.Cells := [(26, 175, 1387803824653190),(25, 60, -2509538324293040),(24, 9, -370987061877327),(23, 115, -1957541693620445),(22, 25, -483059151795075),(21, 51, -3116532749661953),(20, 9, -521909000466042),(19, 14, -824334278502732),(18, 3, -166791234349044),(17, 39, -167532074879057),(16, 11, -88092156812658),(15, 28, -1305226676307724),(14, 6, -269604490739268),(13, 11, -368099382370588),(12, 3, -100512046044399),(11, 11, -500647400563308),(10, 3, -131100050242719),(9, 8, -268032122785064),(8, 2, -111397722710146),(7, 3, -100609090362699),(6, 1, -55723122434648),(5, 3, -100609090362699),(4, 1, -55723122434648),(3, 2, -67121249067616),(2, 1, -33576798586858),(1, 1, -55739296487698),(0, 1, -55747383514223)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,26,[]⟩,⟨7,7,[]⟩,⟨9,37,[]⟩]
def batchB005 : List Choice := [⟨11,6,[]⟩,⟨13,9,[]⟩,⟨15,5,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R06149

namespace NOTTKernel.R06149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06149

namespace NOTTKernel.R06149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06149

namespace NOTTKernel.R06149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06149

namespace NOTTKernel.R06149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06149

namespace NOTTKernel.R06149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06149

namespace NOTTKernel.R06149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R06149

namespace NOTTKernel.R06149
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,183],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06149
